/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Tactic.Group

/-!
# Cosets for Carmichael's alternating group presentation

Adjoining one generator to a family satisfying the cubic and pairwise
quadratic relations gives at most the expected number of new cosets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Subgroup

namespace TopologyByExample.TriangleGroups

section

variable {E : Type*} [Group E] {x y z : E}

/-- In the cubic relations inversion and squaring agree. -/
theorem sq_eq_inv (hx : x ^ 3 = 1) : x * x = x⁻¹ :=
  eq_inv_of_mul_eq_one_left (by simpa only [pow_succ, pow_zero, one_mul] using hx)

private theorem pair (h : (x * y) ^ 2 = 1) : x * y = y⁻¹ * x⁻¹ := by
  rw [← mul_inv_rev]
  exact eq_inv_of_mul_eq_one_left (by rw [← sq, h])

private theorem left (hx : x ^ 3 = 1) (hy : y ^ 3 = 1)
    (hxy : (x * y) ^ 2 = 1) (hyx : (y * x) ^ 2 = 1) :
    x * (y⁻¹ * x) = y⁻¹ * x * y⁻¹ := by
  calc
    _ = x * y * (y * x) := by rw [← sq_eq_inv hy]; group
    _ = y⁻¹ * (x * x)⁻¹ * y⁻¹ := by rw [pair hxy, pair hyx]; group
    _ = _ := by rw [sq_eq_inv hx, inv_inv]

private theorem other (hy : y ^ 3 = 1) (hzy : (z * y) ^ 2 = 1)
    (hyx : (y * x) ^ 2 = 1) (hxz : (x * z) ^ 2 = 1) :
    z * (y⁻¹ * x) = y⁻¹ * x * (z * y⁻¹) := by
  calc
    _ = z * y * (y * x) := by rw [← sq_eq_inv hy]; group
    _ = y⁻¹ * (x * z)⁻¹ * y⁻¹ := by rw [pair hzy, pair hyx]; group
    _ = _ := by rw [pair hxz]; group

variable {I : Type*} {a : I → E} {s : Set I} {i : I}

private def HasCoset (a : I → E) (s : Set I) (i : I) (g : E) : Prop :=
  ∃ h ∈ closure (a '' s), g = h ∨ g = a i * h ∨ g = (a i)⁻¹ * h ∨
    ∃ j ∈ s, g = ((a j)⁻¹ * a i) * h

private theorem mul_hasCoset (ht : ∀ j, a j ^ 3 = 1)
    (hd : ∀ j k, j ≠ k → (a j * a k) ^ 2 = 1) (hi : i ∉ s)
    {k : I} (hk : k ∈ insert i s) {g : E} (hg : HasCoset a s i g) :
    HasCoset a s i (a k * g) := by
  obtain ⟨h, hh, hg⟩ := hg
  rcases hk with rfl | hk
  · rcases hg with rfl | rfl | rfl | ⟨j, hj, rfl⟩
    · exact ⟨_, hh, .inr (.inl rfl)⟩
    · exact ⟨_, hh, .inr (.inr (.inl (by rw [← mul_assoc, sq_eq_inv (ht k)])))⟩
    · exact ⟨_, hh, .inl (mul_inv_cancel_left _ _)⟩
    · have hjk : j ≠ k := ne_of_mem_of_not_mem hj hi
      refine ⟨(a j)⁻¹ * h, mul_mem (inv_mem (subset_closure (mem_image_of_mem a hj))) hh,
        .inr (.inr (.inr ⟨j, hj, ?_⟩))⟩
      rw [← mul_assoc, left (ht k) (ht j) (hd k j hjk.symm) (hd j k hjk), mul_assoc]
  · have hki : k ≠ i := ne_of_mem_of_not_mem hk hi
    have hkm : a k ∈ closure (a '' s) := subset_closure (mem_image_of_mem a hk)
    rcases hg with rfl | rfl | rfl | ⟨j, hj, rfl⟩
    · exact ⟨_, mul_mem hkm hh, .inl rfl⟩
    · refine ⟨_, mul_mem (inv_mem hkm) hh, .inr (.inr (.inl ?_))⟩
      rw [← mul_assoc, pair (hd k i hki), mul_assoc]
    · refine ⟨_, mul_mem hkm hh, .inr (.inr (.inr ⟨k, hk, ?_⟩))⟩
      have hsq : (a k)⁻¹ * (a k)⁻¹ = a k := by
        rw [← mul_inv_rev, sq_eq_inv (ht k), inv_inv]
      rw [mul_assoc (a k)⁻¹, ← mul_assoc (a i), pair (hd i k hki.symm),
        ← mul_assoc (a k)⁻¹, ← mul_assoc (a k)⁻¹, hsq, mul_assoc]
    · by_cases hkj : k = j
      · subst j
        exact ⟨_, hh, .inr (.inl (by rw [← mul_assoc, mul_inv_cancel_left]))⟩
      have hji : j ≠ i := ne_of_mem_of_not_mem hj hi
      refine ⟨_, mul_mem (mul_mem hkm (inv_mem (subset_closure (mem_image_of_mem a hj)))) hh,
        .inr (.inr (.inr ⟨j, hj, ?_⟩))⟩
      rw [← mul_assoc, other (ht j) (hd k j hkj) (hd j i hji) (hd i k hki.symm),
        mul_assoc ((a j)⁻¹ * a i)]

/-- A system of representatives when a single letter is adjoined to the
Carmichael generators. -/
theorem carmichael_step (ht : ∀ j, a j ^ 3 = 1)
    (hd : ∀ j k, j ≠ k → (a j * a k) ^ 2 = 1) (hi : i ∉ s)
    {g : E} (hg : g ∈ closure (a '' (insert i s))) :
    ∃ h ∈ closure (a '' s), g = h ∨ g = a i * h ∨ g = (a i)⁻¹ * h ∨
      ∃ j ∈ s, g = ((a j)⁻¹ * a i) * h := by
  change HasCoset a s i g
  induction hg using closure_induction_left with
  | one => exact ⟨1, one_mem _, .inl rfl⟩
  | mul_left x hx g hg ih =>
    obtain ⟨k, hk, rfl⟩ := hx
    exact mul_hasCoset ht hd hi hk ih
  | inv_mul_cancel x hx g hg ih =>
    obtain ⟨k, hk, rfl⟩ := hx
    rw [← sq_eq_inv (ht k), mul_assoc]
    exact mul_hasCoset ht hd hi hk (mul_hasCoset ht hd hi hk ih)

end

end TopologyByExample.TriangleGroups
