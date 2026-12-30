/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeSmall
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.Separation
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Two bounds on the sizes of discrete layers

Hereditary collectionwise normality makes the layers countable in any
separable subspace. In a completely normal space Jones's inequality
bounds their size strictly below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Apply the small layer criterion to relatively compact neighbourhoods. -/
theorem one_of_coreCompact_small [T2Space X] [SigmaDiscreteSpace X] [CoreCompactSpace X]
    (hsmall : ∀ C : Set X, C.Countable → WayBelowOpen C univ →
      ∀ D : Set (closure C), IsDiscrete D → #D < Cardinal.lift.{u} boundingNumber) :
    Space .one X := by
  apply one_of_small_layers hsmall
  intro x
  obtain ⟨V, ho, hx, hv⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨V, hv, fun _ h ↦ h _ (ho.mem_nhds hx)⟩

/-- Apply the small layer criterion to the sets supplied by the k-Menger game. -/
theorem one_of_game_small [T2Space X] [SigmaDiscreteSpace X] [Space .four X]
    (hsmall : ∀ C : Set X, C.Countable → WayBelowOpen C univ →
      ∀ D : Set (closure C), IsDiscrete D → #D < Cardinal.lift.{u} boundingNumber)
    (h : CoverGames.Wins .compact .fin .history X) : Space .one X := by
  apply one_of_small_layers hsmall
  intro x
  obtain ⟨V, hv, -, ha⟩ := CoverGames.relative_absorption h x
  exact ⟨V, hv, ha⟩

omit [TopologicalSpace X] in
/-- Countable discrete layers are smaller than the bounding number. -/
theorem small_of_countable {D : Set X} (hd : D.Countable) :
    #D < Cardinal.lift.{u} boundingNumber := by
  refine hd.le_aleph0.trans_lt ?_
  rw [← Cardinal.lift_aleph0.{u, 0}]
  exact Cardinal.lift_lt.mpr aleph0_lt_boundingNumber

section Collectionwise

variable [HereditarilyCollectionwiseNormalSpace X]

/-- Hereditary collectionwise normality bounds the spread on separable subspaces. -/
private theorem small_of_collectionwise (C : Set X) (hc : C.Countable)
    (_ : WayBelowOpen C univ) (D : Set (closure C)) (hd : IsDiscrete D) :
    #D < Cardinal.lift.{u} boundingNumber := by
  have : HereditarilyCollectionwiseNormalSpace (closure C) :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : Countable C := hc.to_subtype
  have : SeparableSpace (closure C) := SeparableSpace.of_denseRange
    (inclusion (subset_closure : C ⊆ closure C)) ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have : CountableSpread (closure C) :=
    SatM.countableSpread_of_ccc_hereditarilyCollectionwiseNormal
      countableChainCondition_of_separableSpace
  exact small_of_countable (CountableSpread.out D hd)

variable [T1Space X] [SigmaDiscreteSpace X]

/-- Hereditary collectionwise normality gives the first α-property in the
core-compact case. -/
theorem one_of_collectionwise_coreCompact [CoreCompactSpace X] : Space .one X := by
  have : CompletelyNormalSpace X := completelyNormal_of_hereditaryCollectionwise
  exact one_of_coreCompact_small small_of_collectionwise

/-- With hereditary collectionwise normality the game upgrades α₄ to α₁. -/
theorem one_of_collectionwise_game [Space .four X]
    (h : CoverGames.Wins .compact .fin .history X) : Space .one X := by
  have : CompletelyNormalSpace X := completelyNormal_of_hereditaryCollectionwise
  exact one_of_game_small small_of_collectionwise h

end Collectionwise

section Jones

variable [CompletelyNormalSpace X]

/-- If the bounding number is the continuum, Jones's inequality suffices. -/
private theorem small_of_jones (hb : boundingNumber = 𝔠) (C : Set X) (hc : C.Countable)
    (_ : WayBelowOpen C univ) (D : Set (closure C)) (hd : IsDiscrete D) :
    #D < Cardinal.lift.{u} boundingNumber := by
  have : Countable C := hc.to_subtype
  have : SeparableSpace (closure C) := SeparableSpace.of_denseRange
    (inclusion (subset_closure : C ⊆ closure C)) ((denseRange_inclusion_iff _).mpr Subset.rfl)
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  rw [hb, Cardinal.lift_continuum]
  exact (#D).cantor.trans_le two_pow_mk_le_continuum_of_completelyNormalSpace

variable [T1Space X] [SigmaDiscreteSpace X]

/-- A maximal bounding number gives the first α-property in the core-compact case. -/
theorem one_of_bounding_coreCompact [CoreCompactSpace X] (hb : boundingNumber = 𝔠) :
    Space .one X :=
  one_of_coreCompact_small (small_of_jones hb)

/-- A maximal bounding number upgrades α₄ to α₁ with a winning k-Menger strategy. -/
theorem one_of_bounding_game [Space .four X] (hb : boundingNumber = 𝔠)
    (h : CoverGames.Wins .compact .fin .history X) : Space .one X :=
  one_of_game_small (small_of_jones hb) h

end Jones

/-- A maximal tower number entails a maximal bounding number. -/
theorem bounding_of_tower (h : towerNumber = 𝔠) : boundingNumber = 𝔠 :=
  boundingNumber_le_continuum.antisymm (h.ge.trans towerNumber_le_boundingNumber)

/-- If the continuum is at most ℵ₂, a bounding number above ℵ₁ is maximal. -/
theorem bounding_of_low_continuum (hc : ¬ (aleph 2 : Cardinal.{0}) < 𝔠)
    (hb : ¬ boundingNumber = ℵ₁) : boundingNumber = 𝔠 := by
  refine boundingNumber_le_continuum.antisymm ((le_of_not_gt hc).trans ?_)
  rw [← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt (aleph_one_le_boundingNumber.lt_of_ne' hb)

end TopologyByExample.Alpha
