/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Common
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.RandomValues
import TopologyByExample.Forcing.OmegaOneRandom.Meagre
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomSplitting.LaverRows
import TopologyByExample.Forcing.RandomSplitting.Partition
import TopologyByExample.Forcing.RandomTrees.GroundModels
import TopologyByExample.Forcing.RandomTrees.LaverNoTree

/-!
# Cardinal invariants in random models with separation and unpredictability

The choices of ground model give distinct values of the bounding and dominating
numbers, Borel's conjecture and the existence of closed partitions. The number
of random reals controls the uniformity of the meagre ideal. In all cases both
principles hold for either value of the power of `ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel RandomTrees

/-- Choose the ground for `𝔡 = ℵ₁` according to whether a partition is required. -/
private theorem dominatingGround (P : Bool) :
    ∃ W : CTM.{u}, IsIdealGround W.carrier ∧ DominatingNumberEqAleph1In W.carrier ∧
      MeagreUniformityEqAleph1In W.carrier ∧
      ∀ (κ : ZFSet.{u}) (hκ : κ ∈ W.carrier) (hω : ZFSet.omega ⊆ κ) G
        (hG : IsGeneric (randomPoset W.carrier κ hκ hω) G),
        P ↔ ClosedPartitionIn (W.extend _ hG).carrier := by
  cases P
  · obtain ⟨W, hW, hv, hA⟩ := exists_promise_idealGround.{u}
    exact ⟨W, hW, by simpa using hv.dominating, by simpa using hv.uniformity,
      fun _ _ _ _ hG ↦ iff_of_false Bool.false_ne_true
        (randomPoset_not_closedPartitionIn_of_avoiding W _ _ hA hG)⟩
  · obtain ⟨W, hW, hv, hP⟩ := exists_sacks_idealGround.{u}
    exact ⟨W, hW, by simpa using hv.dominating, by simpa using hv.uniformity,
      fun _ _ _ _ hG ↦ iff_of_true rfl (hP _ _ _ _ hG)⟩

/-- Both choices of closed partition for `𝔡 = non(ℳ) = ℵ₁`. -/
theorem exists_randomAleph1_dominating_principles (power P : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false P).Holds N.carrier ∧
      RandomAleph1PropertiesIn N.carrier := by
  obtain ⟨W, hW, hd, hn, hP⟩ := dominatingGround.{u} P
  exact randomAleph1_noTree_principles W hW (fun _ hG ↦
    OmegaOneRandom.invariantValues_of_dominating W _ _ hG
      (OmegaOneRandom.hasInjectionIn_aleph1_self W) hd hn (hP _ _ _ _ hG)) power

/-- Both choices of closed partition for `𝔡 = ℵ₁ < non(ℳ)`. -/
theorem exists_randomAleph2_dominating_principles (power P : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false P).Holds N.carrier ∧
      RandomAleph2PropertiesIn N.carrier := by
  obtain ⟨W, hW, hd, -, hP⟩ := dominatingGround.{u} P
  exact randomAleph2_noTree_principles W hW
    (fun _ hG ↦ randomAleph2_values_of_dominating W hd hG (hP _ _ _ _ hG)) power

/-- The Miller ground gives `non(ℳ) = ℵ₁ < 𝔡`. -/
theorem exists_randomAleph1_miller_principles (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      RandomAleph1PropertiesIn N.carrier := by
  obtain ⟨W, hW, hv⟩ := exists_miller_idealGround.{u}
  exact randomAleph1_noTree_principles W hW (fun _ hG ↦
    OmegaOneRandom.invariantValues_of_uniformity W _ _ hG (fun _ h ↦ h)
      (OmegaOneRandom.hasInjectionIn_aleph1_self W) (by simpa using hv.uniformity)
      (hv.dominating.mp rfl)) power

/-- The Cohen and Hechler grounds give both choices of the bounding number
with `𝔡 = non(ℳ) = ℵ₂` and failure of Borel's conjecture. -/
theorem exists_randomAleph2_bounding_principles (power b : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true b true false true false false).Holds N.carrier ∧
      RandomAleph2PropertiesIn N.carrier := by
  obtain ⟨W, hW, hb, hC⟩ : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
      (b ↔ ¬ BoundingNumberEqAleph1In W.carrier) ∧ ¬ MeagreCoveringEqAleph1In W.carrier := by
    cases b
    · obtain ⟨W, hW, hv⟩ := exists_cohen_idealGround.{u}
      exact ⟨W, hW, hv.bounding, hv.covering.mp rfl⟩
    · obtain ⟨W, hW, hb, hC⟩ := exists_hechler_idealGround.{u}
      exact ⟨W, hW, iff_of_true rfl hb, hC⟩
  exact randomAleph2_noTree_principles W hW (fun _ hG ↦
    randomPoset_values_of_not_covering W hb hC aleph2In_mem isOrdinal_aleph2In
      (omega_subset_alephNatIn 2) (fun _ h ↦ h) hG) power

/-- The Laver ground gives Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`. -/
theorem exists_randomAleph2_laver_principles (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      RandomAleph2PropertiesIn N.carrier := by
  obtain ⟨W, hA, hI, hc, hb, hp⟩ := exists_hitAvoidance_idealPrinciple.{u}
  refine randomAleph2_noTree_principles W ⟨hI, hc, hp⟩ (fun _ hG ↦
    randomAleph2_values_of_hitAvoidance W hA hb hG ?_) power
  exact existsSierpinskiSetIn_implies_splittingNumberEqAleph1In
    (randomPoset_existsSierpinskiSetIn W aleph2In_mem (omega_subset_alephNatIn 2)
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
      (hasInjectionIn_infinite_ord_prod_omega aleph2In_mem isOrdinal_aleph2In
        (omega_subset_alephNatIn 2)) hG)

assert_standard_axioms exists_randomAleph1_dominating_principles
assert_standard_axioms exists_randomAleph2_dominating_principles
assert_standard_axioms exists_randomAleph1_miller_principles
assert_standard_axioms exists_randomAleph2_bounding_principles
assert_standard_axioms exists_randomAleph2_laver_principles

end TopologyByExample.Forcing.UniverseProfile
