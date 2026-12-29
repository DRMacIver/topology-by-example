/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Euler.Faces
import TopologyByExample.Theorems.PL.Links.Local

/-!
# Local Euler conditions in dimension three

In a complex of dimension at most three, the strict comparability sets
at vertices and triangles determine the Euler numbers of the vertex
links and the numbers of tetrahedra through the triangles. When the
comparability sets have Euler number two, the vertex links also have
Euler number two and every edge of each vertex link lies in two triangles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open FiniteT0 Matching

variable {V : Type*} [Finite V] [DecidableEq V] {K : PreAbstractSimplicialComplex V}
  {v : V} {t : Finset V}

/-- Euler number two at the singleton gives the vertex link formula. -/
theorem vertex_link_euler_of_chainSum (hr : ∀ s ∈ K, s.card ≤ 4) (hv : {v} ∈ K)
    [Fintype ↥(Set.Iio (⟨{v}, hv⟩ : K.faces) ∪ Set.Ioi ⟨{v}, hv⟩ : Set K.faces)]
    (hχ : chainSum (· ≤ ·)
      (univ : Finset ↥(Set.Iio (⟨{v}, hv⟩ : K.faces) ∪ Set.Ioi ⟨{v}, hv⟩ : Set K.faces)) =
        -1) :
    #(cells (link K {v}) 1) + #(cells (link K {v}) 3) = #(cells (link K {v}) 2) + 2 := by
  rw [chainSum_comparables_eq_sum_cells hr] at hχ
  simp [sum_range_succ] at hχ
  omega

omit [DecidableEq V] in
/-- Euler number two at a triangle counts the two tetrahedra that contain it. -/
theorem triangle_paired_of_chainSum (hr : ∀ s ∈ K, s.card ≤ 4) (ht : t ∈ cells K 3)
    [Fintype ↥(Set.Iio (⟨t, (mem_cells.mp ht).1⟩ : K.faces) ∪
      Set.Ioi ⟨t, (mem_cells.mp ht).1⟩ : Set K.faces)]
    (hχ : chainSum (· ≤ ·)
      (univ : Finset ↥(Set.Iio (⟨t, (mem_cells.mp ht).1⟩ : K.faces) ∪
        Set.Ioi ⟨t, (mem_cells.mp ht).1⟩ : Set K.faces)) = -1) :
    #(above (cells K 4) t) = 2 := by
  classical
  rw [chainSum_comparables_eq_sum_cells hr] at hχ
  have hc := (mem_cells.mp ht).2
  have he : 1 + -((#(above (cells K 4) t) : ℕ) : ℤ) = -1 := by
    simpa [hc, sum_range_succ, card_cells_link K t (k := 1) (by decide)] using hχ
  omega

/-- Euler number two on all strict comparability sets forces every edge of
every vertex link to be paired. -/
theorem vertex_link_paired_of_chainSum (hr : ∀ s ∈ K, s.card ≤ 4)
    (hχ : ∀ p : K.faces, ∀ [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)],
      chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)) = -1)
    (e : Finset V) (he : e ∈ cells (link K {v}) 2) :
    #(above (cells (link K {v}) 3) e) = 2 := by
  classical
  let := Fintype.ofFinite K.faces
  exact Surface.paired_link K (fun _ ht ↦ triangle_paired_of_chainSum hr ht (hχ _)) v e he

end TopologyByExample.PL
