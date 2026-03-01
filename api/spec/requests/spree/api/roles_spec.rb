# frozen_string_literal: true

require 'spec_helper'

module Spree::Api
  describe 'Roles', type: :request do
    let(:admin) { create(:admin_user, spree_api_key: SecureRandom.hex) }

    it 'exposes roles index to authorized users' do
      get spree.api_roles_path, params: { token: admin.spree_api_key }
      expect(response.status).to_not eq(500)
    end

    # Further specs for create/update/destroy and permission_set assignment
    # should be added mirroring patterns from users_spec and stores_spec.
  end
end
