# frozen_string_literal: true

module Spree
  module Api
    class RolesController < Spree::Api::BaseController
      before_action :load_resource, only: [:show, :update, :destroy]

      def index
        authorize! :index, Spree::Role

        if params[:ids]
          ids = params[:ids].split(",").flatten
          @roles = Spree::Role.accessible_by(current_ability).where(id: ids)
        else
          @roles = Spree::Role.accessible_by(current_ability).ransack(params[:q]).result
        end

        @roles = paginate(@roles.distinct)
        respond_with(@roles)
      end

      def show
        respond_with(@role)
      end

      def new
        authorize! :new, Spree::Role
        respond_with(Spree::Role.new)
      end

      def create
        authorize! :create, Spree::Role

        @role = Spree::Role.new(role_params)

        if @role.save
          respond_with(@role, status: 201, default_template: :show)
        else
          invalid_resource!(@role)
        end
      end

      def update
        authorize! :update, @role

        if @role.update(role_params)
          respond_with(@role, status: 200, default_template: :show)
        else
          invalid_resource!(@role)
        end
      end

      def destroy
        authorize! :destroy, @role
        @role.destroy
        respond_with(@role, status: 204)
      end

      private

      def load_resource
        @role = Spree::Role.accessible_by(current_ability, :show).find(params[:id])
      end

      def role_params
        rp = params.require(:role).permit(permitted_role_attributes)
        rp.delete(:permission_set_ids) unless can?(:manage, Spree::Role)
        rp
      end
    end
  end
end
