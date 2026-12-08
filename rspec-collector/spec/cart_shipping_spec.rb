require "spec_helper"
require_relative "../kite_shop_cart"

RSpec.describe KiteShopCart do
  context "when calculating shipping" do
    it "waives kite shipping at the 100-dollar threshold" do
      expect(KiteShopCart.shipping(100)).to eq(0)
    end

    it "charges kite shipping just below the threshold" do
      expect(KiteShopCart.shipping(99)).to eq(10)
    end
  end


  it "failed but passed on retry" do
    retried = ENV["BUILDKITE_RETRY_COUNT"].to_i > 0
    expect(retried).to eq(true)
  end
end
