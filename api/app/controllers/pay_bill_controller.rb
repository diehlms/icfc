# typed: true
# frozen_string_literal: true

class PayBillController < ApplicationController
  extend T::Sig

  before_action :authenticate_user!

  def show; end
end
