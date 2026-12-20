import { useDatabase, type Row } from "@hamur/db/server"
import { normalizeEmail } from "./utils/email.ts"

export type Account = Row<"users">

export const findByEmail = (email: string) =>
  useDatabase().first<Account>`select * from users where email = ${normalizeEmail(email)}`
