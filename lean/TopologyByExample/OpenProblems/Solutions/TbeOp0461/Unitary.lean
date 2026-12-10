/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0461.Decay
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# The length function `‖1 - u‖` on a unitary group

On the unitary group `U(n) = Matrix.unitaryGroup (Fin n) ℂ`, with the `L²` operator norm on
matrices, the function `uLen u = ‖1 - u‖` is a Thom length (`isThomLength_uLen`): this is Lemma
2.1 of A. Thom, *Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013).

We also prove Thom's Lemma 3.2 (`exists_pow_uLen_le`): for every `ε > 0` there is `q` such that
every `u ∈ U(n)` has a power `u ^ m` with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. Thom argues with
the Haar measure of `U(n)`; we use a finite cover of the closed unit ball by balls of radius
`ε / 2` and the pigeonhole principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped Matrix.Norms.L2Operator commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- The length `‖1 - u‖` (operator norm) of a unitary matrix. -/
noncomputable def uLen {n : ℕ} (u : Matrix.unitaryGroup (Fin n) ℂ) : ℝ :=
  ‖(1 : Matrix (Fin n) (Fin n) ℂ) - (u : Matrix (Fin n) (Fin n) ℂ)‖

variable {n : ℕ}

local notation "Mat" => Matrix (Fin n) (Fin n) ℂ

/-- A unitary matrix has operator norm at most `1`. -/
theorem norm_coe_unitary_le (u : Matrix.unitaryGroup (Fin n) ℂ) : ‖(u : Mat)‖ ≤ 1 := by
  rcases subsingleton_or_nontrivial Mat with h | h
  · simp [Subsingleton.elim (u : Mat) 0]
  · exact (CStarRing.norm_coe_unitary u).le

/-- The inverse of a unitary matrix is its conjugate transpose. -/
theorem coe_inv_unitary (u : Matrix.unitaryGroup (Fin n) ℂ) :
    ((u⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = star (u : Mat) := rfl

/-- `‖1 - u‖ ≤ 2` for a unitary `u`. -/
theorem uLen_le_two (u : Matrix.unitaryGroup (Fin n) ℂ) : uLen u ≤ 2 := by
  unfold uLen
  have h1 := norm_coe_unitary_le (1 : Matrix.unitaryGroup (Fin n) ℂ)
  have h2 := norm_coe_unitary_le u
  rw [Submonoid.coe_one] at h1
  linarith [norm_sub_le (1 : Mat) (u : Mat)]

/-- `‖1 - u‖` is invariant under conjugation. -/
theorem uLen_conj (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h * g⁻¹) = uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h * g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (g : Mat) * ((1 : Mat) - (h : Mat)) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    rw [mul_sub, sub_mul, mul_one, hg, Submonoid.coe_mul, Submonoid.coe_mul]
  rw [e, CStarRing.norm_mul_coe_unitary, CStarRing.norm_coe_unitary_mul]

/-- `‖1 - g h‖ ≤ ‖1 - g‖ + ‖1 - h‖`. -/
theorem uLen_mul_le (g h : Matrix.unitaryGroup (Fin n) ℂ) : uLen (g * h) ≤ uLen g + uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((g * h : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((1 : Mat) - (g : Mat)) + (g : Mat) * ((1 : Mat) - (h : Mat)) := by
    simp only [Submonoid.coe_mul, mul_sub, mul_one]; abel
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [CStarRing.norm_coe_unitary_mul]

/-- The commutator estimate `‖1 - ⁅g, h⁆‖ ≤ 2 ‖1 - g‖ ‖1 - h‖` (Thom, Lemma 2.1). -/
theorem uLen_comm (g h : Matrix.unitaryGroup (Fin n) ℂ) :
    uLen ⁅g, h⁆ ≤ 2 * uLen g * uLen h := by
  unfold uLen
  have e : (1 : Mat) - ((⁅g, h⁆ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      (((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h)) *
        ((g⁻¹ * h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    have hg : (g : Mat) * ((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    have hh : (h : Mat) * ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) = 1 := by
      rw [← Submonoid.coe_mul, mul_inv_cancel, Submonoid.coe_one]
    simp only [commutatorElement_def, Submonoid.coe_mul]
    have e2 : ((1 : Mat) - h) * ((1 : Mat) - g) - ((1 : Mat) - g) * ((1 : Mat) - h) =
        (h : Mat) * g - (g : Mat) * h := by noncomm_ring
    rw [e2, sub_mul]
    have e3 : (h : Mat) * g * (((g⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((h⁻¹ : Matrix.unitaryGroup (Fin n) ℂ) : Mat)) = 1 := by
      rw [mul_assoc, ← mul_assoc (g : Mat), hg, one_mul, hh]
    rw [e3]
    simp only [mul_assoc]
  rw [e, CStarRing.norm_mul_coe_unitary]
  refine (norm_sub_le _ _).trans ?_
  have a1 := norm_mul_le ((1 : Mat) - h) ((1 : Mat) - g)
  have a2 := norm_mul_le ((1 : Mat) - g) ((1 : Mat) - h)
  nlinarith

/-- `u ↦ ‖1 - u‖` is a Thom length on `U(n)` (Thom, Lemma 2.1). -/
theorem isThomLength_uLen : IsThomLength (uLen (n := n)) where
  nonneg _ := norm_nonneg _
  le_two := uLen_le_two
  conj := uLen_conj
  mul_le := uLen_mul_le
  comm := uLen_comm

/-- The distance between two powers of a unitary is the length of a power. -/
theorem norm_pow_sub_pow (u : Matrix.unitaryGroup (Fin n) ℂ) {i j : ℕ} (hij : i ≤ j) :
    ‖((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) - ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) :
      Mat)‖ = uLen (u ^ (j - i)) := by
  unfold uLen
  have e : ((u ^ j : Matrix.unitaryGroup (Fin n) ℂ) : Mat) =
      ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) *
        ((u ^ (j - i) : Matrix.unitaryGroup (Fin n) ℂ) : Mat) := by
    rw [← Submonoid.coe_mul, ← pow_add, Nat.add_sub_cancel' hij]
  rw [e, ← mul_one ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat), mul_assoc, one_mul, ← mul_sub,
    CStarRing.norm_coe_unitary_mul]

/-- **Thom's Lemma 3.2.** For `ε > 0` there is `q` such that every unitary `u` has a power `u ^ m`
with `1 ≤ m ≤ q` and `‖1 - u ^ m‖ ≤ ε`. -/
theorem exists_pow_uLen_le {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℕ, ∀ u : Matrix.unitaryGroup (Fin n) ℂ, ∃ m, 1 ≤ m ∧ m ≤ q ∧ uLen (u ^ m) ≤ ε := by
  have htb : TotallyBounded (Metric.closedBall (0 : Mat) 1) :=
    (isCompact_closedBall (0 : Mat) 1).totallyBounded
  obtain ⟨t, htf, hcov⟩ := Metric.totallyBounded_iff.1 htb (ε / 2) (by positivity)
  classical
  refine ⟨htf.toFinset.card, fun u => ?_⟩
  have hmem : ∀ i : ℕ, ∃ c ∈ t, ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈
      Metric.ball c (ε / 2) := by
    intro i
    have : ((u ^ i : Matrix.unitaryGroup (Fin n) ℂ) : Mat) ∈ Metric.closedBall (0 : Mat) 1 := by
      rw [Metric.mem_closedBall, dist_zero_right]
      exact norm_coe_unitary_le _
    have := hcov this
    rw [Set.mem_iUnion₂] at this
    obtain ⟨c, hc, hb⟩ := this
    exact ⟨c, hc, hb⟩
  choose c hct hcb using hmem
  obtain ⟨i, hi, j, hj, hne, heq⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (htf.toFinset.card + 1)) (t := htf.toFinset) (f := c)
    (by simp) (fun i _ => htf.mem_toFinset.2 (hct i))
  simp only [Finset.mem_range] at hi hj
  have key : ∀ a b : ℕ, a < b → b < htf.toFinset.card + 1 → c a = c b →
      ∃ m, 1 ≤ m ∧ m ≤ htf.toFinset.card ∧ uLen (u ^ m) ≤ ε := by
    intro a b hab hb hc
    refine ⟨b - a, by omega, by omega, ?_⟩
    rw [← norm_pow_sub_pow u hab.le, ← dist_eq_norm]
    have h1 := hcb a
    have h2 := hcb b
    rw [hc] at h1
    rw [Metric.mem_ball] at h1 h2
    linarith [dist_triangle_right ((u ^ a : Matrix.unitaryGroup (Fin n) ℂ) : Mat)
      ((u ^ b : Matrix.unitaryGroup (Fin n) ℂ) : Mat) (c b)]
  rcases lt_or_gt_of_ne hne with h | h
  · exact key i j h hj heq
  · exact key j i h hi heq.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0461
