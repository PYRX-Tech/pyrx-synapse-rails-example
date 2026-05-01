require "pyrx_synapse"

module Api
  class SynapseController < ApplicationController
    rescue_from PyrxSynapse::SynapseError do |e|
      render json: { error: e.message }, status: e.status
    end

    # POST /api/track
    def track
      result = synapse.track(
        external_id: params[:userId],
        event_name: params[:event],
        attributes: params[:attributes]&.to_unsafe_h || {}
      )
      render json: result
    end

    # POST /api/track/batch
    def track_batch
      events = (params[:events] || []).map do |e|
        h = e.respond_to?(:to_unsafe_h) ? e.to_unsafe_h : e.to_h
        snake_keys(h)
      end
      result = synapse.track_batch(events: events)
      render json: result
    end

    # POST /api/identify
    def identify
      result = synapse.identify(
        external_id: params[:userId],
        email: params[:email],
        properties: params[:properties]&.to_unsafe_h || {}
      )
      render json: result
    end

    # POST /api/identify/batch
    def identify_batch
      contacts = (params[:contacts] || []).map do |c|
        h = c.respond_to?(:to_unsafe_h) ? c.to_unsafe_h : c.to_h
        snake_keys(h)
      end
      result = synapse.identify_batch(contacts: contacts)
      render json: result
    end

    # POST /api/send
    def send_email
      body = request_body
      result = synapse.send_email(
        template_slug: body["template_slug"] || body["templateSlug"] || "",
        to: snake_keys(body["to"] || {}),
        attributes: body["attributes"] || {}
      )
      render json: result
    end

    # GET /api/contacts
    def list_contacts
      result = synapse.contacts.list(
        page: params.fetch(:page, 1).to_i,
        per_page: params.fetch(:limit, 20).to_i
      )
      render json: result
    end

    # PUT /api/contacts/:id
    def update_contact
      result = synapse.contacts.update(params[:id], request_body)
      render json: result
    end

    # DELETE /api/contacts/:id
    def delete_contact
      synapse.contacts.delete(params[:id])
      render json: { success: true }
    end

    # GET /api/templates
    def list_templates
      result = synapse.templates.list
      render json: result
    end

    # POST /api/templates
    def create_template
      result = synapse.templates.create(request_body)
      render json: result
    end

    # GET /api/templates/:slug
    def get_template
      result = synapse.templates.get(params[:slug])
      render json: result
    end

    # PUT /api/templates/:slug
    def update_template
      result = synapse.templates.update(params[:slug], request_body)
      render json: result
    end

    # POST /api/templates/:slug/preview
    def preview_template
      result = synapse.templates.preview(params[:slug], request_body)
      render json: result
    end

    # DELETE /api/templates/:slug
    def delete_template
      synapse.templates.delete(params[:slug])
      render json: { success: true }
    end

    private

    def synapse
      @synapse ||= PyrxSynapse::Client.new(
        api_key: ENV.fetch("SYNAPSE_API_KEY"),
        workspace_id: ENV.fetch("SYNAPSE_WORKSPACE_ID"),
        base_url: ENV.fetch("SYNAPSE_API_URL", "https://synapse-api.pyrx.tech")
      )
    end

    def request_body
      JSON.parse(request.raw_post)
    rescue JSON::ParserError
      {}
    end

    def snake_keys(hash)
      hash.transform_keys { |k| k.to_s.gsub(/([a-z])([A-Z])/, '\1_\2').downcase }
    end
  end
end
