# Vault — backup and recovery guide

This folder contains the live Vault website and the Supabase database setup script.

## Files

- `index.html` — the complete Vault website, including its Supabase account sign-in and cloud-sync integration.
- `supabase-setup.sql` — creates the `public.vault_data` table and row-level security policies.
- `Vault-Backup-Guide.md` — this recovery guide.

## Live website and source

- Website: https://enclosurelab.github.io/Enclosure-Lab/vault/
- GitHub source: https://github.com/EnclosureLab/Enclosure-Lab/tree/main/vault
- Supabase dashboard: https://supabase.com/dashboard/project/xzbipwzfyffgmuudqwmd

## Supabase project connection

The website currently uses this Supabase project URL:

`https://xzbipwzfyffgmuudqwmd.supabase.co`

It also contains the Supabase publishable key supplied by the project owner. A publishable key is intended for client-side use. Never put a database password, Supabase secret key, or service-role key in this file or in website code.

## Restore the website

1. Download or clone the repository.
2. Keep the website file at `vault/index.html`.
3. Publish the repository using GitHub Pages with the existing repository settings.
4. In Supabase Authentication > URL Configuration, ensure the Site URL and Redirect URL include:
   `https://enclosurelab.github.io/Enclosure-Lab/vault/`
5. Confirm that the Supabase project still has the `vault_data` table and its row-level security policies. If rebuilding the database, run `supabase-setup.sql` in the Supabase SQL Editor.

## Important data notes

- Vault stores each signed-in user's data in the Supabase `vault_data` row associated with that user's authentication ID.
- The SQL policies restrict each authenticated user to their own row.
- The first sign-in on a browser may migrate that browser's existing local Vault data into the signed-in account. Existing cloud data takes precedence when that account already has a cloud row.
- Supabase authentication users and cloud data live in the Supabase project, not in this website source file. Downloading this folder does not back up account passwords, email inboxes, or the Supabase database contents.
- To preserve actual user data, also arrange a separate backup/export of the Supabase database and keep access to the Supabase project.
- Do not delete the Supabase project if you want to keep account data and authentication.
- The website source has been syntax-checked, but account registration, email delivery, and cross-device sync should be tested in a browser after deployment.

## Recovery if the chat is lost

Keep a copy of this folder or download the full repository ZIP. The source and SQL setup are also stored in the GitHub repository, so they can be retrieved independently of this chat.
