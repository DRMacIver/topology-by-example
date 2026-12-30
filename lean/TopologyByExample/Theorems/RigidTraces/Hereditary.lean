/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CountableSpread

/-!
# Countable extent in subspaces of nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : Y → X}

/-- Countable extent of an embedded subspace forces countable
intersection with every ambient nowhere dense set. -/
theorem small_preimage (hn : NodecSpace X) (he : IsEmbedding e)
    (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D))
    (M : Set X) (hm : IsNowhereDense M) : (e ⁻¹' M).Countable := by
  apply countableExtent_iff.mp hc _ ((hn _ hm).preimage he.continuous)
  apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
  intro D hd
  have h : IsClosed (e '' D) := hn _ (hm.mono (image_subset_iff.mpr hd))
  exact ⟨e ⁻¹' (e '' D), h.preimage he.continuous, by
    rw [preimage_image_eq _ he.injective, inter_eq_self_of_subset_left hd]⟩

/-- Using one point in each basis element meeting the set only
leaves a nowhere dense set outside the resulting closure. -/
theorem dense_modulo [hp : CountablePiWeight X] (A : Set X) :
    ∃ D ⊆ A, D.Countable ∧ IsNowhereDense (A \ closure D) := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hp.out
  let T := {V ∈ B | (V ∩ A).Nonempty}
  have : Countable T := (hc.mono (show T ⊆ B from fun _ h ↦ h.1)).to_subtype
  choose x hx ha using fun V : T ↦ V.property.2
  refine ⟨range x, range_subset_iff.mpr ha, countable_range _, isNowhereDense_iff_disjoint.mpr ?_⟩
  apply disjoint_left.mpr
  intro z hz hi
  obtain ⟨V, hb, hs⟩ := hr _ (isOpen_interior.sdiff isClosed_closure) ⟨z, hi, hz.2⟩
  obtain ⟨y, hy⟩ := (ho _ hb).2
  obtain ⟨w, hw, hw', _⟩ := mem_closure_iff.mp (interior_subset (hs hy).1) V (ho _ hb).1 hy
  let v : T := ⟨V, hb, w, hw, hw'⟩
  exact (hs (hx v)).2 (subset_closure (mem_range_self v))

/-- Countable intersection with the nowhere dense ideal suffices for
separability even when the subspace has empty interior. -/
theorem separable_of_small [CountablePiWeight X] (he : IsEmbedding e)
    (h : ∀ M : Set X, IsNowhereDense M → (e ⁻¹' M).Countable) : SeparableSpace Y := by
  obtain ⟨D, hd, hc, hn⟩ := dense_modulo (range e)
  refine ⟨⟨_, (hc.preimage he.injective).union (h _ hn), fun y ↦ ?_⟩⟩
  by_cases hy : e y ∈ closure D
  · refine closure_mono subset_union_left ?_
    rw [he.isInducing.closure_eq_preimage_closure_image, image_preimage_eq_of_subset hd]
    exact hy
  exact subset_closure (.inr ⟨mem_range_self y, hy⟩)

/-- In a nodec space with a countable π-base every subspace of
countable extent is hereditarily separable. -/
theorem hereditary [CountablePiWeight X] (hn : NodecSpace X) (he : IsEmbedding e)
    (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : HereditarilySeparableSpace Y :=
  ⟨fun _ ↦ separable_of_small (he.comp .subtypeVal)
    fun M hm ↦ (small_preimage hn he hc M hm).preimage Subtype.val_injective⟩

theorem hereditary_self [CountablePiWeight X] (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) : HereditarilySeparableSpace X :=
  hereditary hn .id hc

end TopologyByExample.RigidTraces
