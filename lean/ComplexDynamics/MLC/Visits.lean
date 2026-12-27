/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Phases

/-! # The visits of the critical orbit near the root, [Jas26b, Sections 16.2-16.4]

Lemma 16.2, Proposition 16.3, Lemma 16.4 and Proposition 16.5 of M. Jaswal, *Local connectivity at unbounded
denominators* (`papers/jas26b.pdf`, pp. 79-83), and the hypotheses `Passage.PassageHyp` of Sections 16.5 and 16.6, for
the family of ALL satellite components `Sat C Λ` with given `C > 0` and `Λ`. So the constants depend on `C`, `Λ` only,
which are absolute in the paper. CONDITIONAL on the fields of `Near.Cyc` and `Sat` (each with its number) and on
Schottky's theorem (ACCEPTED). No instance of `Sat` is given: it would be an actual satellite component.

* `lemma_16_2`, `prop_16_3`: the visits in the directed coordinates.
* `lemma_16_4`, `green_le`: coarse bounds through the root; `green_le` has the form of the field `green_le` of
  `Crossing.Inputs`.
* `passageHyp`: `PassageHyp` for all components and all phases; `passageHyp_zero`: the phase `0`.
* `prop_16_5_a`, `prop_16_5_b`, `prop_16_5_c`, `prop_16_5_d`: Proposition 16.5 in all phases.

Order of the proofs, without a circle: 15.4-15.6, 16.2, 16.3 (from 16.2 and Corollary 4.2(b)), 16.4 (from 16.3 and
Corollary 4.2(a)), 16.5 (from 16.3 and 16.4).

Variables. Section 15 uses `s = log(μ - 1)`, Section 16 uses `s = log v` with `v = log μ`. The exact change of variable is
`br s = s + log((e^v - 1)/v)`; nothing is approximated. The point `a = Jv` of the covering `𝒜` is `σ = s + log J`.

Differences in the proofs.
* 16.2: the constant is `1` because, by Proposition 15.5(c), the limit map is unbounded on `[0,1)`. This replaces the
  comparison of two inverse branches in the paper. The recursion of `Q(B^m(y_*))` is exact (`Qf_step`).
* 16.3: Schottky on one large disk about a point of the line `Im σ = π`, and the identity theorem along an
  ultrafilter, replace Montel's theorem on `𝒜₀`.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/
