/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLines
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Bounded
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Order.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Piecewise affine scalar functions in the maximum norm

A cone in this norm selects one of finitely many affine formulas on
each line. The same is true of a finite minimum and of the operation
that reduces absolute values by a given tolerance, stopping at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*} [Fintype ι] [Nonempty ι]
local notation "V" => ι → ℝ

/-- A finite minimum of cones is piecewise affine on every line. -/
theorem affineAlongLines_cones {J : Type*} (s : Finset J) (hs : s.Nonempty)
    (p : J → (V)) (a : J → ℝ) (L : ℝ) :
    AffineAlongLines fun x ↦ s.inf' hs (fun i ↦ a i + L * dist x (p i)) := by
  intro b c
  let u (i : J) (j : ι) : ℝ × ℝ := (a i + L * (b j - p i j), L * c j)
  let v (i : J) (j : ι) : ℝ × ℝ := (a i - L * (b j - p i j), -(L * c j))
  refine ⟨_, s.finite_toSet.biUnion (fun i _ ↦
    (finite_range (u i)).union (finite_range (v i))), fun t ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_inf' hs fun k ↦ a k + L * dist (b + t • c) (p k)
  obtain ⟨j, hj⟩ := (IsGreatest.pi_norm (b + t • c - p i)).1
  change ‖b j + t * c j - p i j‖ = ‖b + t • c - p i‖ at hj
  rw [Real.norm_eq_abs] at hj
  dsimp only
  rw [he, dist_eq_norm, ← hj]
  rcases le_total 0 (b j + t * c j - p i j) with h | h
  · refine ⟨u i j, mem_iUnion₂.mpr ⟨i, hi, Or.inl (mem_range_self _)⟩, ?_⟩
    rw [abs_of_nonneg h, smul_eq_mul]
    unfold u
    ring
  · refine ⟨v i j, mem_iUnion₂.mpr ⟨i, hi, Or.inr (mem_range_self _)⟩, ?_⟩
    rw [abs_of_nonpos h, smul_eq_mul]
    unfold v
    ring

/-- Reduce the absolute value by a prescribed amount, stopping at zero. -/
@[expose] def trim (η x : ℝ) : ℝ := max (x - η) 0 + min (x + η) 0

theorem continuous_trim (η : ℝ) : Continuous (trim η) := by
  unfold trim
  fun_prop

private theorem trim_cases {η : ℝ} (hη : 0 < η) (x : ℝ) :
    (trim η x = 0 ∧ -η ≤ x ∧ x ≤ η) ∨ (trim η x = x - η ∧ η ≤ x) ∨
      (trim η x = x + η ∧ x ≤ -η) := by
  unfold trim
  rcases le_or_gt x (-η) with h | h
  · right; right
    rw [max_eq_right (by linarith), min_eq_left (by linarith), zero_add]
    exact ⟨rfl, h⟩
  rcases le_or_gt x η with h' | h'
  · left
    rw [max_eq_right (by linarith), min_eq_right (by linarith), zero_add]
    exact ⟨rfl, h.le, h'⟩
  right; left
  rw [max_eq_left (by linarith), min_eq_right (by linarith), add_zero]
  exact ⟨rfl, h'.le⟩

omit [Fintype ι] [Nonempty ι] in
theorem AffineAlongLines.trim {f : (V) → ℝ} (hf : AffineAlongLines f)
    {η : ℝ} (hη : 0 < η) : AffineAlongLines (trim η ∘ f) := by
  intro b c
  obtain ⟨S, hs, he⟩ := hf b c
  let u (p : ℝ × ℝ) := (p.1 - η, p.2)
  let v (p : ℝ × ℝ) := (p.1 + η, p.2)
  refine ⟨_, ((hs.image u).union (hs.image v)).insert (0, 0), fun t ↦ ?_⟩
  obtain ⟨p, hp, hpt⟩ := he t
  rw [Function.comp_apply, hpt]
  rcases trim_cases hη (p.1 + t • p.2) with ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
  · exact ⟨(0, 0), mem_insert _ _, by simpa only [smul_zero, add_zero] using h⟩
  · exact ⟨u p, mem_insert_of_mem _ (Or.inl (mem_image_of_mem u hp)), by
      rw [h, add_sub_right_comm]⟩
  · exact ⟨v p, mem_insert_of_mem _ (Or.inr (mem_image_of_mem v hp)), by
      rw [h, add_right_comm]⟩

theorem trim_estimates {x y η : ℝ} (hη : 0 < η) (h : |x - y| < η) :
    |trim η x| ≤ |y| ∧ |trim η x - y| < η + η := by
  rw [abs_lt] at h
  rcases trim_cases hη x with ⟨h₀, h₁, h₂⟩ | ⟨h₀, h₁⟩ | ⟨h₀, h₁⟩ <;>
    rw [h₀, abs_le, abs_lt] <;> constructor <;> constructor <;>
    linarith [neg_abs_le y, le_abs_self y]

end TopologyByExample.FixedPointIndex
