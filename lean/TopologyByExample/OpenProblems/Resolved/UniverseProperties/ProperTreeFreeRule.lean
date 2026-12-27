/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.ProperTreeAxiom.Consequences
public import TopologyByExample.Forcing.ProperTreeAxiom.FreeConsequences
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.FarRelationRules

/-!
# The property `B` under the proper forcing axiom for a Souslin tree

The proper forcing axiom for a Souslin tree implies that every completely normal compact Hausdorff
space is sequentially compact. So this is consistent with a Souslin tree, `ℵ₁ < 𝔱` and an
uncountable `Q`-set, relative to a supercompact cardinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open UniverseProperty CardinalCharacteristics Forcing

/-- Rule: the proper forcing axiom for a Souslin tree implies `SA`. -/
theorem properTreeAxiom_imp_SA (h : SetTheory.ProperTreeAxiom) : SA :=
  SA_of_splittingFarHasFreeSequence h.splittingFarHasFreeSequence

/-- **Rule: the proper forcing axiom for a Souslin tree implies `B`.** -/
theorem properTreeAxiom_imp_B (h : SetTheory.ProperTreeAxiom) : B :=
  B_of_splittingFarHasFreeSequence h.splittingFarHasFreeSequence
    (J_iff_library.mpr h.separableCompletelyNormalTightness)

/-- **One model.** Relative to a supercompact cardinal it is consistent that the proper forcing
axiom for a Souslin tree holds, there are a Souslin tree and an uncountable `Q`-set, `ℵ₁ < 𝔱`,
`2^ℵ₁ = 𝔠 = ℵ₂`, separable completely normal compact Hausdorff spaces are countably tight, and
completely normal compact Hausdorff spaces are sequentially compact. -/
noncomputable def properTreeAxiomBConsistent : ConsistentRelativeToSupercompact
    (SetTheory.ProperTreeAxiom ∧ SuslinLine.ExistsBinarySouslinTree ∧ ℵ₁ < towerNumber ∧
      (∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧ 2 ^ ℵ₁ = 𝔠 ∧ 𝔠 = ℵ_ 2 ∧ J ∧ B) where
  sentence := properTreeAxiomTightConsistent.sentence
  isSentence := properTreeAxiomTightConsistent.isSentence
  faithful := properTreeAxiomTightConsistent.faithful.trans
    ⟨fun ⟨h, ht, hc, hp, hc2, _, hJ⟩ ↦ ⟨h, ht, hc, h.existsQSet, hp, hc2, J_iff_library.mpr hJ,
      properTreeAxiom_imp_B h⟩, fun ⟨h, ht, hc, _, hp, hc2, hJ, _⟩ ↦ ⟨h, ht, hc, hp, hc2, h.oca,
        J_iff_library.mp hJ⟩⟩
  model := properTreeAxiomTightConsistent.model

assert_standard_axioms properTreeAxiom_imp_SA
assert_standard_axioms properTreeAxiom_imp_B
assert_standard_axioms properTreeAxiomBConsistent

end TopologyByExample.UniversePrinciple
