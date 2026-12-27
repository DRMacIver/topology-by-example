/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.LindelofDeleted
public import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Tactic.TypeStar

/-!
# Regular diagonals from normality and deleted squares

In a normal square shrink a Gδ representation of the diagonal.
Urysohn separation and a Lindelöf deleted square give a second test
without a normality assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [τ : TopologicalSpace X]

/-- Shrinking a Gδ representation of a closed set gives a regular Gδ representation. -/
theorem IsRegularGDelta.of_normal [NormalSpace X] {s : Set X} (hs : IsClosed s) (h : IsGδ s) :
    IsRegularGDelta s := by
  obtain ⟨U, ho, hc, he⟩ := h
  choose V hv ha hb using fun u : U ↦ normal_exists_closure_subset hs (ho _ u.property)
    (he.subset.trans (sInter_subset_of_mem u.property))
  have := hc.to_subtype
  refine ⟨range V, countable_range _, forall_mem_range.mpr (fun i ↦ ⟨hv i, ha i⟩),
    Subset.antisymm ?_ ?_⟩
  · exact fun x hx ↦ he.symm.subset (mem_sInter.mpr fun u hu ↦
      hb ⟨u, hu⟩ (mem_iInter₂.mp hx _ (mem_range_self _)))
  intro x hx
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨i, rfl⟩
  exact subset_closure (ha i hx)

namespace RegularGDeltaDiagonal

/-- A Gδ diagonal is regular if the space is Hausdorff and its square normal. -/
theorem of_normal_square [T2Space X] [NormalSpace (X × X)] (h : IsGδ (diagonal X)) :
    RegularGDeltaDiagonal X :=
  IsRegularGDelta.of_normal isClosed_diagonal h

/-- A coarser metrizable topology supplies a regular Gδ representation. -/
theorem of_submetrizable [h : SubmetrizableSpace X] : RegularGDeltaDiagonal X := by
  obtain ⟨t, hle, hm⟩ := h.exists_metrizable_le
  refine @of_injective X X τ t ?_ id (@continuous_id_of_le X τ t hle) Function.injective_id
  let _ := t
  exact of_normal_square isClosed_diagonal.isGδ

/-- Each off-diagonal pair has a neighbourhood disjoint from a neighbourhood of
the diagonal. Take a countable selection covering the deleted square. -/
theorem of_deleted [T25Space X] (h : LindelofDeletedSquare X) : RegularGDeltaDiagonal X := by
  let S := {s : Set (X × X) | IsOpen s ∧ diagonal X ⊆ s}
  let V (s : S) := (closure s.val)ᶜ
  have ho (s : S) : IsOpen (V s) := isClosed_closure.isOpen_compl
  have hc : (diagonal X)ᶜ ⊆ ⋃ s, V s := by
    rintro ⟨x, y⟩ hn
    obtain ⟨u, hx, hu, v, hy, hv, hd⟩ :=
      exists_open_nhds_disjoint_closure (show x ≠ y from hn)
    let t := closure u ×ˢ closure v
    have ht : IsClosed t := isClosed_closure.prod isClosed_closure
    have hs : diagonal X ⊆ tᶜ := by
      rintro ⟨a, b⟩ (he : a = b) ⟨ha, hb⟩
      exact disjoint_left.mp hd (he ▸ ha) hb
    refine mem_iUnion.mpr ⟨⟨tᶜ, ht.isOpen_compl, hs⟩, ?_⟩
    have hsub : u ×ˢ v ⊆ t := Set.prod_mono subset_closure subset_closure
    exact fun h ↦ closure_minimal (compl_subset_compl.mpr hsub)
      (hu.prod hv).isClosed_compl h ⟨hx, hy⟩
  obtain ⟨A, ha, hcov⟩ := IsLindelof.elim_countable_subcover h V ho hc
  refine ⟨Subtype.val '' A, ha.image _, forall_mem_image.mpr (fun i _ ↦ i.property),
    Subset.antisymm ?_ ?_⟩
  · intro p hp
    by_contra hn
    obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp (hcov hn)
    exact hv (mem_iInter₂.mp hp _ (mem_image_of_mem _ hi))
  intro p hp
  refine mem_iInter₂.mpr ?_
  rintro _ ⟨i, _, rfl⟩
  exact subset_closure (i.property.2 hp)

end RegularGDeltaDiagonal

end TopologyByExample
