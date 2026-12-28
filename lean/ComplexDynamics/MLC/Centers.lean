/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Side
public import MLC.AreaMap

/-! # Section 10 of [Jas26b]: changing centers

Text: [Jas26b, Section 10], pp. 45-51. Bounds for the length `l(d)` of pairs (Definition 9.1) are passed from the center of a component to the center of
an attached satellite component (Lemma 10.1), and along a whole chain with one constant (Proposition 10.7).

| paper | Lean |
|---|---|
| Lemma 10.1 (a), (b), (c) | `L101a`, `L101b`, `L101c`, `Lemma_10_1`, `lemma_10_1` |
| Section 10.2, the ray along `c(s)` | `rays_follow` |
| Lemma 10.2 (a) | `lemma_10_2_a` (with `Gs_neg`) |
| Lemma 10.2 (b) | `RootModel` (existence of `Φ₀`, a hypothesis), `lemma_10_2_b` (the limit `Φ_s → Φ₀`) |
| Lemma 10.3 | `exists_vstar`, `Root.local_paths`, `lands_bd`, `L103_of` (all the facts together: the structure `Follow`) |
| Lemma 10.4 (a) | `lemma_10_4_a_neg`, `lemma_10_4_a_pos` |
| Lemma 10.4 (b) | `Pre.side`, `Follow.pre_neg`, `Follow.pre_pos`, `Follow.sides` |
| Lemma 10.5 (a), (b) | `lemma_10_5_a`, `lemma_10_5_b` |
| Lemma 10.6 | `lemma_10_6` |
| Section 10.5 | `pass` |
| Proposition 10.7 | `prop_10_7`; all together `section_10'` |

**Hypotheses.** ACCEPTED: `QSmall` (quasisymmetry), `MotionExt` (Słodkowski; Bers-Royden), `QcDisk` (Mori), `HempelBound`, `CuspUniformization`,
`GaussBonnet`, `Ext` (Böttcher coordinate at `∞`), `HasCharts`, `CenterCoord` (coordinates of the attracting and superattracting basins), `RaysLand`, the field
`RootRays.cycles`, the field `RootModel.hp`. NEW: `Prop_9_5_b` (Proposition 9.5(b)); in `RootFacts`: `RootRays.rays` ("the rays that land on the parabolic
cycle are fixed by `f^n`", Section 10.2), `RootModel.phases` and `RootModel.conj` (first half of Lemma 10.2(b), the parabolic Blaschke model).

**The induction of Proposition 10.7.** `D` and `p₀` are chosen before the component, its period and the depth: `D = (2 max(1, C₁₄))⁴` depends only on the
constant of Proposition 9.5. The loss of Lemma 10.1 is removed at every step before the next one is taken, so nothing accumulates along the chain.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
