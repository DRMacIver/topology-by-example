/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin006

/-!
# Returning inside a prescribed parameter interval in a crooked walk

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open PseudoArcChains

variable {n : ℕ}

/-- A continuous map of the unit interval with a near reversal on each subinterval. -/
def Crooked (ε : ℝ) (f : I → I) : Prop :=
  ∀ a b, a ≤ b → ∃ x y, a ≤ x ∧ x ≤ y ∧ y ≤ b ∧ dist (f x) (f b) < ε ∧ dist (f y) (f a) < ε

/-- Parameter rounded down to a vertex of the walk. -/
def index (w : CrookedWalk n) (s : I) := ⌊(w.length : ℝ) * s.val⌋₊

theorem vertex_bounds (w : CrookedWalk n) (s : I) :
    (index w s : ℝ) ≤ w.length * s.val ∧ w.length * s.val < (index w s : ℝ) + 1 ∧
      index w s ≤ w.length := by
  have h := Nat.floor_le (show 0 ≤ (w.length : ℝ) * s.val from
    mul_nonneg (by positivity) s.property.1)
  refine ⟨h, Nat.lt_floor_add_one _, ?_⟩
  have he : (index w s : ℝ) ≤ w.length :=
    h.trans (mul_le_of_le_one_right (by positivity) s.property.2)
  exact_mod_cast he

/-- Realise a vertex between the rounded endpoints inside the actual interval, at
cost at most one unit in the unnormalised height. -/
theorem return_point (w : CrookedWalk n) (hn : 0 < n) (a b : I) (hab : a ≤ b)
    (i : ℕ) (hi : index w a ≤ i) (hj : i ≤ index w b) :
    ∃ x : I, x.val = max a.val (i / (w.length : ℝ)) ∧ a ≤ x ∧ x ≤ b ∧
      |w.normalized x.val - (w.value i : ℝ) / n| ≤ 1 / (n : ℝ) := by
  have hw : 0 < (w.length : ℝ) := by exact_mod_cast w.length_pos hn
  have hl := vertex_bounds w a
  have hr := vertex_bounds w b
  let z := max a.val (i / (w.length : ℝ))
  have ha : a.val ≤ z := le_max_left _ _
  have hb : z ≤ b.val := by
    refine max_le (show a.val ≤ b.val from hab) ((div_le_iff₀ hw).mpr ?_)
    rw [mul_comm]
    exact (Nat.cast_le.mpr hj).trans hr.1
  let x : I := ⟨z, a.property.1.trans ha, hb.trans b.property.2⟩
  refine ⟨x, rfl, ha, hb, (w.normalized_vertex_bound hn i (hj.trans hr.2.2) z).trans ?_⟩
  refine div_le_div_of_nonneg_right (abs_le.mpr ⟨?_, ?_⟩) (by positivity)
  · have he := (div_le_iff₀ hw).mp (show (i : ℝ) / w.length ≤ z from le_max_right _ _)
    rw [mul_comm z] at he
    linarith
  · have hle : (index w a : ℝ) ≤ i := by exact_mod_cast hi
    unfold z
    rw [mul_max_of_nonneg _ _ hw.le, mul_div_cancel₀ _ hw.ne']
    exact sub_le_iff_le_add.mpr (max_le (by linarith [hl.2.1]) (by linarith))

theorem start_bound (w : CrookedWalk n) (hn : 0 < n) (s : I) :
    |w.normalized s.val - (w.value (index w s) : ℝ) / n| ≤ 1 / (n : ℝ) := by
  obtain ⟨ha, hb, hc⟩ := vertex_bounds w s
  apply (w.normalized_vertex_bound hn _ hc s.val).trans
  exact div_le_div_of_nonneg_right (abs_le.mpr ⟨by linarith, by linarith⟩) (by positivity)

end TopologyByExample.ArcFibres
