/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import ErdosProblems.Erdos139

/-!
# Erdős Problem 139 — Formal Conjectures statement (restated for Lean 4.33.0)

Source of the statement: `google-deepmind/formal-conjectures` @ `0aa5d58b5378de6e94d15b858750e839e3d224ce`
(main HEAD, verified 2026-12-29), `FormalConjectures/ErdosProblems/139.lean`.
Unmodified snapshots of the upstream files:
* `reference/FC139_snapshot.lean` — the FC statement file;
* `reference/FC_AP_Basic_snapshot.lean` — FC's `FormalConjecturesForMathlib/Combinatorics/AP/Basic.lean`,
  which defines `Set.IsAPOfLengthWith` / `Set.IsAPOfLength` / `Set.IsAPOfLengthFree` /
  `Set.IsAPOfLengthFree.maxCard` used by the statement.

About the definitions: the vendored plby formalization carries its own
`Wikipedia/SzemeredisTheorem/FormalConjectures139.lean`, explicitly derived from FC's
`AP/Basic.lean`; it keeps exactly the statement-relevant definitions and drops auxiliary
lemmas. A comment-and-header-stripped diff of the two files (documented in
`reference/DEFINITIONS_CHECK.md`) shows the four statement-relevant declarations
(`Set.IsAPOfLengthWith`, `Set.IsAPOfLength`, `Set.IsAPOfLengthFree`,
`Set.IsAPOfLengthFree.maxCard`) are **verbatim identical**; therefore the FC `sorry`ed
theorem and the plby theorem are literally the same proposition, and no namespace
renaming of definitions is needed (unlike the erdos-8 replay).

Documented deviations from upstream (forced by the 4.33.0 toolchain):
* the upstream file lives in the FC build and imports `FormalConjecturesUtil`; we rely on
  the verbatim-identical definitions vendored inside the plby formalization instead;
* the `@[category research solved, ...]` attribute and its PALOMAR annotation are dropped
  (attributes unavailable outside the FC build; statement unaffected);
* the upstream namespace `Erdos139` is renamed to `FC139` here because the vendored plby
  formalization occupies the `Erdos139` namespace; the statement itself is
  word-for-word unchanged;
* the theorem is *proved* (not `sorry`ed) — in `Erdos139Bridge.lean`, inside this `FC139`
  namespace, from the vendored plby formalization.

The statement below is word-for-word the upstream one:

```
theorem erdos_139 (k : ℕ) (hk : 1 < k) :
    Filter.Tendsto (fun N => (r k N / N : ℝ)) Filter.atTop (𝓝 0)
```
with `noncomputable abbrev r := Set.IsAPOfLengthFree.maxCard`.

Erdős asked whether the largest subset of `{1, ..., N}` with no non-trivial k-term
arithmetic progression has size `o(N)`. Szemerédi (1975) proved yes; the vendored
plby/lean-proofs formalization (hypergraph regularity + removal + transference)
supplies the machine-checked proof.
-/

namespace FC139
end FC139
