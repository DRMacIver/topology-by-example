/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.GammaSets.IntegerSubgroup
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Under CH, a metrizable `γ`-space of cardinality `𝔭`

Under CH the `Ω_Γ` subgroup of `ℤ^ℕ` of cardinality `𝔠` given by
`TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch` is a metrizable
`γ`-space of cardinality `𝔠 = ℵ₁ = 𝔭`, so the statement
`TopologyByExample.OpenProblems.RecentProgress3Part2.GerlitsNagyMetrizableGammaSpaceCardP`
holds under CH (`gerlitsNagyMetrizableGammaSpaceCardP_of_ch`).

This is a conditional consequence only. The catalogued question (TBE-OP-1061) asks whether such
a space exists in ZFC, and this file does not answer it: Orenshtein and Tsaban cite Miller's
result that there are no uncountable `γ`-sets in the Hechler model, which is not formalized here.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

/-- Under CH there is a metrizable `γ`-space of cardinality `𝔭`. This is a conditional
consequence only: it does not settle whether such a space exists in ZFC. -/
theorem gerlitsNagyMetrizableGammaSpaceCardP_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RecentProgress3Part2.GerlitsNagyMetrizableGammaSpaceCardP := by
  obtain ⟨G, hcard, hG⟩ := exists_omegaGamma_addSubgroup_of_ch hCH
  refine ⟨(G : Set (ℕ → ℤ)), inferInstance, inferInstance, omegaGamma_iff_isGammaSpace.1 hG, ?_⟩
  rw [CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_of_ch hCH, ← hCH]
  exact hcard

end TopologyByExample.SelectionPrinciples
