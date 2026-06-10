module ChooseBestSum
  module_function

  def choose_best_sum(t, k, ls)
    combinations = ls.combination(k).map(&:sum)

    result = combinations.select { |n| n <= t }
    result.max
  end
end
