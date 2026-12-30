/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilterWords.Asymmetric
public import TopologyByExample.Theorems.FilterWords.CompactSubcover
public import TopologyByExample.Theorems.FilterWords.CompactTargets
public import TopologyByExample.Theorems.FilterWords.ThinTraces
public import TopologyByExample.Theorems.FilterWords.Involution
public import TopologyByExample.Theorems.FilterWords.Refinements
public import TopologyByExample.Theorems.FilterWords.Size

/-!
# Covering properties of the asymmetric ordered tree

The long side controls the diagonal, Lindelöf Σ and finite-memory
selection. The short side permits compact targets to be handled
by countable subfamilies but not by finite selections in a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

open Sided

namespace Asymmetric

open Cardinal hiding univ

/-- There are ℵ₁ letters. -/
theorem card_letters : #Letter = ℵ₁ := by
  have h : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType,Ordinal.card_omega]
  rw [Letter,mk_sum,lift_id,lift_id,h,mk_nat]
  exact add_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le

/-- Finite words have the same cardinality as the alphabet. -/
theorem card : #Space = ℵ₁ := (mk_tree F).trans card_letters

/-- Under CH the tree has size continuum. -/
theorem continuum_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #Space = 𝔠 := card.trans h.symm

/-- Under CH the tree is not smaller than the continuum. -/
theorem not_less_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ #Space < 𝔠 :=
  (continuum_of_ch h).not_lt

/-- Without CH the tree is smaller than the continuum. -/
theorem less_of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Space < 𝔠 :=
  card.trans_lt (lt_of_le_of_ne aleph_one_le_continuum h.symm)

/-- Without CH the tree does not have size continuum. -/
theorem not_continuum (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : #Space ≠ 𝔠 :=
  (less_of_not_ch h).ne

/-- Countable exceptions suffice to code a base. -/
theorem weight : WeightAtMostContinuum Space :=
  weight_le cocountable_le (card_letters.trans_le aleph_one_le_continuum)

/-- Arbitrary ordered pairs of distinct points can be matched. -/
theorem homogeneous : StronglyTwoHomogeneousSpace Space := strongly_two_homogeneous omits

/-- Disjoint refinements exist in every subspace. -/
theorem hereditary : HereditarilyParacompactSpace Space := hereditarily_paracompact omits

/-- A homeomorphism need not have a fixed point. -/
theorem fixed : ¬ HomeomorphismFixedPointProperty Space := no_fixed_point_property omits

/-- Countable intersections preserve an entire child cone. -/
theorem almost : AlmostPSpace Space := almost_p centred

/-- Cones at the points of a decreasing family witness the delta property. -/
theorem delta : DeltaSetSpace Space := delta_space

/-- Initial segments of the decomposition by length are closed. -/
theorem levels : WeaklySigmaDiscreteSpace Space := weakly_sigma_discrete

/-- All compact sets are countable. -/
theorem countable_compacts : CompactSetsCountable Space := by
  refine compact_sets_countable omits (countable_range (Sum.inr : ℕ → Letter))
    fun E he hd ↦ mem_tails.mpr ⟨left_avoids he,?_⟩
  exact Eventually.of_forall fun n hn ↦ disjoint_left.mp hd hn (mem_range_self n)

/-- The long side obstructs a Lindelöf Σ representation. -/
theorem not_sigma : ¬ LindelofSigma Space :=
  not_lindelof_sigma (e := long) omits long_no_limit

/-- With full history the second player wins with single choices. -/
theorem rothberger : CoverGames.Wins .point .one .history Space := strategic cocountable_le

/-- Remembering one prior cover is insufficient even for finite choices. -/
theorem not_two : ¬ CoverGames.Wins .point .fin .two Space :=
  not_two_markov (e := long) omits long_no_limit

/-- Right tails supply the countable family of traces needed for
a countable subcover for compact targets. -/
theorem k_lindelof : CoverGames.CountableSubcover .compact Space := by
  let E (n : ℕ) := (Sum.inr : ℕ → Letter) '' Ici n
  refine k_lindelof_of_extensions cocountable_le E (fun A ha ↦ ?_) (fun D hd n ↦ ?_)
  · obtain ⟨n,hn⟩ := eventually_atTop.mp (mem_tails.mp ha).2
    exact ⟨n,image_subset_iff.mpr fun i hi ↦ hn i hi⟩
  exact mem_tails.mpr ⟨(left_avoids hd).mono fun _ h ↦ Or.inr h,
    (eventually_ge_atTop n).mono fun _ h ↦ Or.inl (mem_image_of_mem _ h)⟩

/-- The convergent sequence on the short side rules out k-Menger. -/
theorem not_k_menger : ¬ CoverGames.Wins .compact .fin .sequence Space :=
  fun h ↦ no_limit_of_k_menger omits h _ short_limit

end Asymmetric

end TopologyByExample.FilterTree
