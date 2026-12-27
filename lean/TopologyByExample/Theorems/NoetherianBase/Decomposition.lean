/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.DisjointRefinement
public import TopologyByExample.Theorems.NoetherianBase.Homogeneous

/-!
# Dense families of disjoint homogeneous regions

The trace of an open set lists all cells that it meets. The intersections with
the cells on the trace suffice to recover any regular open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

/-- A maximal family of disjoint regions, each a singleton or homogeneous. -/
structure Decomposition (X : Type) [TopologicalSpace X] where
  /-- The disjoint pieces. -/
  cells : Set (Set X)
  /-- Each piece is a singleton or a homogeneous region. -/
  cell : ∀ V ∈ cells, Cell V
  /-- No two different pieces overlap. -/
  disjoint : cells.PairwiseDisjoint id
  /-- Every region meets a piece. -/
  dense : MeetsRegions univ cells

variable {X : Type} [TopologicalSpace X] {U V W : Set X}

theorem exists_decomposition (X : Type) [TopologicalSpace X] [T1Space X] :
    Nonempty (Decomposition X) := by
  have hd : HasPiBase univ {V : Set X | Cell V} :=
    ⟨fun _ hv ↦ ⟨hv.1, subset_univ _⟩, fun W hw _ ↦ exists_cell hw⟩
  obtain ⟨M, hm, hp, ht⟩ := hd.disjoint
  exact ⟨M, fun _ hv ↦ hm hv, hp, ht⟩

namespace Decomposition

variable (G : Decomposition X)

/-- The cells meeting a given set. -/
def trace (G : Decomposition X) (U : Set X) : Set G.cells :=
  {A | (U ∩ A.val).Nonempty}

theorem trace_mono (h : U ⊆ V) : G.trace U ⊆ G.trace V :=
  fun _ hm ↦ hm.mono (inter_subset_inter_left _ h)

/-- Intersection with a cell on the trace. -/
def part (U : Set X) (i : G.trace U) : Set X := U ∩ i.val.val

theorem part_region (hu : IsRegularOpen U) (i : G.trace U) : Region (G.part U i) :=
  ⟨hu.inter (G.cell _ i.val.property).1.1, i.property⟩

theorem part_disjoint (U : Set X) :
    Pairwise (fun i j ↦ Disjoint (G.part U i) (G.part U j)) :=
  fun i j h ↦ (G.disjoint i.val.property j.val.property
    (Subtype.val_injective.ne (Subtype.val_injective.ne h))).mono inter_subset_right
      inter_subset_right

theorem trace_le (U : Set X) : #(G.trace U) ≤ #U := by
  choose x hx using fun i : G.trace U ↦ i.property
  apply mk_le_of_injective (f := fun i ↦ (⟨x i, (hx i).1⟩ : U))
  exact fun i j he ↦ by_contra fun h ↦
    (G.part_disjoint U h).ne_of_mem (hx i) (hx j) (congrArg Subtype.val he)

theorem trace_ext [RegularSpace X] {A B : Set X}
    (ha : IsRegularOpen A) (hb : IsRegularOpen B)
    (has : G.trace A ⊆ G.trace U) (hbs : G.trace B ⊆ G.trace U)
    (he : ∀ i : G.trace U, A ∩ i.val.val = B ∩ i.val.val) : A = B := by
  refine G.dense.eq_of_trace ⟨ha, subset_univ _⟩ ⟨hb, subset_univ _⟩ fun W hw ↦ ?_
  by_cases h : (U ∩ W).Nonempty
  · exact he ⟨⟨W, hw⟩, h⟩
  · have hn : ¬(A ∩ W).Nonempty := fun hm ↦ h (has (show (⟨W, hw⟩ : G.cells) ∈
        G.trace A from hm))
    have hm : ¬(B ∩ W).Nonempty := fun h' ↦ h (hbs (show (⟨W, hw⟩ : G.cells) ∈
        G.trace B from h'))
    rw [not_nonempty_iff_eq_empty.mp hn, not_nonempty_iff_eq_empty.mp hm]

theorem power_trace_le (hu : IsRegularOpen U) : 2 ^ #(G.trace U) ≤ rho U := by
  classical
  let P (s : Set (G.trace U)) (i : G.trace U) := if i ∈ s then G.part U i else ∅
  have hp (s i) : P s i ∈ RO (G.part U i) := by
    by_cases h : i ∈ s
    · simpa only [P, h, ite_true] using
        (show G.part U i ∈ RO (G.part U i) from ⟨(G.part_region hu i).1, subset_rfl⟩)
    · simpa only [P, h, ite_false] using
        (show ∅ ∈ RO (G.part U i) from ⟨isRegularOpen_empty, empty_subset _⟩)
  let f (s : Set (G.trace U)) : RO U :=
    ⟨assemble (P s), assemble_mem hu (fun i ↦ (hp s i).2.trans inter_subset_left)⟩
  have he (s i) : i ∈ s ↔ ((f s).val ∩ G.part U i).Nonempty := by
    change _ ↔ (assemble (P s) ∩ G.part U i).Nonempty
    rw [assemble_trace (fun j ↦ (G.part_region hu j).1.isOpen)
      (G.part_disjoint U) (hp s)]
    by_cases h : i ∈ s
    · simp [P, h, (G.part_region hu i).2]
    · simp [P, h]
  rw [← mk_set]
  apply mk_le_of_injective (f := f)
  exact fun s t h ↦ Set.ext fun i ↦ by rw [he, he, h]

end Decomposition

end TopologyByExample.NoetherianBase
