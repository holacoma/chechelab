require "test_helper"

class ChooseBestSumTest < ActiveSupport::TestCase
  include ChooseBestSum

  def setup_fixtures(*); end
  def teardown_fixtures(*); end

  context "Basic tests" do
    should "return the biggest sum of k distances not exceeding t" do
      ts = [50, 55, 56, 57, 58]
      assert_equal 163, choose_best_sum(163, 3, ts)
    end

    should "return nil when not enough towns to form a combination of k" do
      ts = [50]
      assert_nil choose_best_sum(163, 3, ts)
    end

    should "return the best sum when multiple combinations exist" do
      ts = [91, 74, 73, 85, 73, 81, 87]
      assert_equal 228, choose_best_sum(230, 3, ts)
    end

    should "return nil when all combinations exceed t" do
      ts = [50, 55, 56, 57, 58]
      assert_nil choose_best_sum(100, 3, ts)
    end

    should "return the exact limit when a combination matches t precisely" do
      ts = [50, 55, 57, 58, 60]
      assert_equal 173, choose_best_sum(174, 3, ts)
    end

    should "not modify the input list" do
      ts = [50, 55, 56, 57, 58]
      original = ts.dup
      choose_best_sum(163, 3, ts)
      assert_equal original, ts
    end

    should "handle k equal to the size of the list" do
      ts = [10, 20, 30]
      assert_equal 60, choose_best_sum(60, 3, ts)
    end

    should "handle k equal to 1" do
      ts = [10, 20, 30]
      assert_equal 30, choose_best_sum(30, 1, ts)
    end

    should "handle duplicate distances" do
      ts = [73, 73, 74]
      assert_equal 220, choose_best_sum(220, 3, ts)
    end
  end
end
