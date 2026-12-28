# frozen_string_literal: true

# Account::Email::Variables module
module Account::Email::Variables
  extend ActiveSupport::Concern

  protected

  def form_params
    @form_params ||= params.expect(
      user: [ :current_password, :email ]
    ).to_h
  end
end
