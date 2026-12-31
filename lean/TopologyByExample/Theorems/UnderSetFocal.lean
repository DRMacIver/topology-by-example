/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnderSetCovers
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Adding one focal point

An arbitrary open space sits above a new point with only one
neighbourhood. The new point costs at most one derived-set step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UnderSet

open Point

variable {X : Type*} [TopologicalSpace X] {D : Set X}

theorem separable [SeparableSpace X] : SeparableSpace (Point D) := by
  obtain ⟨s, hs, hd⟩ := exists_countable_dense X
  refine ⟨insert root (old '' s), (hs.image _).insert _, ?_⟩
  rintro (x | _)
  · exact closure_mono (subset_insert _ _)
      (image_closure_subset_closure_image embedding.continuous (mem_image_of_mem old (hd x)))
  exact subset_closure (mem_insert _ _)

theorem countable_dispersion [h : HasCountableDispersionSet X] :
    HasCountableDispersionSet (Point D) := by
  obtain ⟨s, hs, hd⟩ := h.exists_set
  refine ⟨insert root (old '' s), (hs.image _).insert _, ?_⟩
  rw [show (insert root (old '' s) : Set (Point D))ᶜ = old '' sᶜ by
    ext p
    cases p <;> simp]
  exact embedding.isEmbedding.isTotallyDisconnected_image.mpr hd

theorem restrict_derived (n : ℕ) :
    (old : X → Point D) ⁻¹' cbDerivedSetIter n univ ⊆ cbDerivedSetIter n univ := by
  induction n with
  | zero => exact subset_univ _
  | succ n ih =>
    intro x hx
    refine ⟨ih hx.1, closure_mono ?_ (embedding.isOpenMap.preimage_closure_subset_closure_preimage
      hx.2)⟩
    exact fun _ h ↦ ⟨ih h.1, fun he ↦ h.2 (congrArg old he)⟩

theorem rank {n : ℕ} (h : cbDerivedSetIter n (univ : Set X) = ∅) :
    cbDerivedSetIter (n + 1) (univ : Set (Point D)) = ∅ := by
  have hr (p : Point D) (hp : p ∈ cbDerivedSetIter n univ) : p = root := by
    cases p with
    | root => rfl
    | old x =>
      have hm := restrict_derived (D := D) n (a := x) hp
      rw [h] at hm
      exact hm.elim
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain ⟨z, _, hz, h'⟩ := mem_closure_iff.mp hy.2 _ isOpen_univ (mem_univ _)
  exact h' ((hr z hz).trans (hr y hy.1).symm)

/-- The extension below the entire space has a focal point. -/
theorem focal : HasFocalPoint (Point (univ : Set X)) := by
  refine ⟨root, ?_⟩
  rintro (x | _)
  · exact below (mem_univ x)
  exact specializes_refl _

private theorem sat {K : Set (Point D)} (h : IsSaturated K) :
    IsSaturated (old ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro x hx y hy
  exact isSaturated_iff_forall_specLE.mp h _ hx _
    (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map embedding.continuous))

theorem focal_coherent [hc : CoherentSpace X] : CoherentSpace (Point (univ : Set X)) := by
  constructor
  intro K L hk hs hl ht
  have full (S : Set (Point (univ : Set X))) (hS : IsSaturated S) (hr : root ∈ S) :
      S = univ := by
    apply eq_univ_of_forall
    rintro (x | _)
    · exact isSaturated_iff_forall_specLE.mp hS _ hr _
        (specLE_iff_specializes.mpr (below (mem_univ x)))
    exact hr
  by_cases hK : root ∈ K
  · rwa [full K hs hK, univ_inter]
  by_cases hL : root ∈ L
  · rwa [full L ht hL, inter_univ]
  have h := (hc.isCompact_inter _ _ (compact_old hk hK) (sat hs) (compact_old hl hL)
    (sat ht)).image (embedding (D := univ)).continuous
  rw [← preimage_inter, image_preimage_eq_of_subset] at h
  · exact h
  rintro (x | _) h
  · exact mem_range_self _
  exact (hK h.1).elim

end TopologyByExample.UnderSet
