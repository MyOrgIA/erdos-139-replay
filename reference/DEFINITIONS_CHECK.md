# Verbatim check: FC definitions vs plby's derived file

Question: the FC statement of #139 uses `Set.IsAPOfLengthFree.maxCard` from
FC's `FormalConjecturesForMathlib/Combinatorics/AP/Basic.lean` (vendored
unmodified at `FC_AP_Basic_snapshot.lean`). The replay build compiles the
definitions vendored inside the plby formalization
(`src/Wikipedia/SzemeredisTheorem/FormalConjectures139.lean`, which plby
explicitly marks as "derived from Formal Conjectures … This file has been
modified"). Are the statement-relevant definitions the same?

Method: text comparison of both files (headers/comments stripped; then a
whitespace-normalized extraction of each declaration).

Result — the four statement-relevant declarations are identical
(modulo line-wrapping and the `namespace Set.IsAPOfLengthFree` qualification
of `maxCard`, which is pure notation):

| Declaration | FC `AP/Basic.lean` | plby `FormalConjectures139.lean` | identical |
|---|---|---|---|
| `Set.IsAPOfLengthWith` | `ENat.card s = l ∧ s = {a + n • d | (n : ℕ) (_ : n < l)}` | same | YES |
| `Set.IsAPOfLength` | `∃ a d : α, s.IsAPOfLengthWith l a d` | same | YES |
| `Set.IsAPOfLengthFree` | `∀ t ⊆ s, t.IsAPOfLength l → l ≤ 1` | same | YES |
| `Set.IsAPOfLengthFree.maxCard` | `sSup {Finset.card S | (S) (_ : S ⊆ Finset.Icc 1 N) (_ : (S : Set ℕ).IsAPOfLengthFree k)}` | same (body after `:=` byte-identical) | YES |

What plby dropped: auxiliary lemmas not needed for their proof
(`List.IsAPOfLength*`, `maxCard_zero/one`, pair lemmas, `ThreeAPFree` bridge, …).
None of them appears in the statement of `erdos_139`.

Consequence: the FC theorem (`reference/FC139_snapshot.lean`, `sorry`ed
upstream) and the plby theorem `Erdos139.erdos_139` are literally the same
proposition — this is consistent with the FC file itself citing
`plby/lean-proofs@8822f7ddef30fadbd92e1c6ab4ed897af356af5e` … `#L36` as the
`formal_proof` attribute for exactly this theorem. The kernel-verified bridge
(`src/Erdos139Bridge.lean`) is therefore a namespace transfer, and any
deviation would fail to typecheck.

Reproduce:
```
diff <(strip-comments FC_AP_Basic_snapshot.lean) \
     <(strip-comments src/Wikipedia/SzemeredisTheorem/FormalConjectures139.lean)
```
(remaining diff hunks are headers, imports and dropped auxiliary lemmas only).
