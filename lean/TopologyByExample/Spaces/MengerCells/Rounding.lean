/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerCells.Nerve

/-!
# Rounding vertices and nesting the dual boxes

Ternary subdivision keeps each old halfway plane a halfway plane. The rounded vertex map
therefore gives exact refinement at contacts as well as off the contacts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MengerCells

open MengerCurve

/-- The parent vertex of a fine vertex rounds each coordinate to the nearest multiple
of three, then divides by three. -/
def coarse (v : Grid) : Grid := fun i ↦ (v i + 1) / 3

variable {n : ℕ} {u v w : Grid}

/-- The parent of an incident fine cube is incident with the rounded vertex. -/
theorem Corner.coarse {d : Digit} (h : Corner (child u d) v) :
    Corner u (coarse v) := by
  intro i
  have hi := h i
  unfold MengerCells.coarse
  unfold child at hi
  omega

/-- The rounded vertex belongs to the coarser grid. -/
def parent (w : Vertex (n + 1)) : Vertex n :=
  ⟨coarse w.val, by
    obtain ⟨z, hz, hw⟩ := w.property
    obtain ⟨u, d, hu, rfl⟩ := hz.split
    exact ⟨u, hu, hw.coarse⟩⟩

/-- Each dual box lies in the box of its parent. -/
theorem cell_parent (w : Vertex (n + 1)) : cell (n + 1) w ⊆ cell n (parent w) := by
  intro x hx i
  change |x.val i * 3 ^ n - ((w.val i + 1) / 3 : ℕ)| ≤ (1 : ℝ) / 2
  have h := abs_le.mp (hx i)
  rw [pow_succ, ← mul_assoc] at h
  let a := (w.val i + 1) / 3
  have h₁ : (w.val i : ℝ) ≤ 3 * a + 1 := by
    exact_mod_cast (show w.val i ≤ 3 * a + 1 by unfold a; omega)
  have h₂ : 3 * (a : ℝ) ≤ w.val i + 1 := by
    exact_mod_cast (show 3 * a ≤ w.val i + 1 by unfold a; omega)
  rw [abs_le]
  change -(1 / 2 : ℝ) ≤ x.val i * 3 ^ n - a ∧ x.val i * 3 ^ n - a ≤ 1 / 2
  constructor <;> linarith

private theorem finer_coord (x : ℝ) (v : ℕ) (hx : 0 ≤ x) (hv : |x - v| ≤ 1 / 2) :
    ∃ w : ℕ, (w + 1) / 3 = v ∧ |x * 3 - w| ≤ 1 / 2 := by
  rw [abs_le] at hv
  by_cases hl : x * 3 - v * 3 < -1 / 2
  · have hv' : 0 < v := by
      exact_mod_cast (show (0 : ℝ) < v by linarith)
    refine ⟨3 * v - 1, by omega, ?_⟩
    rw [Nat.cast_sub (by omega), abs_le]
    push_cast
    constructor <;> linarith
  by_cases hu : 1 / 2 < x * 3 - v * 3
  · refine ⟨3 * v + 1, by omega, ?_⟩
    rw [abs_le]
    push_cast
    constructor <;> linarith
  refine ⟨3 * v, by omega, ?_⟩
  rw [abs_le]
  push_cast
  constructor <;> linarith

/-- A coarse box is the exact union of its children, including its contacts. -/
theorem cell_children (v : Vertex n) (x : MengerCurve) :
    x ∈ cell n v ↔ ∃ w : Vertex (n + 1), parent w = v ∧ x ∈ cell (n + 1) w := by
  constructor
  · intro hx
    have h (i : Fin 3) := finer_coord _ _ (mul_nonneg
      (show 0 ≤ x.val i from (subset_cube x.property).1 i) (by positivity)) (hx i)
    choose w hw he using h
    have hbox : x ∈ box (n + 1) w := by
      intro i
      rw [pow_succ, ← mul_assoc]
      exact he _
    obtain ⟨u, y, hu, hy, hxy⟩ := cover (n + 1) x.property
    exact ⟨⟨w, u, hu, corner_of_mem hy hxy hbox⟩, Subtype.ext (funext hw), hbox⟩
  · rintro ⟨w, rfl, hw⟩
    exact cell_parent w hw

/-- The ternary corner subcube at the incident vertex. -/
def cornerDigit (u v : Grid) : Digit :=
  ⟨fun i ↦ if u i = v i then 0 else 2, 0, fun i _ ↦ by
    by_cases h : u i = v i <;> simp [h]⟩

/-- Coordinates of the corner subcube. -/
theorem corner_value (u v : Grid) (i : Fin 3) :
    child u (cornerDigit u v) i = 3 * u i + if u i = v i then 0 else 2 := by
  by_cases h : u i = v i <;> simp [child, cornerDigit, h]

/-- The old vertex itself, scaled in the new grid, belongs to the corner subcube. -/
theorem triple_corner (h : Corner u v) :
    Corner (child u (cornerDigit u v)) (fun i ↦ 3 * v i) := by
  intro i
  simp only [corner_value]
  have := h i
  split <;> omega

/-- The central child of a dual box, at the same Euclidean point. -/
def central (v : Vertex n) : Vertex (n + 1) :=
  ⟨fun i ↦ 3 * v.val i, by
    obtain ⟨u, hu, hv⟩ := v.property
    exact ⟨_, hu.child (cornerDigit u v.val), triple_corner hv⟩⟩

/-- The central child rounds back to the original vertex. -/
theorem parent_central (v : Vertex n) : parent (central v) = v := by
  ext i
  change (3 * v.val i + 1) / 3 = v.val i
  omega

/-- Every child and the central child are corners of a single retained fine cube. -/
theorem shared_corner (w : Vertex (n + 1)) :
    ∃ z : Grid, Valid (n + 1) z ∧ Corner z w.val ∧ Corner z (central (parent w)).val := by
  obtain ⟨a, ha, hw⟩ := w.property
  obtain ⟨u, d, hu, rfl⟩ := ha.split
  refine ⟨_, hu.child (cornerDigit u (coarse w.val)), ?_, triple_corner hw.coarse⟩
  intro i
  rw [corner_value]
  have := hw i
  unfold child at this
  unfold coarse
  split <;> omega

end TopologyByExample.MengerCells
