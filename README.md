# erdos-139-replay — Erdős Problem 139 (Szemerédi's theorem), Lean reproducibility package

Reproduces the machine-checked proof of the exact Formal Conjectures statement of
[Erdős Problem 139](https://www.erdosproblems.com/139) (`r_k(N) = o(N)`) and kernel-checks
it against the FC statement. Claim type: READERSHIP/reproducibility — all mathematical
credit: Szemerédi (1975); formalization: plby/lean-proofs; statement: Formal Conjectures.

## Pinned sources (all vendored verbatim)

| Source | Pin | Where |
|---|---|---|
| plby/lean-proofs | `8822f7ddef30fadbd92e1c6ab4ed897af356af5e` | `src/ErdosProblems/Erdos139.lean`, `src/Wikipedia/**` (91 modules, 1.54 MB — full Szemerédi development: hypergraph regularity, removal, transference; 0 `sorry`) |
| formal-conjectures `139.lean` | `0aa5d58b5378de6e94d15b858750e839e3d224ce` (main HEAD, verified 2026-12-29) | `reference/FC139_snapshot.lean` |
| formal-conjectures `Combinatorics/AP/Basic.lean` | same | `reference/FC_AP_Basic_snapshot.lean` |

FC's own `139.lean` cites plby@`8822f7ddef30…` `#L36` as its `formal_proof` attribute.
The statement-relevant definitions are byte-identical between FC and plby — see
`reference/DEFINITIONS_CHECK.md`.

## Layout

* `src/Wikipedia/**` + `src/ErdosProblems/Erdos139.lean` — vendored proof (unmodified).
* `src/FC139.lean` — the FC statement restated word-for-word in namespace `FC139`
  (documented deviations: namespace rename, dropped PALOMAR attribute; see file header).
* `src/Erdos139Bridge.lean` — proves `FC139.erdos_139` from `Erdos139.erdos_139`
  (one-line namespace transfer; the propositions are literally identical) and gates
  `#print axioms` with `#guard_msgs`.
* `controls/Control{1..4}.lean` — altered-target controls (weakened hypothesis, wrong
  limit `𝓝 1`, unnormalized function, dropped quantifier hypothesis); each MUST fail
  to typecheck, proving the bridge checks the right statement.
* `audit_139.lean` — standalone axiom audit via `LEAN_PATH`.
* `bridge_check.sh` — durable build + sorry-grep + axiom audit + controls harness.

## Reproduce

Toolchain: `leanprover/lean4:v4.33.0`, mathlib `v4.33.0`
(`lake exe cache get` for speed).

```
lake build            # must exit 0 with no sorryAx and the guard_msgs gate green
lean audit_139.lean   # with LEAN_PATH=.../.lake/build/lib/lean (+ package libs)
                      # expect: 'FC139.erdos_139' depends on axioms: [propext, Classical.choice, Quot.sound]
                      #         'Erdos139.erdos_139' depends on axioms: [propext, Classical.choice, Quot.sound]
lean controls/Control1.lean  # each of the 4 MUST fail with "type mismatch"
```

The build imports the whole vendored closure automatically (lake traces imports).
