import { useHead } from "@hamur/adapter-html"

export default function Login(): string {
  useHead({ title: "Log in" })
  return `<main>
  <h1>Log in</h1>
  <p>This is a public demo: anyone may log in with the account below and edit as an editor. Everything is reset every night.</p>
  <form method="post" data-account-form="/auth/login">
    <label>Email <input name="email" type="email" autocomplete="username" value="demo@hamur.dev" required></label>
    <label>Password <input name="password" type="password" autocomplete="current-password" value="hamur-demo" required></label>
    <p role="alert" hidden></p>
    <button type="submit">Log in</button>
  </form>
</main>`
}
