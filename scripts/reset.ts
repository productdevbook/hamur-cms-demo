import { $ } from "bun"

const db = "hamur-cms-demo"
const config = ".output/wrangler.json"

const sql = (command: string) => $`bunx wrangler d1 execute ${db} --remote --config ${config} --json --command ${command}`.json()

const [{ results }] = await sql(
  "select type, name, sql from sqlite_master where type in ('table', 'view') and name not like 'sqlite_%' and name not like '_cf_%' and name != 'd1_migrations'",
)
const rows = results as { type: string; name: string; sql: string | null }[]
// dropping a virtual table drops its shadow tables, which then must not be dropped again
const order = (row: { type: string; sql: string | null }) => (row.type === "view" ? 0 : /^create virtual/i.test(row.sql ?? "") ? 1 : 2)
const drops = rows
  .sort((a, b) => order(a) - order(b))
  .map((row) => `drop ${row.type} if exists "${row.name.replaceAll('"', '""')}";`)
await sql(["pragma defer_foreign_keys = on;", ...drops, 'drop table if exists "d1_migrations";'].join(" "))
await $`bunx wrangler d1 execute ${db} --remote --config ${config} --yes --file seed.sql`
