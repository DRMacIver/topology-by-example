/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Shape

/-!
# Slow variation through a contour lift

Within either genuine contour, at most two consecutive edges can
use just two labels. A lift of a walk with oscillation at most one
therefore has oscillation at most four, allowing a turn at zero.
A constant central interval lifts to a constant central interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A walk moving at most `d` over any `N` steps, and stationary at the center. -/
structure Slow (u : ℤ → ℤ) (N d : ℕ) : Prop extends Walk u where
  /-- Bounded oscillation. -/
  osc : ∀ i j, (i - j).natAbs ≤ N → (u i - u j).natAbs ≤ d
  /-- A constant interval at the origin. -/
  center : ∀ i, i.natAbs ≤ N → u i = 0

variable {u v s t : ℤ → ℤ} {N d l r : ℕ}

theorem Slow.mono (hu : Slow u N d) {M : ℕ} (hm : M ≤ N) : Slow u M d :=
  ⟨hu.toWalk, fun i j h ↦ hu.osc i j (h.trans hm), fun i h ↦ hu.center i (h.trans hm)⟩

theorem Slow.precomp (hu : Slow u N d) (hv : Walk v) : Slow (u ∘ v) N d :=
  ⟨hu.toWalk.comp hv, fun i j h ↦ hu.osc _ _ ((hv.lip i j).trans h),
    fun i h ↦ hu.center _ ((hv.bound i).trans h)⟩

theorem Slow.postcomp (hu : Slow u N d) (hv : Walk v) : Slow (v ∘ u) N d :=
  ⟨hv.comp hu.toWalk, fun i j h ↦ (hv.lip _ _).trans (hu.osc i j h),
    fun i h ↦ by rw [comp_apply, hu.center _ h, hv.zero]⟩

theorem Walk.visit (hs : Walk s) {i j z : ℤ} (hi : s i ≤ z) (hj : z ≤ s j) :
    ∃ a, a ∈ Icc (min i j) (max i j) ∧ s a = z := by
  let f (n : ℕ) := if i ≤ j then i + n else i - n
  have he : f (j - i).natAbs = j := by unfold f; split <;> omega
  have hp : Leg (fun n ↦ s (f n) - s i) := by
    refine ⟨by simp [f], fun n ↦ ?_⟩
    have hstep := hs.step (f (n + 1)) (f n) (by unfold f; split <;> omega)
    omega
  have hv : z - s i ∈ seen (fun n ↦ s (f n) - s i) (j - i).natAbs := by
    apply hp.between <;> rw [he] <;> omega
  obtain ⟨n, hn, he'⟩ := seen_iff.mp hv
  exact ⟨f n, by rw [mem_Icc]; unfold f; split <;> omega, sub_left_inj.mp he'⟩

private theorem small_segment {p : ℕ → ℤ} {n i j : ℕ} (h : Contour p n) (hj : j ≤ n)
    (ho : ∀ a, i ≤ a → a ≤ j → ∀ b, i ≤ b → b ≤ j → (p a - p b).natAbs ≤ 1) :
    j ≤ i + 2 := by
  by_contra! hn
  rcases h.three (i := i) (by omega) with he | he
  · have := ho (i + 2) (by omega) (by omega) i le_rfl (by omega)
    omega
  have := ho (i + 3) (by omega) (by omega) (i + 1) (by omega) (by omega)
  omega

private theorem small_inside (ht : Shape t l r) {x y : ℤ} (hx : x ∈ inside l r)
    (hy : y ∈ inside l r) (ho : ∀ a ∈ Icc x y, ∀ b ∈ Icc x y, (t a - t b).natAbs ≤ 1) :
    y ≤ x + 4 := by
  have h₁ := hx.1
  have h₂ := hy.2
  by_contra! h
  by_cases h' : 3 ≤ y
  · have := small_segment (i := x.toNat) (j := y.toNat) ht.right (by omega)
      (fun a ha ha' b hb hb' ↦ ho a ⟨by omega, by omega⟩ b ⟨by omega, by omega⟩)
    omega
  have := small_segment (i := (-y).toNat) (j := (-x).toNat) ht.left (by omega)
    (fun a ha ha' b hb hb' ↦ ho (-a) ⟨by omega, by omega⟩ (-b) ⟨by omega, by omega⟩)
  omega

private theorem variation (ht : Shape t l r) (hs : Walk s) (hi : ∀ i, s i ∈ inside l r)
    (ho : Slow (t ∘ s) N 1) {i j : ℤ} (hij : (i - j).natAbs ≤ N) : s j ≤ s i + 4 := by
  refine small_inside ht (hi i) (hi j) ?_
  rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
  obtain ⟨m, ⟨hm, hm'⟩, rfl⟩ := hs.visit ha ha'
  obtain ⟨n, ⟨hn, hn'⟩, rfl⟩ := hs.visit hb hb'
  exact ho.osc m n (by omega)

/-- A lift through a pair of contours is slow on the same scale. -/
theorem Shape.slow (ht : Shape t l r) (hs : Walk s) (hi : ∀ i, s i ∈ inside l r)
    (ho : Slow (t ∘ s) N 1) : Slow s N 4 := by
  refine ⟨hs, fun i j hij ↦ ?_, fun i h ↦ ?_⟩
  · have := variation ht hs hi ho hij
    have := variation ht hs hi ho (i := j) (j := i) (by omega)
    omega
  rcases lt_trichotomy (s i) 0 with hneg | he | hpos
  · have hh := (hi i).1
    obtain ⟨a, ⟨ha, ha'⟩, he⟩ := hs.visit (i := i) (j := 0) (z := -1)
      (by omega) (by rw [hs.zero]; omega)
    have h₀ : t (-1) = 0 := he ▸ (show t (s a) = 0 from ho.center a (by omega))
    exact (ht.left.move 0 (by omega) (h₀.trans ht.left.zero.symm)).elim
  · exact he
  have hh := (hi i).2
  obtain ⟨a, ⟨ha, ha'⟩, he⟩ := hs.visit (i := 0) (j := i) (z := 1)
    (by rw [hs.zero]; omega) (by omega)
  have h₀ : t 1 = 0 := he ▸ (show t (s a) = 0 from ho.center a (by omega))
  exact (ht.right.move 0 (by omega) (h₀.trans ht.right.zero.symm)).elim

end TopologyByExample.Accessible
