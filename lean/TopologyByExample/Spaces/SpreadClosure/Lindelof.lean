/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Closure
public import TopologyByExample.Spaces.SpreadClosure.Projection
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.ClosureCovers

/-!
# Lindelöf subspaces and closures of countably compact sets

In a regular space the part of the closure of a countably
compact set that lies in a Lindelöf superspace is compact.
This gives a useful obstruction to the existence of Lindelöf
neighbourhoods after refining a topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] [RegularSpace X]

/-- Countably compact subsets of regular Lindelöf spaces have compact closure.
The ambient space need only be Lindelöf along L. -/
theorem compact_trace {L D : Set X} (hl : IsLindelof L) (hd : IsCountablyCompact D)
    (hs : D ⊆ L) : IsCompact (L ∩ closure D) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hu hc ↦ ?_
  let I := ↥(L ∩ closure D)
  choose i hi using fun x : I ↦ mem_iUnion.mp (hc x.property)
  choose V hv hcl hs' using fun x : I ↦
    exists_mem_nhds_isClosed_subset ((hu (i x)).mem_nhds (hi x))
  obtain ⟨J,hj,hc'⟩ := (hl.inter_right isClosed_closure).elim_countable_subcover
    (fun x ↦ interior (V x)) (fun _ ↦ isOpen_interior) fun x hx ↦
      mem_iUnion.mpr ⟨⟨x,hx⟩,mem_interior_iff_mem_nhds.mpr (hv ⟨x,hx⟩)⟩
  have := hj.to_subtype
  have he : D ⊆ ⋃ a : J, interior (V a.val) := by
    intro x hx
    obtain ⟨a,ha,h⟩ := mem_iUnion₂.mp (hc' ⟨hs hx,subset_closure hx⟩)
    exact mem_iUnion.mpr ⟨⟨a,ha⟩,h⟩
  obtain ⟨F,hF⟩ := hd.elim_finite_subcover (fun _ ↦ isOpen_interior) he
  have hd' : closure D ⊆ ⋃ a ∈ F, V a.val := by
    refine closure_minimal (fun x hx ↦ ?_) (isClosed_biUnion_finset fun a _ ↦ hcl a.val)
    obtain ⟨a,ha,h⟩ := mem_iUnion₂.mp (hF hx)
    exact mem_iUnion₂.mpr ⟨a,ha,interior_subset h⟩
  refine ⟨F.image fun a ↦ i a.val,fun x hx ↦ ?_⟩
  obtain ⟨a,ha,h⟩ := mem_iUnion₂.mp (hd' hx.2)
  exact mem_iUnion₂.mpr ⟨_,Finset.mem_image_of_mem _ ha,hs' a.val h⟩

variable {P : Type} [Preorder P] {ℓ : X → P} [Spread ℓ] [T1Space X] [PerfectSpace X]
  [CountablePiWeight X] [AnticompactSpace X]

/-- Every Lindelöf subspace has empty interior in the modified topology. -/
theorem lindelof_empty_interior {L : Set (Modified ℓ)} (hl : IsLindelof L) :
    interior L = ∅ := by
  refine not_nonempty_iff_eq_empty.mp fun hn ↦ ?_
  obtain ⟨b,hb,⟨x,hx⟩,p,hp⟩ := exists_slice isOpen_interior hn
  obtain ⟨C,hc,he,hs⟩ := exists_mem_nhds_isClosed_subset (hb.mem_nhds hx)
  let D := {y | ℓ y = p} ∩ C
  have hd : IsCountablyCompact D := (label_compact p).inter_right he
  have hh : D ⊆ (tag ℓ).symm '' L := fun y hy ↦
    ⟨tag ℓ y,interior_subset (hp ⟨hs hy.2,hy.1.ge⟩),rfl⟩
  have hk := compact_trace (hl.image continuous_forget) hd hh
  apply Layered.infinite_layer (ℓ := ℓ) isOpen_interior
    ⟨x,mem_interior_iff_mem_nhds.mpr hc⟩ p
  apply (AnticompactSpace.finite_of_isCompact _ hk).subset
  intro y hy
  have hy' : y ∈ D := ⟨hy.2,interior_subset hy.1⟩
  exact ⟨hh hy',subset_closure hy'⟩

end TopologyByExample.SpreadClosure
