import Erdos139Bridge

open scoped Topology

namespace Control2

-- ALTERED TARGET 2 (limit changed: tending to `𝓝 1` instead of `𝓝 0`; a
-- different, false proposition). The direct assignment below MUST fail with a
-- type mismatch.
theorem control (k : ℕ) (hk : 1 < k) :
    Filter.Tendsto (fun N => (FC139.r k N / N : ℝ)) Filter.atTop (𝓝 1) :=
  FC139.erdos_139 k hk

end Control2
