# Julia Geiger Photography

Website for Julia Geiger, a wedding photographer based in Munich. The site is in German and has three pages:

- **Home** (`/`): introduction, photo gallery, a client quote and a link to get in touch
- **About** (`/about`): who Julia is and how she works
- **Contact** (`/contact`): a request form. Each request is saved to the database and emailed to Julia.

Built with Ruby on Rails 8.1, SQLite and importmap (no Node.js build step).

## Running it locally

Requirements: Ruby 3.3.14 (see `.ruby-version`) and Bundler.

```sh
bundle install
bin/rails db:prepare
bin/dev
```

Then open http://localhost:3000.

### Email for the contact form

The recipient address and the SMTP login are stored in the encrypted Rails credentials (`config/credentials.yml.enc`):

```yaml
contact_recipient: you@example.com
smtp:
  user_name: ...
  password: ...
  address: smtp.gmail.com   # optional, this is the default
```

Edit them with `bin/rails credentials:edit`. This needs `config/master.key`, which is not in the repository. Without SMTP credentials, form requests are still saved, but no email is sent.

## Tests and checks

```sh
bin/rails test       # tests
bin/rubocop          # code style
bin/brakeman         # security scan
```

The same checks run automatically on GitHub for every push (`.github/workflows/ci.yml`).

## Deployment

The app ships with a `Dockerfile` and a [Kamal](https://kamal-deploy.org) config (`config/deploy.yml`). The server and registry entries there are still placeholders. Before the first deploy, fill them in and provide `RAILS_MASTER_KEY` on the server.
