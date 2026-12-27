/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Conclusion

/-!
# The critical orbit near a nearly neutral cycle: Sections 4 and 5 of [Jas26d], for `d = 2` (`P z = z ^ 2 + c`)

| paper | here |
|---|---|
| Proposition 4.1 | `prop_4_1` (core: `Seq.false`; Step 1: `step1`; (4.2): `separation`) |
| Corollary 4.2 | `cor_4_2`; `cor42 : Quad.Cor42` |
| Lemma 4.3 | `lemma_4_3_a`, `lemma_4_3` |
| Proposition 4.4 | `prop_4_4` (Step 1: `scales_of_sep`; (4.5): `neg_sep`; Step 2: `prop_4_4_b`); `prop44 : Quad.Prop44` |
| Proposition 5.1 | `prop_5_1`; `prop51 : Quad.Prop51` |
| Proposition 5.2 | `Big.disjoint`, `Big.crit_near`, `Big.return_model`, `Big.branch`; `prop52 : Quad.Prop52` |
| (2.6), for `MLC.NoTwins` | `prop26 : Quad.Prop26` |
| Theorem 1.1, `d = 2` | `no_twins_of_textbook` |

ACCEPTED inputs, and no others: `Cusp.Uniformization` (cusp charts exist; `ℂ \ E` has area `2 π (#E - 1)`) and
`Near.Schottky`. There is no NEW hypothesis.

All constants are chosen before `c`, the period `p` and the cycle. In `Hyp` the cycle is numbered so that `b 0` has the
smallest modulus. `spacing (orb p b) (b i)` is `s_i`, `zz c j` is `z_j`, `sig` is `σ_j`, `Pj` is `Π_j`.

Differences in the proofs.
* 4.1, Step 3: instead of `Ω̂` and its Riemann map (or an entire limit), a logarithm of `G(z)/z` on polynomial hulls
  (`no_second_fixed`). Step 4 as in the paper, with a worse constant. Step 5: the exit point is a point of the frontier of
  the image of the limit chart; no Hausdorff limit of `A(E)`; Schottky's theorem replaces Hempel's bound. Limits are taken
  along an ultrafilter.
* 4.2, 4.3, 4.4 are proved with explicit constants, without passing to sequences. The lower bound in 4.4(a) uses the
  inverse branch of `P^{j-1}` at `z_j` and Koebe's quarter theorem instead of (4.4) and (2.2); (4.5) follows from transport.
* 5.2 holds for the whole sequence, without extraction.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
