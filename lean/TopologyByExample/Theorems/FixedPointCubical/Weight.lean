/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Loop
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Local cubical Euler weights

Count the point with weight eight and each incident ray with
weight minus four. Each open quadrant contributes two, and an open
octant contributes minus one. These weights are additive.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Function

variable {p b c : Bits} {d e : Dir} {i j k : Axis} {t u : Bool}

open Classical in
/-- Indicator with integer values. -/
def ind (P : Prop) : ℤ := if P then 1 else 0

@[simp] theorem ind_true {P : Prop} (h : P) : ind P = 1 := by simp only [ind, h, ↓reduceIte]

@[simp] theorem ind_false {P : Prop} (h : ¬P) : ind P = 0 := by simp only [ind, h, ↓reduceIte]

theorem ind_add (P Q : Prop) : ind (P ∨ Q) + ind (P ∧ Q) = ind P + ind Q := by
  by_cases hp : P <;> by_cases hq : Q <;> simp [ind, hp, hq]

/-- A fixed coordinate has weight two, and either nonzero direction has weight minus one. -/
def factor : Option Bool → ℤ
  | none => 2
  | some _ => -1

/-- The product of the three factors at a direction. -/
def weight (d : Dir) : ℤ := factor (d 0) * factor (d 1) * factor (d 2)

/-- The local Euler count multiplied by eight. -/
def mass (m : Dir → Prop) : ℤ := ∑ d, ind (m d) * weight d

theorem weight_center : weight center = 8 := rfl

theorem weight_ray (h : IsRay d) : weight d = -4 := by
  obtain ⟨i, t, rfl⟩ := h
  exact (show ∀ i t, weight (ray i t) = -4 by decide) i t

theorem weight_quad (h : IsQuad d) : weight d = 2 := by
  obtain ⟨i, x, rfl⟩ := h
  fin_cases i <;> simp [weight, quad, full, factor]

theorem weight_full (p : Bits) : weight (full p) = -1 := rfl

theorem mass_add (m n : Dir → Prop) :
    mass (fun d ↦ m d ∨ n d) + mass (fun d ↦ m d ∧ n d) = mass m + mass n := by
  unfold mass
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun d _ ↦ by rw [← add_mul, ind_add, add_mul]

theorem mass_empty : mass (fun _ ↦ False) = 0 := by simp [mass, ind]

theorem mass_single (d : Dir) : mass (fun e ↦ e = d) = weight d := by
  classical
  simp [mass, ind]

theorem mass_union {m n : Dir → Prop} (h : ∀ d, m d → ¬n d) :
    mass (fun d ↦ m d ∨ n d) = mass m + mass n := by
  have he : (fun d ↦ m d ∧ n d) = (fun _ ↦ False) :=
    funext fun d ↦ propext (iff_false_intro fun hu ↦ h d hu.1 hu.2)
  have ht := mass_add m n
  rw [he, mass_empty, add_zero] at ht
  exact ht

theorem mass_loop {m : Dir → Prop} (hd : IsRay d) (he : IsRay e) (hne : d ≠ e)
    (h : ∀ x, m x ↔ x = center ∨ x = d ∨ x = e) : mass m = 0 := by
  rw [show m = _ from funext fun x ↦ propext (h x)]
  rw [mass_union (by rintro _ rfl h'; exact h'.elim hd.ne.symm he.ne.symm),
    mass_union (by rintro _ rfl h'; exact hne h'), mass_single, mass_single, mass_single,
    weight_center, weight_ray hd, weight_ray he]
  rfl

end TopologyByExample.FixedPointIndex.Cubical
