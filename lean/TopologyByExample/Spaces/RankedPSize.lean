/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPCardinal
public import TopologyByExample.Spaces.RankedPChildren
public import TopologyByExample.Spaces.RankedPExtent

/-!
# The number of supports in each mode

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable (A : Type) [Nonempty A]

theorem sparse_power_lb : 2 ^ 𝔠 ≤ #(family A .sparse) := by
  obtain ⟨S, hs, he⟩ := large_support A
  have ht : 𝒫 S ⊆ family A .sparse := by
    intro B hb
    have h := truncate_mem .sparse S hs B
    rwa [inter_eq_self_of_subset_right hb] at h
  rw [← he, ← mk_powerset]
  exact mk_le_mk_of_subset ht

theorem sparse_tag_lb : #A ^ 𝔠 ≤ #(family A .sparse) := by
  obtain ⟨K, hk, he⟩ := independent A
  obtain ⟨d, hd⟩ := children hk
  let g (f : 𝒫 K → A) := range (fun S ↦ d S (f S))
  have hg : Function.Injective g := by
    intro f f' h
    funext S
    obtain ⟨T, ht⟩ := (show d S (f S) ∈ g f' from h ▸ (show d S (f S) ∈ g f from
      mem_range_self S))
    have hst : T = S := Subtype.ext (((hd T (f' T)).2.1.symm.trans
      (congrArg supp ht)).trans (hd S (f S)).2.1)
    subst T
    exact ((hd S (f S)).1.symm.trans (congrArg tag ht.symm)).trans (hd S (f' S)).1
  have hs : range g ⊆ family A .sparse := by
    rintro _ ⟨f, rfl⟩
    exact ranges_sparse hk (fun S ↦ (hd S (f S)).2.1) (fun S ↦ (hd S (f S)).2.2)
  have h := mk_le_mk_of_subset hs
  rwa [mk_range_eq g hg, mk_arrow, lift_id, lift_id, mk_powerset, he, two_power_aleph0] at h

theorem valids_card : #(valids A) = size A := by
  refine le_antisymm ((mk_set_le _).trans (label_le A)) ?_
  apply le_trans _ (show #(family A .sparse) ≤ #(valids A) from mk_image_le)
  rcases le_total #A 2 with ha | ha
  · rw [size, max_eq_left ha]
    exact sparse_power_lb A
  rw [size, max_eq_right ha]
  exact sparse_tag_lb A

/-- All three modes have the same number of points. -/
theorem space_card (q : Mode) : #(Space A q) = size A := by
  refine le_antisymm (space_le A q) ?_
  let f (a : valids A) := includeSet A q
    ⟨{a.val}, countable_singleton _, singleton_subset_iff.mpr a.property⟩
  rw [← valids_card A]
  exact mk_le_of_injective (f := f) (fun _ _ h ↦
    Subtype.ext (singleton_injective (congrArg Row.val h)))

end TopologyByExample.RankedP
