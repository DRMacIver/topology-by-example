/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeoSimplex

/-!
# Recovering a face from a zero coordinate

A simplex coordinate with zero mass can be erased. This
gives the converse to the vanishing formula for the
geometric face maps.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord McCord.Realization

namespace Geo

variable {n : ℕ} {x : Geo (n + 1)} {i : Fin (n + 1)}

/-- Delete a coordinate with zero mass. -/
def erase (x : Geo (n + 1)) (i : Fin (n + 1)) (hi : x.weight i = 0) : Geo n :=
  ofArray (fun j ↦ x.weight (i.succAbove j)) (fun _ ↦ x.weight_nonneg _) (by
    have he := x.sum_weight
    rwa [Fin.sum_univ_succAbove _ i, hi, zero_add] at he)

theorem face_erase (hi : x.weight i = 0) : face i (erase x i hi) = x := by
  apply ext
  intro j
  cases j using Fin.succAboveCases i
  · rw [face_zero, hi]
  · exact face_old _ _ _

theorem Boundary.face (h : Boundary x) : ∃ i y, Geo.face i y = x := by
  obtain ⟨i, hi⟩ := h
  exact ⟨i, _, face_erase hi⟩

theorem face_injective (i : Fin (n + 1)) : Injective (face i) := by
  intro a b e
  apply ext
  intro j
  rw [← face_old i a j, ← face_old i b j, e]

end Geo

end TopologyByExample.CellLike
