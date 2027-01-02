/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Construct
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Identifying the three ideals on the standard array

An allowed union of entire fibres witnesses cofinite capture. For
infinite intersection use one infinite ultrafilter-small set in each
requested fibre. The third ideal was handled by the transversal clause.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Alpha.Triple

open TopologyByExample.Alpha.Matrix Timing PowerMatrices

variable {m : Data} {p : Ultrafilter ℕ} {B H T : Set (Set ℕ)}

/-- An H-small projection suffices when no section is large. -/
theorem of_no_large (hc : Nested B H T) {A : Set D}
    (hu : used A ∈ H) (hl : ∀ i, fibre A i ∉ p) : Allowed p B H T A :=
  ⟨hc.cofinite.finite (finite_empty.subset fun i h ↦ hl i h),
    hc.infinite.lower (many_subset _) hu, hc.second hu⟩

/-- Every converging set obeys the three bounds. -/
theorem Built.allowed (h : Built m p B H T) {A} (ha : Converges (corner m) A) :
    Allowed p B H T A :=
  (h.bound _).mp (m.bound _ ((converges_iff _ _).mp ha))

/-- The ultrafilter test gives precisely the cofinite ideal. -/
theorem Built.cofinite (h : Built m p B H T) : rowIdeal .cofinite (corner m) row = B := by
  have hc := h.nested
  apply Subset.antisymm
  · rintro L ⟨A, ha, ht⟩
    exact hc.cofinite.lower (fun i hi ↦ forced_large h.point (ht i hi)) (h.allowed ha).cofinite
  intro L hl
  apply h.merge.fibres
  apply (h.bound _).mpr
  have hu := hc.cofinite.lower (image_preimage_subset (Prod.fst : D → ℕ) L) hl
  have he := hc.cofinite.lower (many_subset _) hu
  exact ⟨hc.cofinite.lower (large_subset h.point _) he, hc.first he, hc.second (hc.first hu)⟩

/-- The infinite-section test gives precisely the infinite-hit ideal. -/
theorem Built.infinite (h : Built m p B H T) : rowIdeal .infinite (corner m) row = H := by
  have hc := h.nested
  apply Subset.antisymm
  · rintro L ⟨A, ha, ht⟩
    exact hc.infinite.lower (fun i hi ↦ mem_many.mpr (ht i hi)) (h.allowed ha).infinite
  intro L hl
  obtain ⟨W, -, hw, hp⟩ := exists_infinite_subset_notMem infinite_univ p
  let A := {z : D | z.1 ∈ L ∧ z.2 ∈ W}
  apply (h.merge.row_iff (rows m) (by simp)).mpr
  refine ⟨A, (h.bound _).mpr (of_no_large hc (hc.infinite.lower ?_ hl) ?_), fun i hi ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact hz.1
  · exact fun i e ↦ hp (mem_of_superset e fun _ h ↦ h.2)
  apply mem_many.mp
  apply hw.mono
  exact fun _ ht ↦ ⟨hi, ht⟩

/-- The transversal clause makes the hit ideal exactly T. -/
theorem Built.hit (h : Built m p B H T) : rowIdeal .hit (corner m) row = T := by
  refine Subset.antisymm ?_ h.hits
  rintro L ⟨A, ha, ht⟩
  apply h.nested.hit.lower _ (h.allowed ha).hit
  intro i hi
  obtain ⟨z, hz, hm⟩ := ht i hi
  exact ⟨z, hm, hz⟩

/-- One disjoint array realizes all three prescribed ideals. -/
theorem Built.displays (h : Built m p B H T) : Displays (corner m) B H T :=
  ⟨row, rows m, disjoint_rows, h.cofinite, h.infinite, h.hit⟩

end TopologyByExample.Alpha.Triple
