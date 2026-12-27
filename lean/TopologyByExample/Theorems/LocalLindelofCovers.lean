/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCountableCovers
import Mathlib.Tactic.TypeStar

/-!
# Countable stars in locally Lindelöf para-Lindelöf spaces

A locally countable open refinement of a cover by interiors of
Lindelöf neighbourhoods has a locally countable intersection graph.
In a connected space this yields a countable cover by Lindelöf sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocallyLindelofSpace

variable {X : Type*} [TopologicalSpace X]

/-- A Lindelöf subset meets countably many members of a locally countable family. -/
theorem countable_meeting {V : Set (Set X)}
    (h : ∀ x, ∃ t ∈ 𝓝 x, {v ∈ V | (v ∩ t).Nonempty}.Countable)
    {S : Set X} (hs : IsLindelof S) : {v ∈ V | (v ∩ S).Nonempty}.Countable := by
  choose t ht hc using h
  obtain ⟨T, hT, hcov⟩ := hs.elim_countable_subcover (fun x ↦ interior (t x))
    (fun _ ↦ isOpen_interior) fun x _ ↦
      mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (ht x)⟩
  refine (hT.biUnion (t := fun x _ ↦ {v ∈ V | (v ∩ t x).Nonempty}) fun x _ ↦ hc x).mono ?_
  rintro v ⟨hv, x, hx, hxS⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hxS)
  exact mem_iUnion₂.mpr ⟨y, hy, hv, x, hx, interior_subset hxy⟩

variable [hl : LocallyLindelofSpace X] [hp : ParaLindelofSpace X]

/-- A star-countable cover each of whose members lies in a Lindelöf set. -/
theorem exists_starCountable :
    ∃ V : Set (Set X), StarCountableCover (fun v : V ↦ v.val) ∧
      ∀ v : V, ∃ S : Set X, v.val ⊆ S ∧ IsLindelof S := by
  choose s hs hc using hl.out
  let W := range (fun x ↦ interior (s x))
  have hw : ⋃₀ W = univ := by
    unfold W
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hs x)⟩
  obtain ⟨V, hv, ht⟩ := hp.refineCover W (forall_mem_range.mpr fun _ ↦ isOpen_interior) hw
  have hb (v : V 0) : ∃ S : Set X, v.val ⊆ S ∧ IsLindelof S := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := (hv 0).refines _ v.property
    exact ⟨s x, hx.trans interior_subset, hc x⟩
  refine ⟨V 0, ⟨fun v ↦ (hv 0).isOpen _ v.property,
    sUnion_eq_iUnion.symm.trans (hv 0).cover, ?_⟩, hb⟩
  intro v
  obtain ⟨S, hS, hL⟩ := hb v
  refine ((countable_meeting ht hL).preimage
    (f := ((↑) : V 0 → Set X)) Subtype.val_injective).mono ?_
  rintro w ⟨x, hx, hvx⟩
  exact ⟨w.property, x, hx, hS hvx⟩

/-- In a connected space there is only one nonempty component of the cover. -/
theorem lindelof_of_connected [PreconnectedSpace X] : LindelofSpace X := by
  obtain ⟨V, hv, hb⟩ := exists_starCountable (X := X)
  obtain ⟨T, ht, he⟩ := hv.countable_subcover
  choose S hs hL using hb
  have hu : ⋃ v ∈ T, S v = univ :=
    univ_subset_iff.mp (he.ge.trans (iUnion₂_mono fun v _ ↦ hs v))
  exact isLindelof_univ_iff.mp (hu ▸ ht.isLindelof_biUnion fun v _ ↦ hL v)

end TopologyByExample.LocallyLindelofSpace
