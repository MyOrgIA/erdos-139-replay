/-
Copyright 2026 — bridge file authored for the erdos-139-replay project (DerFredy).
Bridge code is Apache 2.0; the vendored formalization is Apache 2.0 by its authors;
the FC statement is Apache 2.0 by the Formal Conjectures authors. See NOTICE.
-/
import ErdosProblems.Erdos139
import FC139

open scoped Topology

/-!
# Erdős Problem 139 — bridge from the plby formalization to the FC statement

This file proves the Formal Conjectures statement of Erdős Problem 139 (restated
verbatim in the `FC139` namespace) from `Erdos139.erdos_139`, the main theorem of

* plby/lean-proofs (commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`,
  `src/latest/ErdosProblems/Erdos139.lean`, Apache 2.0), vendored verbatim under
  `src/`, together with its full dependency closure
  `src/Wikipedia/SzemeredisTheorem/` (90 modules: hypergraph regularity, removal,
  transference, dense model — the complete Szemerédi development, 0 `sorry`).

Unlike the erdos-2/8 replays, here the plby hub and the FC statement are literally
the same proposition: the FC file (upstream `0aa5d58b`) even cites this exact plby
commit and line as its `formal_proof`. The definitions the statement depends on
(`Set.IsAPOfLengthWith`, `Set.IsAPOfLength`, `Set.IsAPOfLengthFree`,
`Set.IsAPOfLengthFree.maxCard`) are verbatim identical between FC's
`FormalConjecturesForMathlib/Combinatorics/AP/Basic.lean` and plby's
`Wikipedia/SzemeredisTheorem/FormalConjectures139.lean` (see
`reference/DEFINITIONS_CHECK.md`). The bridge is therefore a one-line namespace
transfer, fully checked by the kernel.

All mathematical credit stays with Endre Szemerédi (theorem, 1975), the
Formal Conjectures authors (statement) and plby/Codex/GPT-5.6 Sol (formalization).
-/

namespace FC139

/-- `r` as in the FC statement: the largest cardinality of a `k`-AP-free subset
of `{1, ..., N}`. -/
noncomputable abbrev r := Set.IsAPOfLengthFree.maxCard

/--
**Erdős Problem 139**:
Let $r_k(N)$ be the size of the largest subset of ${1,...,N}$ which does not contain a non-trivial
$k$-term arithmetic progression. Prove that $r_k(N) = o(N)$.
-/
theorem erdos_139 (k : ℕ) (hk : 1 < k) :
    Filter.Tendsto (fun N => (r k N / N : ℝ)) Filter.atTop (𝓝 0) :=
  Erdos139.erdos_139 k hk

end FC139

-- The bridge theorem must depend only on the three standard Lean axioms
-- (no `sorryAx`); the guard below fails the build otherwise.
/-- info: 'FC139.erdos_139' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms FC139.erdos_139
