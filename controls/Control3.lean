import Erdos139Bridge

open scoped Topology

namespace Control3

-- ALTERED TARGET 3 (the normalization by `N` dropped: raw `r k N` tending to 0;
-- a different, false proposition). The direct assignment below MUST fail with a
-- type mismatch.
theorem control (k : ℕ) (hk : 1 < k) :
    Filter.Tendsto (fun N => (FC139.r k N : ℝ)) Filter.atTop (𝓝 0) :=
  FC139.erdos_139 k hk

end Control3
