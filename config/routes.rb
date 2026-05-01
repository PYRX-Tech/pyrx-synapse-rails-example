Rails.application.routes.draw do
  scope "/api", defaults: { format: :json } do
    # Core
    post "track",          to: "api/synapse#track"
    post "track/batch",    to: "api/synapse#track_batch"
    post "identify",       to: "api/synapse#identify"
    post "identify/batch", to: "api/synapse#identify_batch"
    post "send",           to: "api/synapse#send_email"

    # Contacts
    get    "contacts",     to: "api/synapse#list_contacts"
    put    "contacts/:id", to: "api/synapse#update_contact"
    delete "contacts/:id", to: "api/synapse#delete_contact"

    # Templates
    get    "templates",              to: "api/synapse#list_templates"
    post   "templates",              to: "api/synapse#create_template"
    get    "templates/:slug",        to: "api/synapse#get_template"
    put    "templates/:slug",        to: "api/synapse#update_template"
    post   "templates/:slug/preview", to: "api/synapse#preview_template"
    delete "templates/:slug",        to: "api/synapse#delete_template"
  end
end
