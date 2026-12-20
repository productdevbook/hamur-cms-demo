# Hamur CMS demo

A public demo of [`@hamur/cms`](https://docs.productdevbook.com/cms), live at **https://cms-demo.hamur.dev**. Open [`/admin`](https://cms-demo.hamur.dev/admin) and log in as `demo@hamur.dev` with the password `hamur-demo`: the account is an editor, so it writes, publishes and uploads, and cannot change the site's settings or members. Every night at 03:00 UTC the database goes back to `seed.sql` and uploads older than a day are removed.

It is the `cms` starter of `hamur init` on the `cloudflare` preset, with D1 and R2, and with sign-up removed: the demo account is the only way in.

| Workflow                         | What                                                                          |
| -------------------------------- | ----------------------------------------------------------------------------- |
| `.github/workflows/deploy.yml` | on a push to `main`: build, apply the migrations to D1, deploy the Worker    |
| `.github/workflows/reset.yml`  | every night: drop every table, load `seed.sql`, apply the newer migrations |

For a site of your own, start from the starter: `bunx hamur init my-site --template cms --framework html`, and the [CMS guide](https://docs.productdevbook.com/cms).
