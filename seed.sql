PRAGMA defer_foreign_keys=TRUE;
CREATE TABLE IF NOT EXISTS "d1_migrations"(
		id         INTEGER PRIMARY KEY AUTOINCREMENT,
		name       TEXT UNIQUE,
		applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(1,'0000_cms_0001_tenants.sql','2026-12-20 21:14:12');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(2,'0000_cms_0002_content.sql','2026-12-20 21:14:13');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(3,'0000_cms_0003_media.sql','2026-12-20 21:14:13');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(4,'0000_cms_0004_site.sql','2026-12-20 21:14:13');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(5,'0000_cms_0005_redirect_target.sql','2026-12-20 21:14:13');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(6,'0000_cms_0006_redirect_rules.sql','2026-12-20 21:14:13');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(7,'0000_cms_0007_menu_writes.sql','2026-12-20 21:14:14');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(8,'0000_cms_0008_search_asks.sql','2026-12-20 21:14:14');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(9,'0000_cms_0009_retries.sql','2026-12-20 21:14:14');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(10,'0000_cms_0010_settings_version.sql','2026-12-20 21:14:14');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(11,'0000_cms_0011_end_announced.sql','2026-12-20 21:14:15');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(12,'0000_cms_0012_domain_claims.sql','2026-12-20 21:14:15');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(13,'0000_cms_0013_media_uploads.sql','2026-12-20 21:14:15');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(14,'0000_cms_0014_removed_tenants.sql','2026-12-20 21:14:15');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(15,'0000_cms_0015_usage_counts.sql','2026-12-20 21:14:16');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(16,'0000_cms_0016_translations.sql','2026-12-20 21:14:16');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(17,'0000_cms_0017_submissions_age.sql','2026-12-20 21:14:16');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(18,'0000_cms_0018_comments.sql','2026-12-20 21:14:16');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(19,'0000_cms_0019_site_databases.sql','2026-12-20 21:14:17');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(20,'0000_cms_0020_collection_read.sql','2026-12-20 21:14:17');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(21,'0000_cms_0021_typing.sql','2026-12-20 21:14:17');
INSERT INTO "d1_migrations" ("id","name","applied_at") VALUES(22,'0001_users.sql','2026-12-20 21:14:17');
CREATE TABLE cms_tenants (
  id text not null,
  slug text not null,
  name text not null,
  plan text not null default 'free',
  status text not null default 'provisioning' check (status in ('provisioning', 'active', 'suspended', 'deleting')),
  settings text not null,
  created_at text not null,
  deleted_at text, settings_version integer not null default 0, settings_write_id text, isolation text not null default 'rows' check (isolation in ('rows', 'database')),
  primary key (id)
);
INSERT INTO "cms_tenants" ("id","slug","name","plan","status","settings","created_at","deleted_at","settings_version","settings_write_id","isolation") VALUES('base','base','Hamur CMS demo','free','active','{}','2026-12-20T21:16:18.153Z',NULL,0,NULL,'rows');
CREATE TABLE cms_memberships (
  tenant_id text not null,
  user_id text not null,
  role text not null check (role in ('admin', 'editor', 'author', 'contributor')),
  created_at text not null,
  primary key (tenant_id, user_id)
);
INSERT INTO "cms_memberships" ("tenant_id","user_id","role","created_at") VALUES('base','admin','admin','2026-12-20T21:16:18.153Z');
INSERT INTO "cms_memberships" ("tenant_id","user_id","role","created_at") VALUES('base','demo','editor','2026-12-20T21:16:20.032Z');
CREATE TABLE cms_invites (
  tenant_id text not null,
  token_hash text not null,
  email text not null,
  role text not null check (role in ('admin', 'editor', 'author', 'contributor')),
  invited_by text not null,
  expires_at text not null,
  primary key (tenant_id, token_hash)
);
CREATE TABLE cms_collections (
  tenant_id text not null,
  name text not null,
  "schema" text not null,
  type text not null check (type in ('page', 'data')),
  singleton integer not null default 0,
  version integer not null default 1,
  created_at text not null,
  updated_at text not null, read_by text not null default 'everyone',
  primary key (tenant_id, name)
);
CREATE TABLE cms_entries (
  tenant_id text not null,
  id text not null,
  collection text not null,
  locale text not null default '',
  path text,
  status text not null default 'draft' check (status in ('draft', 'scheduled', 'published', 'archived')),
  data text not null,
  body text,
  author text,
  version integer not null default 1,
  write_id text,
  published_at text,
  unpublish_at text,
  announced_version integer not null default 0,
  hidden integer not null default 0,
  trashed_at text,
  translation_of text,
  review text check (review in ('requested', 'changes')),
  created_at text not null,
  updated_at text not null, content_at text,
  primary key (tenant_id, collection, id)
);
INSERT INTO "cms_entries" ("tenant_id","id","collection","locale","path","status","data","body","author","version","write_id","published_at","unpublish_at","announced_version","hidden","trashed_at","translation_of","review","created_at","updated_at","content_at") VALUES('base','index','pages','','/','published','{"title":"Hamur CMS demo"}','["root",{},["p",{},"Welcome to Hamur CMS demo."]]','admin',2,'63f20350-0bd5-41c6-8480-f46b64a85a95','2026-12-20T21:16:18.286Z',NULL,2,0,NULL,NULL,NULL,'2026-12-20T21:16:18.286Z','2026-12-20T21:16:18.286Z','2026-12-20T21:16:18.286Z');
INSERT INTO "cms_entries" ("tenant_id","id","collection","locale","path","status","data","body","author","version","write_id","published_at","unpublish_at","announced_version","hidden","trashed_at","translation_of","review","created_at","updated_at","content_at") VALUES('base','welcome','posts','','/posts/welcome','published','{"title":"Welcome"}','["root",{},["p",{},"Welcome to Hamur CMS demo."]]','admin',2,'90464510-95b0-4e06-a276-b520114d599d','2026-12-20T21:16:19.005Z',NULL,2,0,NULL,NULL,NULL,'2026-12-20T21:16:19.005Z','2026-12-20T21:16:19.005Z','2026-12-20T21:16:19.005Z');
CREATE TABLE cms_revisions (
  tenant_id text not null,
  collection text not null,
  entry_id text not null,
  version integer not null,
  entry text not null,
  author text,
  created_at text not null, end_announced integer not null default 0,
  primary key (tenant_id, collection, entry_id, version)
);
INSERT INTO "cms_revisions" ("tenant_id","collection","entry_id","version","entry","author","created_at","end_announced") VALUES('base','pages','index',1,'{"tenant_id":"base","id":"index","collection":"pages","locale":"","path":"/","status":"draft","data":{"title":"Hamur CMS demo"},"body":["root",{},["p",{},"Welcome to Hamur CMS demo."]],"author":"admin","version":1,"write_id":"509efde9-1558-4ecb-921f-9aaa43875057","published_at":null,"unpublish_at":null,"announced_version":0,"hidden":0,"trashed_at":null,"translation_of":null,"content_at":"2026-12-20T21:16:18.286Z","review":null,"created_at":"2026-12-20T21:16:18.286Z","updated_at":"2026-12-20T21:16:18.286Z"}','admin','2026-12-20T21:16:18.286Z',0);
INSERT INTO "cms_revisions" ("tenant_id","collection","entry_id","version","entry","author","created_at","end_announced") VALUES('base','pages','index',2,'{"tenant_id":"base","id":"index","collection":"pages","locale":"","path":"/","status":"published","data":{"title":"Hamur CMS demo"},"body":["root",{},["p",{},"Welcome to Hamur CMS demo."]],"author":"admin","version":2,"write_id":"63f20350-0bd5-41c6-8480-f46b64a85a95","published_at":"2026-12-20T21:16:18.286Z","unpublish_at":null,"announced_version":1,"hidden":0,"trashed_at":null,"translation_of":null,"content_at":"2026-12-20T21:16:18.286Z","review":null,"created_at":"2026-12-20T21:16:18.286Z","updated_at":"2026-12-20T21:16:18.286Z"}','admin','2026-12-20T21:16:18.286Z',0);
INSERT INTO "cms_revisions" ("tenant_id","collection","entry_id","version","entry","author","created_at","end_announced") VALUES('base','posts','welcome',1,'{"tenant_id":"base","id":"welcome","collection":"posts","locale":"","path":"/posts/welcome","status":"draft","data":{"title":"Welcome"},"body":["root",{},["p",{},"Welcome to Hamur CMS demo."]],"author":"admin","version":1,"write_id":"aca69adb-ea92-4f6b-8b34-01e1c63c943b","published_at":null,"unpublish_at":null,"announced_version":0,"hidden":0,"trashed_at":null,"translation_of":null,"content_at":"2026-12-20T21:16:19.005Z","review":null,"created_at":"2026-12-20T21:16:19.005Z","updated_at":"2026-12-20T21:16:19.005Z"}','admin','2026-12-20T21:16:19.005Z',0);
INSERT INTO "cms_revisions" ("tenant_id","collection","entry_id","version","entry","author","created_at","end_announced") VALUES('base','posts','welcome',2,'{"tenant_id":"base","id":"welcome","collection":"posts","locale":"","path":"/posts/welcome","status":"published","data":{"title":"Welcome"},"body":["root",{},["p",{},"Welcome to Hamur CMS demo."]],"author":"admin","version":2,"write_id":"90464510-95b0-4e06-a276-b520114d599d","published_at":"2026-12-20T21:16:19.005Z","unpublish_at":null,"announced_version":0,"hidden":0,"trashed_at":null,"translation_of":null,"content_at":"2026-12-20T21:16:19.005Z","review":null,"created_at":"2026-12-20T21:16:19.005Z","updated_at":"2026-12-20T21:16:19.005Z"}','admin','2026-12-20T21:16:19.005Z',0);
CREATE TABLE cms_deletes (
  tenant_id text not null,
  collection text not null,
  entry_id text not null,
  version integer not null,
  announced_version integer not null default 0,
  primary key (tenant_id, collection, entry_id, version)
);
CREATE TABLE cms_media (
  tenant_id text not null,
  id text not null,
  "key" text not null,
  name text not null,
  folder text not null default '',
  type text not null,
  bytes integer not null default 0,
  reserved_bytes integer not null default 0,
  width integer,
  height integer,
  alt text,
  focal_x real,
  focal_y real,
  version integer not null default 1,
  status text not null default 'uploading' check (status in ('uploading', 'ready')),
  trashed_at text,
  created_at text not null, as_is integer not null default 0, replaces text,
  primary key (tenant_id, id)
);
CREATE TABLE cms_media_usage (
  tenant_id text not null,
  media_id text not null,
  collection text not null,
  entry_id text not null,
  primary key (tenant_id, media_id, collection, entry_id)
);
CREATE TABLE cms_menus (
  tenant_id text not null,
  id text not null,
  name text not null,
  items text not null,
  version integer not null default 1,
  updated_at text not null,
  primary key (tenant_id, id)
);
INSERT INTO "cms_menus" ("tenant_id","id","name","items","version","updated_at") VALUES('base','main','main','[{"label":"Home","entry":"pages/index"}]',1,'2026-12-20T21:16:19.663Z');
CREATE TABLE cms_audit (
  tenant_id text not null,
  id text not null,
  at text not null,
  user_id text,
  action text not null,
  collection text,
  entry_id text,
  version integer,
  detail text,
  primary key (tenant_id, id)
);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','ad7f9aa0-1478-41e4-b473-3c658298cb7e','2026-12-20T21:16:18.153Z','admin','setup',NULL,NULL,NULL,NULL);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','70af3b03-f77b-44f0-bf95-46f4943add79','2026-12-20T21:16:18.286Z','admin','create','pages','index',1,NULL);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','87206b00-099f-4f29-b0c9-d5f4c61be0be','2026-12-20T21:16:18.286Z','admin','publish','pages','index',2,NULL);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','3b279bcb-3213-43b9-99dc-b5cb6b2c3841','2026-12-20T21:16:19.005Z','admin','create','posts','welcome',1,NULL);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','2c1fc6f6-dd6d-4dad-8bab-02cdb5fdf93a','2026-12-20T21:16:19.005Z','admin','publish','posts','welcome',2,NULL);
INSERT INTO "cms_audit" ("tenant_id","id","at","user_id","action","collection","entry_id","version","detail") VALUES('base','09907d93-c30c-4a09-84ea-400e81c24135','2026-12-20T21:16:19.663Z','admin','menu',NULL,NULL,1,'{"name":"main","change":"create"}');
CREATE TABLE cms_usage (
  tenant_id text not null,
  metric text not null,
  value integer not null default 0,
  primary key (tenant_id, metric)
);
INSERT INTO "cms_usage" ("tenant_id","metric","value") VALUES('base','users',1);
INSERT INTO "cms_usage" ("tenant_id","metric","value") VALUES('base','entries',2);
CREATE TABLE cms_submissions (
  tenant_id text not null,
  id text not null,
  form text not null,
  data text not null,
  created_at text not null,
  status text not null default 'new' check (status in ('new', 'spam', 'done')),
  primary key (tenant_id, id)
);
CREATE TABLE cms_comments (
  tenant_id text not null,
  id text not null,
  collection text not null,
  entry_id text not null,
  parent_id text,
  author_name text not null,
  user_id text,
  body text not null,
  status text not null default 'pending' check (status in ('pending', 'approved', 'spam')),
  created_at text not null, account_name integer not null default 0, sender text,
  primary key (tenant_id, id)
);
CREATE TABLE IF NOT EXISTS "cms_redirects" (
  tenant_id text not null,
  from_path text not null,
  to_path text,
  status integer not null default 301 check (status in (301, 302, 307, 308)),
  source text not null default 'manual' check (source in ('slug', 'manual')),
  collection text,
  entry_id text,
  created_at text not null,
  primary key (tenant_id, from_path),
  constraint cms_redirects_target check (
    (source = 'manual' and to_path is not null and collection is null and entry_id is null)
    or (source = 'slug' and to_path is null and collection is not null and entry_id is not null)
  )
);
CREATE TABLE cms_redirect_sets (
  tenant_id text not null,
  version integer not null default 0,
  write_id text,
  primary key (tenant_id)
);
CREATE TABLE cms_menu_writes (
  tenant_id text not null,
  write_id text not null,
  primary key (tenant_id)
);
CREATE TABLE cms_search_asks (
  tenant_id text not null,
  collection text not null,
  write_id text not null,
  primary key (tenant_id, collection)
);
CREATE TABLE cms_retries (
  tenant_id text not null,
  id text not null,
  what text not null,
  body text not null,
  attempts integer not null,
  next_at text not null,
  created_at text not null,
  primary key (tenant_id, id)
);
CREATE TABLE IF NOT EXISTS "cms_domains" (
  host text not null,
  tenant_id text not null,
  verify_token text not null,
  verified_at text,
  lost_at text,
  is_primary integer not null default 0,
  primary key (tenant_id, host)
);
CREATE TABLE cms_media_uploads (
  tenant_id text not null,
  id text not null,
  "key" text not null,
  user_id text,
  expires_at text not null,
  swept integer not null default 0,
  primary key (tenant_id, id)
);
CREATE TABLE cms_media_writes (
  tenant_id text not null,
  write_id text not null,
  rebuild integer not null default 0,
  primary key (tenant_id)
);
CREATE TABLE cms_removed_tenants (
  id text not null,
  removed_at text not null,
  primary key (id)
);
CREATE TABLE cms_comment_authors (
  tenant_id text not null,
  user_id text not null,
  name text,
  primary key (tenant_id, user_id)
);
CREATE TABLE cms_typing (
  tenant_id text not null,
  collection text not null,
  entry_id text not null,
  version integer not null,
  doc text not null,
  changes text not null,
  form integer not null,
  primary key (tenant_id, collection, entry_id, version)
);
CREATE TABLE users (
  id text not null primary key,
  name text not null,
  email text not null unique,
  password_hash text not null,
  created_at text not null
);
INSERT INTO "users" ("id","name","email","password_hash","created_at") VALUES('admin','Admin','admin@hamur.dev','$pbkdf2-sha256$i=600000$HUUYScHAwv9bRh9pOOStlQ$KJLNkDd5+c0pzzAgkowH0REYRUUDemCzZoXaQhNsktM','2026-12-20T21:15:05.656Z');
INSERT INTO "users" ("id","name","email","password_hash","created_at") VALUES('demo','Demo editor','demo@hamur.dev','$pbkdf2-sha256$i=600000$rmksEUlaKrQrmm4UN3Hmjw$Pygy10aNhRdt4Lzx8OWfTylyUeWP8SwSXIilkNLbVAo','2026-12-20T21:15:05.656Z');
CREATE TABLE IF NOT EXISTS "hamur_storage" ("key" TEXT NOT NULL PRIMARY KEY, "value" BLOB NOT NULL, "expires" INTEGER, "mtime" INTEGER);
DELETE FROM sqlite_sequence;
INSERT INTO "sqlite_sequence" ("name","seq") VALUES('d1_migrations',22);
CREATE UNIQUE INDEX cms_tenants_slug on cms_tenants (slug);
CREATE INDEX cms_memberships_user on cms_memberships (user_id);
CREATE UNIQUE INDEX cms_entries_path on cms_entries (tenant_id, collection, locale, path);
CREATE INDEX cms_entries_status on cms_entries (tenant_id, collection, status, published_at);
CREATE UNIQUE INDEX cms_media_name on cms_media (tenant_id, folder, name);
CREATE INDEX cms_media_usage_entry on cms_media_usage (tenant_id, collection, entry_id);
CREATE INDEX cms_audit_at on cms_audit (tenant_id, at);
CREATE INDEX cms_submissions_form on cms_submissions (tenant_id, form, created_at);
CREATE INDEX cms_comments_entry on cms_comments (tenant_id, collection, entry_id, status);
CREATE INDEX cms_entries_by_path on cms_entries (tenant_id, path);
CREATE INDEX cms_retries_due on cms_retries (next_at);
CREATE UNIQUE INDEX cms_domains_primary on cms_domains (tenant_id, is_primary) where is_primary = 1;
CREATE UNIQUE INDEX cms_domains_verified on cms_domains (host) where verified_at is not null;
CREATE INDEX cms_media_uploads_due on cms_media_uploads (expires_at);
CREATE INDEX cms_entries_counted on cms_entries (tenant_id, hidden, trashed_at);
CREATE INDEX cms_entries_translations on cms_entries (tenant_id, collection, translation_of);
CREATE INDEX cms_submissions_age on cms_submissions (status, created_at);
CREATE INDEX cms_comments_listed on cms_comments (tenant_id, status, created_at);
CREATE INDEX cms_comments_parent on cms_comments (tenant_id, parent_id);
CREATE INDEX cms_comments_user on cms_comments (tenant_id, user_id);
CREATE INDEX cms_comments_sender on cms_comments (tenant_id, sender);
CREATE INDEX cms_comments_age on cms_comments (status, created_at);
CREATE INDEX "hamur_storage_expires_idx" ON "hamur_storage" ("expires");
CREATE TRIGGER cms_redirects_to_path_insert before insert on cms_redirects
when substr(new.to_path, 1, 1) <> '/' or substr(new.to_path, 2, 1) in ('/', char(92))
begin
  select raise(abort, 'cms_redirects.to_path must be a path on this site, one "/" first and never "//" or a scheme');
end;
CREATE TRIGGER cms_redirects_to_path_update before update of to_path on cms_redirects
when substr(new.to_path, 1, 1) <> '/' or substr(new.to_path, 2, 1) in ('/', char(92))
begin
  select raise(abort, 'cms_redirects.to_path must be a path on this site, one "/" first and never "//" or a scheme');
end;
