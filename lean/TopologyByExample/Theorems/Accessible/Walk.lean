/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Data.Int.Interval
public import Mathlib.Data.Set.Image
public import Mathlib.Order.Interval.Set.Basic

/-!
# Walks along a pointed chain

The positions in a chain are integers, with the marked position at
zero. The two legs of a walk are read outwards from zero. Consecutive
positions can stay put or move by one in either direction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- A one-sided walk with unit steps, allowing repetitions. -/
structure Leg (p : ℕ → ℤ) : Prop where
  /-- The marked position. -/
  zero : p 0 = 0
  /-- Neighboring labels differ by at most one. -/
  step : ∀ n, (p (n + 1) - p n).natAbs ≤ 1

/-- A two-sided walk with unit steps, allowing repetitions. -/
structure Walk (u : ℤ → ℤ) : Prop where
  /-- The marked position. -/
  zero : u 0 = 0
  /-- Neighboring labels differ by at most one. -/
  step : ∀ i j, (i - j).natAbs ≤ 1 → (u i - u j).natAbs ≤ 1

/-- Read the left leg from zero outwards. -/
def left (u : ℤ → ℤ) (i : ℕ) := u (-(i : ℤ))

/-- Read the right leg from zero outwards. -/
def right (u : ℤ → ℤ) (i : ℕ) := u i

/-- Assemble a walk from its two legs. -/
def join (p q : ℕ → ℤ) (i : ℤ) := if i < 0 then p i.natAbs else q i.natAbs

variable {p q : ℕ → ℤ} {u v : ℤ → ℤ}

theorem Walk.left (h : Walk u) : Leg (Accessible.left u) :=
  ⟨by simp [Accessible.left, h.zero], fun _ ↦ h.step _ _ (by omega)⟩

theorem Walk.right (h : Walk u) : Leg (Accessible.right u) :=
  ⟨by simp [Accessible.right, h.zero], fun _ ↦ h.step _ _ (by omega)⟩

theorem left_join (hp : Leg p) (hq : Leg q) : left (join p q) = p := by
  funext n
  cases n with
  | zero => simp [left, join, hp.zero, hq.zero]
  | succ n =>
    unfold left join
    rw [ite_eq_left (by omega), show (-(↑(n + 1 : ℕ) : ℤ)).natAbs = n + 1 by omega]

@[simp] theorem right_join (p q : ℕ → ℤ) : right (join p q) = q := by
  funext n
  simp [right, join]

theorem Leg.lip (hp : Leg p) {i j : ℕ} (h : i ≤ j) : (p j - p i).natAbs ≤ j - i := by
  induction j, h using Nat.le_induction with
  | base => simp
  | succ n h ih => have := hp.step n; omega

theorem Leg.bound (hp : Leg p) (i : ℕ) : (p i).natAbs ≤ i := by
  simpa [hp.zero] using hp.lip (Nat.zero_le i)

theorem Leg.close (hp : Leg p) {i j : ℕ} (h : i ≤ j + 1) (h' : j ≤ i + 1) :
    (p i - p j).natAbs ≤ 1 := by
  rcases le_total i j with hij | hji
  · have := hp.lip hij; omega
  · have := hp.lip hji; omega

theorem Leg.join (hp : Leg p) (hq : Leg q) : Walk (Accessible.join p q) := by
  refine ⟨by simp [Accessible.join, hq.zero], fun i j h ↦ ?_⟩
  unfold Accessible.join
  split_ifs with hi hj hj
  · exact hp.close (by omega) (by omega)
  · have := hp.bound i.natAbs; have := hq.bound j.natAbs; omega
  · have := hq.bound i.natAbs; have := hp.bound j.natAbs; omega
  · exact hq.close (by omega) (by omega)

theorem Walk.comp (hu : Walk u) (hv : Walk v) : Walk (u ∘ v) :=
  ⟨by simp [hu.zero, hv.zero], fun i j h ↦ hu.step _ _ (hv.step i j h)⟩

theorem Walk.lip (hu : Walk u) (i j : ℤ) : (u i - u j).natAbs ≤ (i - j).natAbs := by
  have h (m n : ℤ) (hm : m ≤ n) : (u n - u m).natAbs ≤ (n - m).natAbs := by
    obtain ⟨k, rfl⟩ := Int.le.dest hm
    induction k with
    | zero => simp
    | succ k ih =>
      have hh := hu.step (m + ↑(k + 1 : ℕ)) (m + k) (by omega)
      omega
  rcases le_total i j with hij | hij
  · have := h _ _ hij; omega
  · exact h _ _ hij

theorem Walk.bound (hu : Walk u) (i : ℤ) : (u i).natAbs ≤ i.natAbs := by
  simpa [hu.zero] using hu.lip i 0

/-- The labels visited through a given position. -/
def seen (p : ℕ → ℤ) (n : ℕ) : Set ℤ := p '' Iic n

theorem mem_seen {i n : ℕ} (h : i ≤ n) : p i ∈ seen p n := ⟨i, h, rfl⟩

theorem seen_mono (p : ℕ → ℤ) : Monotone (seen p) := fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h)

/-- Intermediate values between zero and a reached label are reached too. -/
theorem Leg.between (hp : Leg p) {n : ℕ} {a : ℤ} (h : min 0 (p n) ≤ a)
    (h' : a ≤ max 0 (p n)) : a ∈ seen p n := by
  induction n with
  | zero =>
    rw [hp.zero] at h h'
    exact ⟨0, mem_Iic.mpr le_rfl, by rw [hp.zero]; omega⟩
  | succ n ih =>
    by_cases he : a = p (n + 1)
    · exact he ▸ mem_seen le_rfl
    have hs := hp.step n
    exact seen_mono p n.le_succ (ih (by omega) (by omega))

end TopologyByExample.Accessible
