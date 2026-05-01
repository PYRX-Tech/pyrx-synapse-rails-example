# Synapse Rails Example

All 14 SDK endpoints with [pyrx-synapse](https://rubygems.org/gems/pyrx-synapse) + Rails 7 API-only.

## Setup

1. `gem install pyrx-synapse` (or `bundle install`)
2. Copy `.env.example` to `.env` and fill in your keys
3. `bundle exec rails server -p 4010`

## Endpoints

**Core:** POST /api/track, /api/track/batch, /api/identify, /api/identify/batch, /api/send
**Contacts:** GET /api/contacts, PUT/DELETE /api/contacts/:id
**Templates:** GET/POST /api/templates, GET/PUT/DELETE /api/templates/:slug, POST /api/templates/:slug/preview

- [Synapse Docs](https://synapse.pyrx.tech/developers)
