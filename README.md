# Cypht webmail on Render

[Cypht](https://cypht.org) webmail for MXroute mailboxes, hosted on [Render](https://render.com) with Render Postgres. Users sign in with their MXroute email address and password.

## Files

- **Dockerfile**: the official `cypht/cypht` image, pinned to a released version and set up for Render's HTTPS proxy (it tells PHP requests arrived over HTTPS, so Cypht sets Secure cookies and sends HSTS).
- **render.yaml**: the Render Blueprint: web service, database and all settings.

Settings and sessions are stored in Postgres because Render wipes the container disk on every deploy. Cypht creates its own tables on first start.

## First-time setup

1. Find your MXroute server name (something like `something.mxrouting.net`, shown in the MXroute panel). IMAP (993, SSL) and SMTP (465, SSL) are already set.
2. In Render: **New -> Blueprint**, pick `rfunk880/cypht`, branch `main`.
3. Fill in the prompted values:
   - `IMAP_AUTH_SERVER` and `DEFAULT_SMTP_SERVER`: both the MXroute host.
   - `DEFAULT_EMAIL_DOMAIN` (optional): lets users sign in with just their name.
   - `ADMIN_USERS` (optional): comma-separated addresses allowed to see the admin pages.
4. Click **Apply**, wait for the deploy, then open the `onrender.com` URL and sign in with a full MXroute address.

## Features

Cypht features are "module sets", listed in `CYPHT_MODULES` in `render.yaml`. To turn one on or off, edit that list and push to `main`.

## Custom domain (optional)

The webmail is at `mail2.funks.org`: listed under `domains` in `render.yaml`, with a CNAME record in Cloudflare pointing to `cypht-a9c4.onrender.com` (DNS only, so Render can issue the certificate). To add another domain:

In the service's **Settings -> Custom Domains**, add your domain, then create the CNAME record Render shows at your DNS provider.

## Upgrading

Change the image tag in the `Dockerfile` (see the [Cypht releases](https://github.com/cypht-org/cypht/releases)) and push to `main`. Render redeploys automatically, and database migrations run on startup.

## Costs

- Web service, `starter` plan: about $7/month (the free plan sleeps when idle).
- Postgres, `basic-256mb`: about $6/month (free databases expire after 30 days).

## Troubleshooting

- **Login fails with an error**: check `IMAP_AUTH_SERVER`.
- **Login just shows the login page again, with no error**: make sure `DISABLE_IP_CHECK` is `true`. Render's proxy changes the IP address Cypht sees, so with the check on, every session ends straight after sign-in.
- **Can't send mail**: check `DEFAULT_SMTP_SERVER`. MXroute's SMTP username is the full email address.
- **Anything else**: see the service's logs in the Render dashboard.
