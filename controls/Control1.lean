import Erdos139Bridge

namespace Control1

-- ALTERED TARGET 1 (hypothesis weakened: `0 < k` instead of `1 < k`; the altered
-- statement is false for k = 1). The direct assignment below MUST fail with a
-- type mismatch.
theorem control (k : ℕ) (hk : 0 < k) :
    Filter.Tendsto (fun N => (FC139.r k N / N : ℝ)) Filter.atTop (𝓝 0) :=
  FC139.erdos_139 k hk

end Control1
