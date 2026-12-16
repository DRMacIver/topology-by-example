/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import all TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact

/-!
# Star-countable refinements from compact neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking the complements gives open expansions with no common closure point. -/
theorem countably_paracompact_of_shrinking [h : ShrinkingSpace X] :
    CountablyParacompactSpace X := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc _ he
  have cov : ⋃₀ range (fun n ↦ (F n)ᶜ) = univ := by
    rw [sUnion_range, ← compl_iInter, he, compl_empty]
  obtain ⟨W, hw, hx⟩ := h.shrink _ (forall_mem_range.mpr fun n ↦ (hc n).isOpen_compl) cov
  refine ⟨fun n ↦ (closure (W (F n)ᶜ))ᶜ, fun n ↦ isClosed_closure.isOpen_compl,
    fun n x hxn hn ↦ (hw _ (mem_range_self n)).2 hn hxn, ?_⟩
  apply eq_empty_of_forall_notMem
  intro x hm
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hx x
  exact (closure_minimal (compl_subset_compl.mpr subset_closure)
    (hw _ (mem_range_self n)).1.isClosed_compl (mem_iInter.mp hm n)) hn

namespace CompactHausdorff

variable [WeaklyLocallyCompactSpace X] [ParaLindelofSpace X]

private theorem star_cover :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ v ∈ V, ∃ K, IsCompact K ∧ v ⊆ K) ∧
      ∀ i : V, {j : V | (i.val ∩ j.val).Nonempty}.Countable := by
  choose K hk hx using (exists_compact_mem_nhds (X := X))
  have cov : ⋃₀ range (fun x ↦ interior (K x)) = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, mem_interior_iff_mem_nhds.mpr (hx x)⟩
  obtain ⟨V, hv, hp⟩ := CoverRefinable.refineCover (self := ‹ParaLindelofSpace X›) _
    (forall_mem_range.mpr fun _ ↦ isOpen_interior) cov
  choose W hw hm using hp
  have step (v : Set X) (h : v ∈ V 0) : ∃ L, IsCompact L ∧ v ⊆ L := by
    obtain ⟨_, ⟨x, rfl⟩, hs⟩ := (hv 0).refines v h
    exact ⟨K x, hk x, hs.trans interior_subset⟩
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, step, fun i ↦ ?_⟩
  obtain ⟨L, hl, hs⟩ := step i i.property
  obtain ⟨t, -, ht⟩ := hl.elim_nhds_subcover W fun x _ ↦ hw x
  have hc := t.countable_toSet.biUnion fun x _ ↦ hm x
  refine (Set.Countable.preimage hc (Subtype.val_injective (p := fun s ↦ s ∈ V 0))).mono ?_
  rintro j ⟨y, hy, hyj⟩
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (ht (hs hy))
  exact mem_iUnion₂.mpr ⟨z, hz, j.property, y, hyj, hyz⟩

/-- The chain component of a cover member is clopen and covered by countably many compacts. -/
theorem lindelof_of_para_connected [PreconnectedSpace X] : LindelofSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
    let U (v : V) := v.val
    have mem (x : X) : ∃ i, x ∈ U i := by
      obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
      exact ⟨⟨v, hv⟩, hx⟩
    obtain ⟨x⟩ := h
    obtain ⟨i, hi⟩ := mem x
    let S := ⋃ n, {j | StarChain U n i j}
    have hs : S.Countable := countable_iUnion fun n ↦ countable_starChain hn n i
    let C := ⋃ j ∈ S, U j
    have hco : IsOpen C := isOpen_biUnion fun j _ ↦ ho _ j.property
    have hcl : IsClosed C := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      obtain ⟨j, hj⟩ := mem y
      refine mem_of_superset ((ho _ j.property).mem_nhds hj) ?_
      intro z hz hzc
      obtain ⟨k, hks, hkz⟩ := mem_iUnion₂.mp hzc
      obtain ⟨n, hn⟩ := mem_iUnion.mp hks
      exact hy (mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨n+1, k, hn, z, hkz, hz⟩, hj⟩)
    have he := (show IsClopen C from ⟨hcl, hco⟩).eq_univ
      ⟨x, mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨0, rfl⟩, hi⟩⟩
    choose K hK hsub using fun j : V ↦ hk _ j.property
    have := hs.to_subtype
    have eq : ⋃ j : S, K j.val = univ := eq_univ_of_forall fun y ↦ by
      obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ y : y ∈ C)
      exact mem_iUnion.mpr ⟨⟨j, hj⟩, hsub j hy⟩
    exact ⟨eq ▸ isLindelof_iUnion_isCompact (fun j : S ↦ hK j.val)⟩

/-- In a regular space each cover member above has compact closure. -/
theorem strong_of_para_regular [RegularSpace X] : StronglyParacompactSpace X := by
  obtain ⟨V, ho, hc, hk, hn⟩ := star_cover (X := X)
  have : ParacompactSpace X := paracompactSpace_of_starCountable_compactClosure
    (U := fun v : V ↦ v.val) (fun v ↦ ho _ v.property) (fun v ↦ by
      obtain ⟨_, hK, hs⟩ := hk _ v.property
      exact hK.closure_of_subset hs) (by simpa only [sUnion_eq_iUnion] using hc) hn
  exact strong_of_paracompact

end CompactHausdorff

end TopologyByExample
