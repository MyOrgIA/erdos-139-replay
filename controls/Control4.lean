import Erdos139Bridge

open scoped Topology

namespace Control4

-- ALTERED TARGET 4 (the hypothesis `1 < k` dropped from the quantifier, claiming
-- the conclusion for every `k` unconditionally; false at k = 1). The direct
-- assignment below MUST fail with a type mismatch.
theorem control :
    ∀ (k : ℕ), Filter.Tendsto (fun N => (FC139.r k N / N : ℝ)) Filter.atTop (𝓝 0) :=
  FC139.erdos_139

end Control4
