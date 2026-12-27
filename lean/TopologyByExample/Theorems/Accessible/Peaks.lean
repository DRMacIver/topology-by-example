/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Shape
public import Mathlib.Order.Int.ConditionallyCompleteOrder
import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-!
# Running maxima and available depths

The depth at level `j` is the farthest descent below zero before the
running maximum first exceeds `j`. This includes late excursions in
the case where the running maximum never exceeds `j`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {p q : ℕ → ℤ} {l r i j : ℕ} {x y : ℤ}

/-- A leg confined to the two genuine contours. -/
structure Band (p : ℕ → ℤ) (l r : ℕ) : Prop extends Leg p where
  /-- Every value is on an unpadded contour. -/
  stay : ∀ i, p i ∈ inside l r

/-- The running maximum. -/
def peak (p : ℕ → ℤ) (i : ℕ) := sSup (seen p i)

/-- The greatest depth attained before passing `x`. -/
def depth (p : ℕ → ℤ) (x : ℤ) := sSup {d | ∃ i, peak p i ≤ x ∧ -p i = d}

theorem Leg.seen_bdd (h : Leg p) (i : ℕ) : BddAbove (seen p i) := by
  refine ⟨i, ?_⟩
  rintro _ ⟨j, hj, rfl⟩
  have := h.bound j
  change j ≤ i at hj
  omega

theorem Leg.peak_reached (h : Leg p) (i : ℕ) : ∃ j ≤ i, p j = peak p i :=
  seen_iff.mp (Int.csSup_mem ⟨_, seen_self p i⟩ (h.seen_bdd i))

theorem Leg.le_peak (h : Leg p) (hij : i ≤ j) : p i ≤ peak p j :=
  le_csSup (h.seen_bdd j) (mem_seen hij)

theorem Leg.peak_mono (h : Leg p) : Monotone (peak p) := by
  intro i j hij
  obtain ⟨k, hk, he⟩ := h.peak_reached i
  rw [← he]
  exact h.le_peak (hk.trans hij)

theorem Leg.peak_nonneg (h : Leg p) (i : ℕ) : 0 ≤ peak p i :=
  h.zero ▸ h.le_peak (Nat.zero_le i)

theorem Leg.peak_zero (h : Leg p) : peak p 0 = 0 := by
  obtain ⟨i, hi, he⟩ := h.peak_reached 0
  rwa [Nat.eq_zero_of_le_zero hi, h.zero, eq_comm] at he

theorem Leg.peak_le (h : Leg p) (h' : ∀ j ≤ i, p j ≤ x) : peak p i ≤ x := by
  obtain ⟨j, hj, he⟩ := h.peak_reached i
  exact he ▸ h' j hj

theorem Leg.peak_step (h : Leg p) (hi : peak p i < peak p (i + 1)) :
    p i = peak p i ∧ p (i + 1) = peak p (i + 1) := by
  have he : p (i + 1) = peak p (i + 1) := by
    obtain ⟨j, hj, he⟩ := h.peak_reached (i + 1)
    rcases hj.eq_or_lt with rfl | hj
    · exact he
    exact (hi.not_ge (he ▸ h.le_peak (Nat.le_of_lt_succ hj))).elim
  have hs := h.step i
  have hm := h.le_peak (le_refl i)
  exact ⟨by omega, he⟩

theorem Band.depth_bdd (h : Band p l r) (x : ℤ) :
    BddAbove {d | ∃ i, peak p i ≤ x ∧ -p i = d} := by
  refine ⟨l, ?_⟩
  rintro _ ⟨i, _, rfl⟩
  have ht := (h.stay i).1
  omega

theorem Band.depth_reached (h : Band p l r) (hx : 0 ≤ x) :
    ∃ i, peak p i ≤ x ∧ -p i = depth p x :=
  Int.csSup_mem (s := {d | ∃ i, peak p i ≤ x ∧ -p i = d})
    ⟨0, 0, h.peak_zero ▸ hx, by rw [h.zero, neg_zero]⟩ (h.depth_bdd x)

theorem Band.le_depth (h : Band p l r) (hi : peak p i ≤ x) : -p i ≤ depth p x :=
  le_csSup (h.depth_bdd x) ⟨i, hi, rfl⟩

theorem Band.depth_nonneg (h : Band p l r) (hx : 0 ≤ x) : 0 ≤ depth p x := by
  simpa [h.zero] using h.le_depth (i := 0) (h.peak_zero ▸ hx)

theorem Band.depth_le (h : Band p l r) (hx : 0 ≤ x) : depth p x ≤ l := by
  obtain ⟨i, _, he⟩ := h.depth_reached hx
  have := (h.stay i).1
  omega

theorem Band.depth_mono (h : Band p l r) (hx : 0 ≤ x) (hxy : x ≤ y) : depth p x ≤ depth p y := by
  obtain ⟨i, hi, he⟩ := h.depth_reached hx
  rw [← he]
  exact h.le_depth (hi.trans hxy)

theorem Band.depth_first (h : Band p l r) (hx : 0 ≤ x) :
    ∃ i, Fresh p i ∧ peak p i ≤ x ∧ -p i = depth p x := by
  obtain ⟨i, hi, he⟩ := h.depth_reached hx
  obtain ⟨j, hj, he', hf⟩ := first_visit (seen_self p i)
  exact ⟨j, hf, (h.peak_mono hj).trans hi, by rw [he', he]⟩

theorem Band.reach_depth (h : Band p l r) (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : y ≤ depth p x) :
    ∃ i, Fresh p i ∧ peak p i ≤ x ∧ p i = -y := by
  obtain ⟨i, hi, he⟩ := h.depth_reached hx
  have hh : -y ∈ seen p i := h.between (by omega) (by omega)
  obtain ⟨j, hj, he', hf⟩ := first_visit hh
  exact ⟨j, hf, (h.peak_mono hj).trans hi, he'⟩

theorem Leg.reach_peak (h : Leg p) (hx : 0 ≤ x) (hi : x ≤ peak p i) :
    ∃ j ≤ i, p j = x ∧ Fresh p j := by
  obtain ⟨k, hk, he⟩ := h.peak_reached i
  exact first_visit (seen_mono _ hk (h.between (by omega) (by omega)))

end TopologyByExample.Accessible
