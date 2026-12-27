/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Shorten

/-!
# Contour paths of finite walks

In a shortest path with a prescribed trace every step moves, and every
turn is a first visit. These two facts control the speed of lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A path which has been straightened between first visits. -/
structure Contour (p : ℕ → ℤ) (n : ℕ) extends Leg p where
  /-- Constant padding. -/
  toStops : Stops p n
  /-- The final label has not occurred before. -/
  last : Fresh p n
  /-- No pauses before the end. -/
  move : ∀ i < n, p (i + 1) ≠ p i
  /-- Every turn is at a fresh label. -/
  turn : ∀ i, i + 2 ≤ n → p (i + 2) = p i → Fresh p (i + 1)

variable {p : ℕ → ℤ} {i j n : ℕ}

private theorem last_fresh (hp : Leg p) (hn : Stops p n)
    (hmin : ∀ m q, Leg q → trace q = trace p → Stops q m → n ≤ m) : Fresh p n := by
  intro i hi he
  obtain ⟨q, hq, ht, hs⟩ := shorten_tail (n := n - 1) hp (fun k ↦ by
    rcases lt_or_ge k n with hk | hk
    · exact mem_seen (by omega)
    exact seen_iff.mpr ⟨i, by omega, he.trans (hn k hk).symm⟩)
  have := hmin _ _ hq ht hs
  omega

theorem exists_contour (hp : Leg p) {N : ℕ} (hb : ∀ i, (p i).natAbs ≤ N) :
    ∃ t n, Contour t n ∧ trace t = trace p := by
  classical
  have h := bounded_stop hp hb
  let n := Nat.find h
  obtain ⟨t, ht, he, hs⟩ := Nat.find_spec h
  have hmin (m : ℕ) (q : ℕ → ℤ) (hq : Leg q) (hu : trace q = trace t) (hv : Stops q m) :
      n ≤ m := Nat.find_min' h ⟨q, hq, hu.trans he, hv⟩
  refine ⟨t, n, ⟨ht, hs, last_fresh ht hs hmin, ?_, ?_⟩, he⟩
  · intro i hi heq
    obtain ⟨q, hq, hu, hv⟩ := delete_loop ht hs hi heq (fun k hk ↦ by
      rcases hk.eq_or_lt with rfl | hk
      · rw [heq]; exact seen_self _ _
      exact mem_seen (by omega))
    have := hmin _ _ hq hu hv
    omega
  · intro i hi heq j hj hej
    obtain ⟨q, hq, hu, hv⟩ := delete_loop ht hs hi heq (fun k hk ↦ by
      by_cases hki : k ≤ i
      · exact mem_seen hki
      rcases show k = i + 1 ∨ k = i + 2 by omega with hki | hki
      · exact seen_iff.mpr ⟨j, by omega, hej.trans (congrArg t hki.symm)⟩
      rw [hki, heq]
      exact seen_self _ _)
    have := hmin _ _ hq hu hv
    omega

theorem Contour.fresh_le (h : Contour p n) (hi : Fresh p i) : i ≤ n :=
  le_of_not_gt fun hh ↦ h.toStops.no_fresh hh hi

theorem Contour.unit (h : Contour p n) (hi : i < n) : (p (i + 1) - p i).natAbs = 1 := by
  have := h.step i
  have := h.move i hi
  omega

theorem Contour.two (h : Contour p n) (hi : i + 2 ≤ n) :
    (p (i + 2) - p i).natAbs = 2 ∨ p (i + 2) = p i := by
  have hm := h.move i (by omega)
  have hm' : p (i + 2) ≠ p (i + 1) := h.move (i + 1) hi
  have hs := h.step i
  have hs' : (p (i + 2) - p (i + 1)).natAbs ≤ 1 := h.step (i + 1)
  omega

theorem Contour.three (h : Contour p n) (hi : i + 3 ≤ n) :
    (p (i + 2) - p i).natAbs = 2 ∨ (p (i + 3) - p (i + 1)).natAbs = 2 := by
  rcases h.two (i := i) (by omega) with he | he
  · exact Or.inl he
  rcases h.two (i := i + 1) hi with hf | hf
  · exact Or.inr hf
  exact ((h.turn (i + 1) hi hf) i (by omega) he.symm).elim

end TopologyByExample.Accessible
