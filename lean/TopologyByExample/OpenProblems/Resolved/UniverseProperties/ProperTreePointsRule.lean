/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.CompactPoints.Principle
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ProperTreeFreeRule
import TopologyByExample.Forcing.CompactPoints.Internal
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CompactPointsRule
import TopologyByExample.Forcing.ProperTreeAxiom.PointsFull

/-!
# The property `A` under the proper forcing axiom for a Souslin tree

The proper forcing axiom for a Souslin tree implies that every countably tight compact Hausdorff
space is sequential. So this is consistent with a Souslin tree, `ℵ₁ < 𝔱` and an uncountable
`Q`-set, relative to a supercompact cardinal. The Souslin tree is arbitrary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open Forcing

/-- **The proper forcing axiom for a Souslin tree gives the principle on families of
ultrafilters**: a sequentially compact family gives all points unless there is a free sequence. -/
theorem SetTheory.ProperTreeAxiom.seqCompactPointsFull (h : SetTheory.ProperTreeAxiom) :
    SeqCompactPointsFull := by
  obtain ⟨φ, hφ, hs⟩ := SeqCompactPointsFullIn.exists_sentence
  exact seqCompactPointsFullIn_univ_iff.mp <| (hs Set.univ).mp <|
    satisfies_univ_imp_of_forall_ctm (φ := properTreeSentence) (ψ := φ)
      isSentence_properTreeSentence hφ
      (fun M hM ↦ (hs M.carrier).mpr (properTreePrincipleIn_iff.mp
        (satisfies_properTreeSentence_iff.mp hM)).choose_spec.seqCompactPointsFullIn)
      (satisfies_properTreeSentence_univ_iff.mpr h)

namespace UniversePrinciple

open UniverseProperty CardinalCharacteristics

/-- **Rule: the proper forcing axiom for a Souslin tree implies `A`.** -/
theorem properTreeAxiom_imp_A (h : SetTheory.ProperTreeAxiom) : A :=
  A_of_freeSequences h.seqCompactPointsFull h.splittingFarHasFreeSequence

/-- **One model.** Relative to a supercompact cardinal it is consistent that the proper forcing
axiom for a Souslin tree holds, there are a Souslin tree and an uncountable `Q`-set, `ℵ₁ < 𝔱`,
`2^ℵ₁ = 𝔠 = ℵ₂`, and the properties `J`, `B` and `A` hold: countably tight compact Hausdorff spaces
are sequential. -/
noncomputable def properTreeAxiomABConsistent : ConsistentRelativeToSupercompact
    (SetTheory.ProperTreeAxiom ∧ SuslinLine.ExistsBinarySouslinTree ∧ ℵ₁ < towerNumber ∧
      (∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) ∧ 2 ^ ℵ₁ = 𝔠 ∧ 𝔠 = ℵ_ 2 ∧
        J ∧ B ∧ A) where
  sentence := properTreeAxiomBConsistent.sentence
  isSentence := properTreeAxiomBConsistent.isSentence
  faithful := properTreeAxiomBConsistent.faithful.trans
    ⟨fun ⟨h, ht, hc, hq, hp, hc2, hJ, hB⟩ ↦ ⟨h, ht, hc, hq, hp, hc2, hJ, hB,
      properTreeAxiom_imp_A h⟩, fun ⟨h, ht, hc, hq, hp, hc2, hJ, hB, _⟩ ↦
        ⟨h, ht, hc, hq, hp, hc2, hJ, hB⟩⟩
  model := properTreeAxiomBConsistent.model

assert_standard_axioms properTreeAxiom_imp_A
assert_standard_axioms properTreeAxiomABConsistent

end UniversePrinciple

end TopologyByExample
