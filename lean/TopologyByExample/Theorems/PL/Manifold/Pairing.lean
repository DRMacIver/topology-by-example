/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Manifold.Directions
public import TopologyByExample.Theorems.PL.Manifold.Purity
public import TopologyByExample.Theorems.PL.Euler.Faces
public import TopologyByExample.Theorems.PL.Matching.Link

/-!
# Two top-dimensional simplices at each facet

The link of a face of codimension one has only vertices. The
Euler count of the space of directions then gives the number of
top-dimensional cofaces directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset Topology

namespace TopologyByExample.PL

open Matching

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {n : ℕ}

/-- The local dimension bounds the size of every face. -/
theorem card_le_of_manifold (h : ∀ x : Realization K, LocalModels.At x (Fin n → ℝ)) :
    ∀ s ∈ K, s.card ≤ n + 1 := by
  intro s hs
  obtain ⟨t, _, ht, hst⟩ := pure_of_manifold h s hs
  exact (card_le_card hst).trans_eq ht

/-- Every codimension-one simplex belongs to exactly two top-dimensional
simplices in a triangulated manifold without boundary. -/
theorem paired_of_manifold (h : ∀ x : Realization K, LocalModels.At x (Fin (n + 1) → ℝ))
    {t : Finset V} (ht : t ∈ cells K (n + 1)) :
    #(above (cells K (n + 2)) t) = 2 := by
  classical
  let := Fintype.ofFinite K.faces
  have hc := chainSum_directions h ⟨t, (mem_cells.mp ht).1⟩
  rw [chainSum_comparables_eq_sum_cells (card_le_of_manifold h)] at hc
  have he : (-1 : ℤ) ^ n * (1 - (#(above (cells K (n + 2)) t) : ℤ)) = (-1) ^ n * -1 := by
    simp only [(mem_cells.mp ht).2, Nat.add_sub_cancel_left,
      card_cells_link K t (k := 1) (by decide), sum_range_succ] at hc
    simpa [pow_succ, sub_eq_add_neg] using hc
  have := mul_left_cancel₀ (show (-1 : ℤ) ^ n ≠ 0 by simp) he
  omega

end TopologyByExample.PL
