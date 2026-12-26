/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Algebra.Basic
public import Mathlib.Topology.Algebra.Group.Units
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Linarith

/-!
# No small subgroups in the units of a normed algebra

The ball of radius one half about the identity contains no nontrivial
cyclic submonoid. Indeed, inside this ball the norm of the displacement
from one grows by a factor of at least three halves under squaring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Banach

/-- There is an open identity neighbourhood containing no nontrivial
cyclic submonoid. In particular it contains no nontrivial subgroup. -/
def HasNoSmallPowers (G : Type*) [Monoid G] [TopologicalSpace G] : Prop :=
  ∃ U : Set G, IsOpen U ∧ 1 ∈ U ∧ ∀ g : G, (∀ n : ℕ, g ^ n ∈ U) → g = 1

/-- A continuous injection transfers the absence of small powers to its domain. -/
theorem HasNoSmallPowers.of_injective {G H : Type*} [Monoid G] [Monoid H]
    [TopologicalSpace G] [TopologicalSpace H] (h : HasNoSmallPowers H)
    (f : G →* H) (hf : Continuous f) (hi : Function.Injective f) : HasNoSmallPowers G := by
  obtain ⟨U, hu, h₁, hp⟩ := h
  refine ⟨f ⁻¹' U, hu.preimage hf, by simpa using h₁, fun g hg ↦ hi ?_⟩
  rw [map_one]
  exact hp _ fun n ↦ by rw [← map_pow]; exact hg n

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

/-- Local growth under squaring near the multiplicative identity. -/
theorem norm_sq_sub_one_lower {a : A} (h : ‖a - 1‖ < 1 / 2) :
    3 / 2 * ‖a - 1‖ ≤ ‖a ^ 2 - 1‖ := by
  have he : a ^ 2 - 1 - (a - 1) ^ 2 = (2 : ℝ) • (a - 1) := by
    rw [two_smul]
    noncomm_ring
  have hh := norm_sub_le (a ^ 2 - 1) ((a - 1) ^ 2)
  rw [he, norm_smul, Real.norm_ofNat] at hh
  have hb : ‖(a - 1) ^ 2‖ ≤ ‖a - 1‖ * ‖a - 1‖ := by rw [sq]; exact norm_mul_le _ _
  linarith [mul_le_mul_of_nonneg_right h.le (norm_nonneg (a - 1))]

/-- Staying uniformly near the identity forces the element to be the identity. -/
theorem eq_one_of_powers_close {a : A} (h : ∀ n : ℕ, ‖a ^ n - 1‖ < 1 / 2) : a = 1 := by
  by_contra hn
  have hp : 0 < ‖a - 1‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hn)
  have hl (n : ℕ) : (3 / 2) ^ n * ‖a - 1‖ ≤ ‖a ^ (2 ^ n) - 1‖ := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ (2 : ℕ), pow_mul, pow_succ', mul_assoc]
      exact (mul_le_mul_of_nonneg_left ih (by norm_num)).trans
        (norm_sq_sub_one_lower (h _))
  obtain ⟨n, hh⟩ := pow_unbounded_of_one_lt ((1 / 2) / ‖a - 1‖)
    (by norm_num : (1 : ℝ) < 3 / 2)
  exact ((hl n).trans_lt (h _)).not_ge ((div_lt_iff₀ hp).mp hh).le

/-- Units of a real normed algebra have no small powers. -/
theorem hasNoSmallPowers_units (A : Type*) [NormedRing A] [NormedAlgebra ℝ A] :
    HasNoSmallPowers Aˣ := by
  let U := {u : Aˣ | ‖u.val - 1‖ < 1 / 2}
  have hu : IsOpen U := isOpen_lt (Units.continuous_val.sub continuous_const).norm continuous_const
  refine ⟨U, hu, by norm_num [U], fun g hg ↦ Units.ext (eq_one_of_powers_close ?_)⟩
  intro n
  simpa [U] using hg n

end TopologyByExample.Banach
