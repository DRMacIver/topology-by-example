/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidelyConnected.Graphs
public import TopologyByExample.Theorems.ZeroDimensionalUnions
import all TopologyByExample.Theorems.PolishSpacesCore

/-!
# Traces of the residual suspension on individual leaves

Every vertical arc loses a dense set of heights. Its surviving points form a
zero-dimensional subspace of that arc. The countable closed sum theorem then
applies to the surviving part of an entire leaf of the suspension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.LiphamSuspension

open PolishSpaces

/-- A vertical closed interval embeds in the suspension since the odometer has no
fixed points. -/
theorem isClosedEmbedding_fibre (x : Cantor) : IsClosedEmbedding (mkK x) := by
  have hc : Continuous (mkK x) := continuous_mkK.comp (continuous_const.prodMk continuous_id)
  have hn : x ≠ addOne x := by
    intro h
    have he := congrFun h 0
    cases heq : x 0 <;> simp [addOne, heq] at he
  apply hc.isClosedEmbedding
  intro r s he
  rcases Quotient.exact he with h | ⟨_, _, h⟩ | ⟨_, _, h⟩
  · exact congrArg Prod.snd h
  · exact (hn h).elim
  · exact (hn h).elim

/-- An arc loses a height in each nonempty interval, so its trace is zero-dimensional. -/
theorem zeroDimensional_heights (x : Cantor) :
    ZeroDimensionalSpace (mkK x ⁻¹' carrier) := by
  let f : (mkK x ⁻¹' carrier) → ℝ := fun t ↦ t.val.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  apply zeroDimensional_of_embedding_real_dense_compl hf
  rw [dense_iff_exists_between]
  intro a b hab
  by_cases ha : a < 0
  · obtain ⟨r, hr, hr'⟩ := exists_between (lt_min hab ha)
    refine ⟨r, fun h ↦ ?_, hr, (lt_min_iff.mp hr').1⟩
    obtain ⟨t, rfl⟩ := h
    exact (lt_min_iff.mp hr').2.not_ge t.val.property.1
  by_cases hb : 1 < b
  · obtain ⟨r, hr, hr'⟩ := exists_between (max_lt hab hb)
    refine ⟨r, fun h ↦ ?_, (max_lt_iff.mp hr).1, hr'⟩
    obtain ⟨t, rfl⟩ := h
    exact (max_lt_iff.mp hr).2.not_ge t.val.property.2
  obtain ⟨j, hj⟩ := level_between (le_of_not_gt ha) (le_of_not_gt hb) hab
  refine ⟨jumpL j.val x, fun h ↦ ?_, (hj x).1, (jumpL_le_jumpU _ _).trans_lt (hj x).2⟩
  obtain ⟨t, ht⟩ := h
  have ht' : mkK x t.val ∈ carrier := t.property
  exact mem_iInter.mp ht' j ((mkK_mem_deleted j x _).mpr (.inl ht))

theorem zeroDimensional_fibre (x : Cantor) :
    ZeroDimensionalSpace ↥(carrier ∩ range (mkK x)) := by
  have h := zeroDimensionalSpace_image (isClosedEmbedding_fibre x).isInducing
    (zeroDimensional_heights x)
  rwa [image_preimage_eq_inter_range] at h

/-- A subset of the residual space lying in one leaf is zero-dimensional. -/
theorem zeroDimensional_of_leaf {S : Set K} (hs : S ⊆ carrier) {x : Cantor}
    (hx : S ⊆ leaf x) : ZeroDimensionalSpace S := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℤ
  let D (k : ℕ) := (Subtype.val : S → K) ⁻¹' range (mkK (odometerPow (e k) x))
  apply zeroDimensionalSpace_of_countable_isClosed_union D
  · intro k
    exact (isClosedEmbedding_fibre _).isClosed_range.preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro u
    obtain ⟨y, t, _, ht⟩ := exists_rep_Ico u.val
    have hl : mkK y t ∈ leaf x := ht.symm ▸ hx u.property
    obtain ⟨j, rfl⟩ := (mem_leaf_iff_orbit x y t).mp hl
    obtain ⟨k, rfl⟩ := he j
    exact mem_iUnion.mpr ⟨k, t, ht⟩
  · intro k
    exact zeroDimensionalSpace_preimage (zeroDimensional_fibre _)
      (inter_subset_inter_left _ hs)

/-- A nondegenerate preconnected subset of the residual space is dense in the
ambient suspension. -/
theorem dense_of_nontrivial {S : Set K} (hs : S ⊆ carrier) (hc : IsPreconnected S)
    (hnt : ¬ S.Subsingleton) : Dense S := by
  by_contra hn
  obtain ⟨x, hx⟩ := subset_leaf_of_isPreconnected_not_dense hc hn
  have : ZeroDimensionalSpace S := zeroDimensional_of_leaf hs hx
  have : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hc
  have h := subsingleton_of_preconnected_totallyDisconnected (α := S)
  exact hnt fun a ha b hb ↦ congrArg Subtype.val (h.elim ⟨a, ha⟩ ⟨b, hb⟩)

end TopologyByExample.LiphamSuspension
