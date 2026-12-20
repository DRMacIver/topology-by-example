/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurfaceBase
public import TopologyByExample.Spaces.CWSurfaceChartsBase
import Mathlib.Data.Fin.VecNotation

/-!
# The cyclic links of two square complexes

The four corners, twelve edge centres and six square centres have links
of lengths twelve, four and eight respectively. At a corner, incidence
between the three horizontal and three vertical edges gives a complete
bipartite graph minus a matching. A square centre subdivides each of its
six edges. Along a twisted seam the two right endpoints are exchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.CWSurface

open CWSurfaceCharts FinitePoset

private def corner (t b : Bool) (i : Fin 2) : Model t :=
  let x : Θ := ⟨i.val, by change i.val < 5; omega⟩
  if b then .right x else .left x

private def rail (t b : Bool) (j : Fin 3) : Model t :=
  let x : Θ := ⟨2 + j.val, by change 2 + j.val < 5; omega⟩
  if b then .right x else .left x

private def vertical (t : Bool) (j : Fin 3) (i : Fin 2) : Model t :=
  .mid (copy j ⟨i.val, by change i.val < 4; omega⟩)

private def square (t : Bool) (j : Fin 3) (k : Fin 2) : Model t :=
  .mid (copy j ⟨2 + k.val, by change 2 + k.val < 4; omega⟩)

private def endpoint (t b : Bool) (j : Fin 3) (i : Fin 2) : Fin 2 :=
  if t && b && j == 0 then 1 - i else i

private def aroundCorner (t b : Bool) (i : Fin 2) : Fin 12 → Model t :=
  ![rail t b 0, square t 1 1, vertical t 1 i, square t 1 0,
    rail t b 2, square t 0 1, vertical t 0 (endpoint t b 0 i), square t 0 0,
    rail t b 1, square t 2 1, vertical t 2 i, square t 2 0]

private def aroundRail (t b : Bool) (j : Fin 3) : Fin 4 → Model t :=
  ![corner t b 0, square t (j + 1) 1, corner t b 1, square t (j + 2) 0]

private def aroundVertical (t : Bool) (j : Fin 3) (i : Fin 2) : Fin 4 → Model t :=
  ![corner t false i, square t j 0, corner t true (endpoint t true j i), square t j 1]

private def aroundSquare (t : Bool) (j : Fin 3) (k : Fin 2) : Fin 8 → Model t :=
  let m := j + (if k = 0 then 1 else 2)
  ![corner t false 0, rail t false m, corner t false 1, vertical t j 1,
    corner t true (endpoint t true j 1), rail t true m,
    corner t true (endpoint t true j 0), vertical t j 0]

private def check {t : Bool} (v : Model t) {n : ℕ} (p : Fin n → Model t) : Bool :=
  decide (4 ≤ n ∧ (∀ i j, p i = p j → i = j) ∧
    (∀ k, (∃ i, p i = number t k) ↔
      number t k ≠ v ∧ (number t k ≤ v ∨ v ≤ number t k)) ∧
    (∀ i j, (p i ≤ p j ∨ p j ≤ p i) ↔ i = j ∨ nextVertex i = j ∨ nextVertex j = i))

private theorem of_check {t : Bool} {v : Model t} {n : ℕ} {p : Fin n → Model t}
    (h : check v p = true) : Cycle v p := by
  unfold check at h
  obtain ⟨hn, hi, hl, he⟩ := of_decide_eq_true h
  refine ⟨hn, fun i j ↦ hi i j, ?_, he⟩
  intro x
  obtain ⟨k, rfl⟩ := (number t).surjective x
  exact hl k

private theorem corner_cycle : ∀ t b i, check (corner t b i) (aroundCorner t b i) = true := by
  decide +kernel

private theorem rail_cycle : ∀ t b j, check (rail t b j) (aroundRail t b j) = true := by
  decide +kernel

private theorem vertical_cycle :
    ∀ t j i, check (vertical t j i) (aroundVertical t j i) = true := by
  decide +kernel

private theorem square_cycle : ∀ t j k, check (square t j k) (aroundSquare t j k) = true := by
  decide +kernel

private theorem classes : ∀ t k,
    (∃ b i, number t k = corner t b i) ∨ (∃ b j, number t k = rail t b j) ∨
    (∃ j i, number t k = vertical t j i) ∨ (∃ j i, number t k = square t j i) := by
  decide +kernel

/-- Every vertex of the order complex has a cyclic link. -/
public theorem links (t : Bool) (v : Model t) :
    ∃ (n : ℕ) (p : Fin n → Model t), Cycle v p := by
  obtain ⟨k, rfl⟩ := (number t).surjective v
  rcases classes t k with ⟨b, i, he⟩ | ⟨b, j, he⟩ | ⟨j, i, he⟩ | ⟨j, i, he⟩ <;> rw [he]
  · exact ⟨12, _, of_check (corner_cycle t b i)⟩
  · exact ⟨4, _, of_check (rail_cycle t b j)⟩
  · exact ⟨4, _, of_check (vertical_cycle t j i)⟩
  · exact ⟨8, _, of_check (square_cycle t j i)⟩

end TopologyByExample.CWSurface
