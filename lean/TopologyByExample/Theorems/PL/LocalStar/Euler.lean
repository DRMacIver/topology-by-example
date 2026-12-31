/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocalStar.Cofaces
public import TopologyByExample.Theorems.PL.Euler.Faces
public import TopologyByExample.Theorems.PL.Euler.OrderComplex
public import TopologyByExample.Theorems.PL.Manifold.Sphere
public import TopologyByExample.Theorems.PL.Matching.Link

/-!
# Euler counts on a single open star

Only the cofaces of a given face enter the rank bound for its link.
In particular the Euler calculations at vertices and triangles of a
three-dimensional open star apply regardless of the dimensions of
simplices elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open FiniteT0 LocalModels Matching

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V}

/-- Signed face count in a link from charts at the barycentres of the
common face and its cofaces. -/
theorem link_euler_sum_of_barycentre_charts [DecidableEq V] {n : ℕ} (p : K.faces)
    (h : ∀ q : K.faces, p ≤ q → At (barycentre q) (Fin (n + 1) → ℝ)) :
    -(-1 : ℤ) ^ p.val.card * (1 + ∑ k ∈ range (n + 2 - p.val.card + 1),
      (-1 : ℤ) ^ k * #(cells (link K p.val) k)) = -((-1 : ℤ) ^ n) := by
  classical
  let := Fintype.ofFinite ↥(Set.Iio p ∪ Set.Ioi p)
  let := Fintype.ofFinite (link K p.val).faces
  have hr : ∀ s ∈ link K p.val, s.card ≤ n + 2 - p.val.card := by
    intro s hs
    obtain ⟨t, _, ht, hst⟩ := pure_link_of_barycentre_charts
      (p := p.val) (fun q hq _ ↦ h q hq) s hs
    exact (card_le_card hst).trans_eq ht
  obtain ⟨e⟩ := directions_of_at_barycentre p (h p le_rfl)
  have hχ := chainSum_eq_of_hasEuler (hasEuler_of_sphere e)
  rw [chainSum_comparables, chainSum_faces_eq_sum_cells hr] at hχ
  exact hχ.trans (by omega)

/-- Charts at barycentres of cofaces of a vertex give Euler characteristic
two for its link. -/
theorem vertex_link_euler_of_barycentre_charts [DecidableEq V] {v : V} (hv : {v} ∈ K)
    (h : ∀ p : K.faces, v ∈ p.val → At (barycentre p) (Fin 3 → ℝ)) :
    #(cells (link K {v}) 1) + #(cells (link K {v}) 3) = #(cells (link K {v}) 2) + 2 := by
  have hχ := link_euler_sum_of_barycentre_charts (n := 2) (⟨{v}, hv⟩ : K.faces)
    (fun p hp ↦ h p (singleton_subset_iff.mp hp))
  simp [sum_range_succ] at hχ
  omega

/-- A triangle belongs to exactly two tetrahedra if its barycentre and
the barycentres of its cofaces have three-dimensional charts. -/
theorem triangle_paired_of_barycentre_charts {t : Finset V} (ht : t ∈ cells K 3)
    (h : ∀ p : K.faces, t ⊆ p.val → At (barycentre p) (Fin 3 → ℝ)) :
    #(above (cells K 4) t) = 2 := by
  classical
  obtain ⟨hK, hc⟩ := mem_cells.mp ht
  have hχ := link_euler_sum_of_barycentre_charts (n := 2) (⟨t, hK⟩ : K.faces) h
  have he : 1 + -((#(above (cells K 4) t) : ℕ) : ℤ) = -1 := by
    simpa [hc, sum_range_succ, card_cells_link K t (k := 1) (by decide)] using hχ
  omega

end TopologyByExample.PL
