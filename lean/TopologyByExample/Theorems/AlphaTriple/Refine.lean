/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Orthogonal
public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.AlphaTriple.Display
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Refining a tall matrix to realize a prescribed hit ideal

In the matrix constructed for the enlarged bound, testing against
row-finite sets supported on orthogonal sets cuts the possible
projections down to T. On the standard array this intersects all
three ideals with T.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix Timing PowerMatrices

variable {B H T : Set (Set ℕ)} {m : Data} {p : Ultrafilter ℕ}

/-- The extra tests preserve convergence of the standard fibres. -/
theorem refined_rows (m : Data) (T : Set (Set ℕ)) (i : ℕ) :
    Avoids (m.tests ∪ extra T) (row i) := by
  rintro C (hc | hc)
  · exact (converges_iff _ _).mp ((rows m i).2.2) C hc
  exact hc.1 i

/-- The refined topology keeps exactly the converging sets with projection in T. -/
theorem refined_converges (h : Built m p B H (enlarged T)) (ht : WeakLaw T) (A : Set D) :
    Converges (Raw.origin (m.tests ∪ extra T)) A ↔ Converges (corner m) A ∧ used A ∈ T := by
  rw [Raw.converges]
  constructor
  · intro ha
    have ho : Converges (corner m) A :=
      (converges_iff _ _).mpr fun C hc ↦ ha C (.inl hc)
    exact ⟨ho, used_of_extra ht (h.allowed ho).hit fun C hc ↦ ha C (.inr hc)⟩
  rintro ⟨ho, hu⟩ C (hc | hc)
  · exact (converges_iff _ _).mp ho C hc
  exact avoids_extra hu C hc

/-- Since a witness can be restricted to the requested fibres, refinement intersects
each requirement ideal with the new projection bound. -/
theorem refined_ideal (h : Built m p B H (enlarged T)) (ht : WeakLaw T) (q : Portion) :
    rowIdeal q (Raw.origin (m.tests ∪ extra T)) row =
      rowIdeal q (corner m) row ∩ T := by
  have hs := Raw.rows _ (refined_rows m T)
  refine Subset.antisymm ?_ ?_
  · intro L hl
    constructor
    · obtain ⟨A, ha, hw⟩ := hl
      exact ⟨A, ((refined_converges h ht _).mp ha).1, hw⟩
    have hh : L ∈ rowIdeal .hit (Raw.origin (m.tests ∪ extra T)) row := by
      cases q
      · exact rowIdeal.infinite_subset (rowIdeal.cofinite_subset hs hl)
      · exact rowIdeal.infinite_subset hl
      exact hl
    obtain ⟨A, ha, hw⟩ := hh
    apply ht.lower _ ((refined_converges h ht _).mp ha).2
    intro i hi
    obtain ⟨z, hz, hm⟩ := hw i hi
    exact ⟨z, hm, hz⟩
  rintro L ⟨⟨A, ha, hw⟩, hl⟩
  let C := A ∩ Prod.fst ⁻¹' L
  have hu : used C ⊆ L := by
    rintro _ ⟨z, hz, rfl⟩
    exact hz.2
  refine ⟨C, (refined_converges h ht _).mpr
    ⟨ha.subset inter_subset_left, ht.lower hu hl⟩, fun i hi ↦ ?_⟩
  have he : row i ∩ A ⊆ row i ∩ C :=
    fun z hz ↦ ⟨hz.1, hz.2, show z.1 ∈ L from (show z.1 = i from hz.1).symm ▸ hi⟩
  have ht := hw i hi
  cases q <;> simp only [Portion.Takes] at ht ⊢
  · exact ht.subset fun z hz ↦ ⟨hz.1, fun h ↦ hz.2 (he ⟨hz.1, h⟩).2⟩
  · exact ht.mono he
  exact ht.mono he

/-- Refinement leaves the other two prescribed ideals unchanged. -/
theorem refined_displays (hc : Nested B H T) (h : Built m p B H (enlarged T)) :
    Displays (Raw.origin (m.tests ∪ extra T)) B H T := by
  refine ⟨row, Raw.rows _ (refined_rows m T), disjoint_rows, ?_, ?_, ?_⟩
  · rw [refined_ideal h hc.hit, h.cofinite, inter_eq_left.mpr (hc.first.trans hc.second)]
  · rw [refined_ideal h hc.hit, h.infinite, inter_eq_left.mpr hc.second]
  rw [refined_ideal h hc.hit, h.hit, inter_eq_right.mpr (subset_enlarged T)]

end TopologyByExample.Alpha.Triple
