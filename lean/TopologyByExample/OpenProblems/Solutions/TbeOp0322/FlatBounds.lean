/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Length
public import Mathlib.Tactic.Group

/-!
# Estimates for powers in the centralizer argument

Work on a common small length ball with compact closure. Conjugation by a
point there has a uniform Lipschitz bound. Telescoping first bounds the
commutator with a long power, then the error in replacing a power of a product
by the product of powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Common constants for the length estimates near the identity. -/
structure Control (L : EscapeLength G) where
  /-- Radius of the ball where all estimates apply. -/
  r : ℝ
  /-- Uniform conjugation bound. -/
  K : ℝ
  /-- Uniform commutator bound. -/
  C : ℝ
  /-- Positive radius. -/
  rpos : 0 < r
  /-- Positive conjugation constant. -/
  kpos : 0 < K
  /-- Positive commutator constant. -/
  cpos : 0 < C
  /-- The small closed ball is compact. -/
  compact : IsCompact {x | L x ≤ r}
  /-- Uniform conjugation bound on the ball. -/
  conj : ∀ x y, L x ≤ r → L (x * y * x⁻¹) ≤ K * L y
  /-- Local quadratic estimate. -/
  comm : ∀ x y, L x ≤ r → L y ≤ r → L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y
  /-- Remaining in this ball controls the escape time. -/
  escape : ∀ x (n : ℕ), (∀ j ≤ n, L (x ^ j) ≤ r) → n * L x ≤ 1

/-- A compact neighborhood and the local hypotheses supply common constants. -/
theorem control [LocallyCompactSpace G] (L : EscapeLength G)
    (h : CommBound L) : Nonempty (Control L) := by
  obtain ⟨C, r, hc, hr, hm⟩ := h
  obtain ⟨U, hu, he⟩ := L.escape
  obtain ⟨A, ha, hi, hs⟩ :=
    exists_compact_subset isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
  obtain ⟨ε, hε, ht⟩ := L.small A (mem_interior_iff_mem_nhds.mp hi)
  obtain ⟨K, hk, hK⟩ := L.conj A ha
  let d := min ε r / 2
  have hd : 0 < d := by unfold d; positivity
  have hd' : d < min ε r := by unfold d; linarith [lt_min hε hr]
  have hb (x) (hx : L x ≤ d) : x ∈ A :=
    ht x (hx.trans_lt (hd'.trans_le (min_le_left _ _)))
  have hl : d < r := hd'.trans_le (min_le_right _ _)
  refine ⟨⟨d, K, C, hd, hk, hc, ?_, fun x y hx ↦ hK x (hb x hx) y,
    fun x y hx hy ↦ hm x y (hx.trans_lt hl) (hy.trans_lt hl), ?_⟩⟩
  · exact ha.of_isClosed_subset (isClosed_le L.continuous continuous_const)
      (fun x hx ↦ hb x hx)
  · exact fun x n h ↦ he x n fun j hj ↦ interior_subset (hs (hb _ (h j hj)))

namespace Control

variable {L : EscapeLength G} (D : Control L)

private theorem le_radius {x : G} {n j : ℕ} {δ : ℝ} (hx : n * L x ≤ δ)
    (hd : δ ≤ D.r) (hj : j ≤ n) : L (x ^ j) ≤ D.r :=
  (length_pow L.one L.mul x j).trans
    ((mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj) (L.nonneg _)).trans (hx.trans hd))

/-- A telescoping bound for commuting with a power whose partial powers are small. -/
theorem commute_power (z x : G) (n : ℕ) (hx : n * L x ≤ D.r) :
    L (z * x ^ n * z⁻¹ * (x ^ n)⁻¹) ≤ n * (D.K * L (z * x * z⁻¹ * x⁻¹)) := by
  induction n with
  | zero => simp [L.one]
  | succ n ih =>
    have hle : (n : ℝ) * L x ≤ D.r :=
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.le_succ n)) (L.nonneg x)).trans hx
    have he : z * x ^ (n + 1) * z⁻¹ * (x ^ (n + 1))⁻¹ =
        (z * x ^ n * z⁻¹ * (x ^ n)⁻¹) * (x ^ n * (z * x * z⁻¹ * x⁻¹) * (x ^ n)⁻¹) := by
      rw [pow_succ]
      group
    rw [he, Nat.cast_succ, add_mul, one_mul]
    exact (L.mul _ _).trans (add_le_add (ih hle)
      (D.conj _ _ ((length_pow L.one L.mul x n).trans hle)))

/-- Bound the error from moving one factor past previous powers at each step. -/
theorem product_power (x a : G) (n : ℕ) {δ : ℝ} (hd : δ ≤ D.r)
    (hx : n * L x ≤ δ) (ha : n * L a ≤ δ) :
    L ((x * a) ^ n * (x ^ n * a ^ n)⁻¹) ≤ n * (D.K * (D.C * δ * L x)) := by
  induction n with
  | zero => simp [L.one]
  | succ n ih =>
    have hn (y : G) : (n : ℝ) * L y ≤ (↑(n + 1) : ℝ) * L y :=
      mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.le_succ n)) (L.nonneg y)
    have h₁ := (hn x).trans hx
    have h₂ := (hn a).trans ha
    have hax := (length_pow L.one L.mul a n).trans h₂
    have hx' : L x ≤ D.r := by
      simpa using D.le_radius hx hd (Nat.succ_pos n : 1 ≤ n + 1)
    have he : (x * a) ^ (n + 1) * (x ^ (n + 1) * a ^ (n + 1))⁻¹ =
        ((x * a) ^ n * (x ^ n * a ^ n)⁻¹) *
        (x ^ n * (a ^ n * x * (a ^ n)⁻¹ * x⁻¹) * (x ^ n)⁻¹) := by
      rw [pow_succ, pow_succ, pow_succ]
      group
    rw [he, Nat.cast_succ, add_mul, one_mul]
    apply (L.mul _ _).trans
    apply add_le_add (ih h₁ h₂)
    apply (D.conj _ _ ((length_pow L.one L.mul x n).trans (h₁.trans hd))).trans
    apply mul_le_mul_of_nonneg_left _ D.kpos.le
    exact (D.comm _ _ (hax.trans hd) hx').trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hax D.cpos.le) (L.nonneg _))

end Control
end Flat

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
