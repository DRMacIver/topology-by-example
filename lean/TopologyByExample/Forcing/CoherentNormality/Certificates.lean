/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.Witnesses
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

private theorem exists_witness :
    ∃ M : CTM.{0}, M.Witnesses (ColouringPrinciple ∧ SeparationPrinciple) ∧
      M.Witnesses JointHypotheses := by
  obtain ⟨M, hM, hc, hcol, hsep⟩ := exists_ctm_colouring_separation.{0}
  have h : M.Witnesses (ColouringPrinciple ∧ SeparationPrinciple) :=
    .and (.of_sentence ColouringPrincipleIn.exists_sentence colouringPrincipleIn_univ hcol)
      (.of_sentence SeparationPrincipleIn.exists_sentence separationPrincipleIn_univ hsep)
  have hp : PowerAleph1EqContinuumIn M.carrier := by
    by_contra h
    exact absurd (hM.largePower.mpr h) (by decide)
  have ht : TowerNumberEqAleph1In M.carrier := by
    by_contra h
    exact absurd (hM.largeTower.mpr h) (by decide)
  have hs : ¬ SplittingNumberEqAleph1In M.carrier := fun h ↦
    absurd (hM.smallSplitting.mpr h) (by decide)
  exact ⟨M, h, .and h (.and (.arithmetic hc hp) (.and (.tower_eq ht) (.and (.splitting_ne hs)
    (.and (.bounding_ne (hM.largeBounding.mp rfl)) (.and (.covering_ne (hM.largeCovering.mp rfl))
      (.noSouslinTree (hM.souslinHypothesis.mp rfl)))))))⟩

/-- **The colouring principle and the separation principle are consistent with ZFC.** One closed
sentence says that both hold, and it is true in a countable transitive model of ZFC. -/
public def principlesConsistentWithZFC :
    ConsistentWithZFC (ColouringPrinciple ∧ SeparationPrinciple) :=
  Classical.choice (let ⟨_, h, _⟩ := exists_witness; h.consistent)

/-- Both principles are consistent with ZFC together with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔱 = ℵ₁`, Souslin's
hypothesis and the inequalities `𝔰, 𝔟, cov(ℳ) > ℵ₁`. -/
public def jointHypothesesConsistentWithZFC : ConsistentWithZFC JointHypotheses :=
  Classical.choice (let ⟨_, _, h⟩ := exists_witness; h.consistent)

end TopologyByExample.Forcing.CoherentNormality
