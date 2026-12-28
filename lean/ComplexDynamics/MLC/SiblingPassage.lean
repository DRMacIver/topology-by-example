/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Positions

/-!
# Sections 19 and 20 of [Jas26b]: the points at the angles of the sibling, and the passages along its ray

Everything is stated for a family `S : ι → Rec` of records along a filter `L` ("`p → ∞`", structure `Lg`; for
`q = ⌊p^{θ/2}⌋` it holds along `p → ∞`, `Lg.of_theta`), under the structure `Fam` (hypotheses from Sections 14, 16,
17, each labelled there) and `Bot` (ACCEPTED: the Böttcher coordinate, with an `example`). `o(1)` statements are
"for every `κ > 0`, eventually along `L`"; constants obtained by compactness come from ultrafilter arguments
(`by_ultra`, `by_ultraN`) and depend only on the family and the filter, not on `q`, `m`, the parameter or the depth.

Proved here (with the hypotheses stated in each docstring):
* (19.1) `Rec.F_y`, (19.6) `Rec.F_ze`, `Rec.F_iter_ze`, (20.1) `Rec.z_eq_ze`;
* Lemma 19.4: `lemma_19_4`, from hypothesis `h193` (the position of `ζ_j(s)`, which the paper derives from Lemma 19.3);
* Lemma 20.3: `lemma_20_3`; Lemma 20.4: `lemma_20_4`;
* Lemma 20.5: `direction`, `one_interval`, `lemma_20_5` (hypotheses `h194` = Lemma 19.4, discharged by `lemma_19_4`,
  and `hcrit`, the critical points of `F^l` that the paper takes from Lemmas 18.4, 18.5 and 20.1(b));
  `lemma_20_5_ray` is the form of the field `Chains.Ray.lem205`;
* Lemma 20.6: `lemma_20_6_first` (first range, one parameter), `range2_key`, `lemma_20_6` (both ranges, along a
  continuous path of parameters on the ray, by the closed-open argument of the paper); the form of `Chains.Ray.lem206`;
* `ray_passage`: the field `Chains.Ray.passage` (Proposition 16.9(a) with `j = l`, `β = 0`).

Not formalized: Lemmas 19.1, 19.2, 19.3 (collars of Section 17 and normality), Lemma 20.1(b),(c) (holomorphic motions)
and Lemma 20.2 (Section 18), hence the field `Chains.Ray.lem202`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
