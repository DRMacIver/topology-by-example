/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Forcing.CoherentNormality.Principles
import TopologyByExample.Forcing.CoherentNormality.Bridge
import TopologyByExample.Forcing.CoherentNormality.Models

/-!
# Consistency of the colouring principle and the separation principle

The colouring principle and the separation principle are given by closed sentences of set theory
which hold together in one countable transitive model of ZFC. In the same model
`𝔠 = 2^ℵ₁ = ℵ₂`, the tower number is `ℵ₁`, the splitting number, the bounding number and the
covering number of the meagre ideal are greater than `ℵ₁`, and there is no Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CoherentNormality

open CardinalCharacteristics SetTheory TopologyByExample.CoherentNormality
open scoped Cardinal

/-- The colouring principle and the separation principle together with cardinal arithmetic, values
of cardinal characteristics and Souslin's hypothesis. -/
@[expose] public def JointHypotheses : Prop :=
  (ColouringPrinciple ∧ SeparationPrinciple) ∧
    ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) ∧
    towerNumber = ℵ₁ ∧ splittingNumber ≠ ℵ₁ ∧ boundingNumber ≠ ℵ₁ ∧ meagreCoveringNumber ≠ ℵ₁ ∧
    ¬ SuslinLine.ExistsBinarySouslinTree

/-- The model `M` satisfies the sentence of a certificate for `P`. -/
private def Witnessed (M : CTM.{0}) (P : Prop) : Prop :=
  ∃ h : ConsistentWithZFC P, Satisfies M.carrier h.sentence

private theorem Witnessed.and {M : CTM.{0}} {P Q : Prop} (hp : Witnessed M P)
    (hq : Witnessed M Q) : Witnessed M (P ∧ Q) := by
  obtain ⟨p, h⟩ := hp
  obtain ⟨q, k⟩ := hq
  exact ⟨p.and q ⟨M, h, k⟩, h, k⟩

private theorem Witnessed.of_sentence {M : CTM.{0}} {P : Prop}
    {Q : (K : Set ZFSet.{0}) → [TransitiveModel K] → Prop}
    (hQ : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ Q K)
    (hu : Q Set.univ ↔ P) (h : Q M.carrier) : Witnessed M P := by
  obtain ⟨φ, hs, hφ⟩ := hQ
  exact ⟨⟨φ, hs, (hφ _).trans hu, M, (hφ _).mpr h⟩, (hφ _).mpr h⟩

private theorem exists_witnessed :
    ∃ M : CTM.{0}, Witnessed M (ColouringPrinciple ∧ SeparationPrinciple) ∧
      Witnessed M JointHypotheses := by
  obtain ⟨M, hM, hc, hcol, hsep⟩ := exists_ctm_colouring_separation.{0}
  have h₁ : Witnessed M (ColouringPrinciple ∧ SeparationPrinciple) :=
    (Witnessed.of_sentence ColouringPrincipleIn.exists_sentence colouringPrincipleIn_univ hcol).and
      (.of_sentence SeparationPrincipleIn.exists_sentence separationPrincipleIn_univ hsep)
  have hp : PowerAleph1EqContinuumIn M.carrier := by
    by_contra h
    exact absurd (hM.largePower.mpr h) (by decide)
  have ht : TowerNumberEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeTower.mpr h) (by decide)
  have hs : ¬ SplittingNumberEqAleph1In M.carrier := fun h ↦
    absurd (hM.smallSplitting.mpr h) (by decide)
  refine ⟨M, h₁, h₁.and (Witnessed.and ?_ (Witnessed.and ?_ (Witnessed.and ?_ (Witnessed.and ?_
    (Witnessed.and ?_ ?_)))))⟩
  · exact Witnessed.and ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
      ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
        satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩
  · exact ⟨towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
      satisfies_towerNumberEqAleph1Sentence_iff.mpr ht⟩
  · exact ⟨splittingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hs (satisfies_splittingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨boundingNumberEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeBounding.mp rfl (satisfies_boundingNumberEqAleph1Sentence_iff.mp h)⟩
  · exact ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
      fun h ↦ hM.largeCovering.mp rfl ((meagreCoveringEqAleph1Sentence_iff _).mp h)⟩
  · exact ⟨binarySouslinTreeIndependentOfZFC.consistentNot, fun h ↦
      hM.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

/-- **The colouring principle and the separation principle are consistent with ZFC.** One closed
sentence says that both hold, and it is true in a countable transitive model of ZFC. -/
public def principlesConsistentWithZFC :
    ConsistentWithZFC (ColouringPrinciple ∧ SeparationPrinciple) :=
  Classical.choice (let ⟨_, ⟨h, _⟩, _⟩ := exists_witnessed; ⟨h⟩)

/-- Both principles are consistent with ZFC together with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔱 = ℵ₁`, Souslin's
hypothesis and the inequalities `𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
public def jointHypothesesConsistentWithZFC : ConsistentWithZFC JointHypotheses :=
  Classical.choice (let ⟨_, _, h, _⟩ := exists_witnessed; ⟨h⟩)

end TopologyByExample.Forcing.CoherentNormality
