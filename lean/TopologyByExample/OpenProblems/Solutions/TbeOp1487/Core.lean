/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Kronecker

/-!
# Uniform simultaneous approximation after discarding one frequency

Write `circNorm x` for the distance from a real number `x` to the nearest integer. Let
`c : Fin M → ℝ` be linearly independent over `ℚ`, with `M ≥ 1`.

## Main results

* `exists_kroneckerIndependent_erase`: for every `t ≠ 0` one can discard a single index `j₀`
  so that `1` and the numbers `t * c j`, `j ≠ j₀`, are rationally independent. Indeed the integer
  relations between `1` and the `t * c j` form a group of rank at most one, because two such
  relations can be combined into a relation among the `c j` alone.
* `exists_uniform_bound`: for `ε > 0` and `T > 0` there is a bound `K` such that for all
  `t ∈ [T⁻¹, T]` and `s ∈ [0, T]` some natural number `k ≤ K` and some index `j₀` satisfy
  `circNorm ((k * t - s) * c j) < ε` for every `j ≠ j₀`.

## Proof

The pointwise statement is Kronecker's theorem applied to the family left after discarding
`j₀`. For fixed `k` and `j₀` the condition is a finite conjunction of strict inequalities between
continuous functions of `(t, s)`, so it defines an open set; these open sets cover the compact
box `[T⁻¹, T] × [0, T]`, and the bound `K` is the largest `k` in a finite subcover. No
quantitative form of Kronecker's theorem is needed.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not taken from a source and is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- The distance from a real number to the nearest integer, as the norm in `ℝ ⧸ ℤ`. -/
def circNorm (x : ℝ) : ℝ := ‖(x : UnitAddCircle)‖

/-- The distance to the nearest integer is nonnegative. -/
theorem circNorm_nonneg (x : ℝ) : 0 ≤ circNorm x := norm_nonneg _

/-- The distance from `0` to the nearest integer is `0`. -/
theorem circNorm_zero : circNorm 0 = 0 := by simp [circNorm]

/-- The distance to the nearest integer is even. -/
theorem circNorm_neg (x : ℝ) : circNorm (-x) = circNorm x := by
  rw [circNorm, circNorm, AddCircle.coe_neg, norm_neg]

/-- The distance to the nearest integer is subadditive. -/
theorem circNorm_add_le (x y : ℝ) : circNorm (x + y) ≤ circNorm x + circNorm y := by
  rw [circNorm, circNorm, circNorm, AddCircle.coe_add]
  exact norm_add_le _ _

/-- The distance to the nearest integer is at most `1 / 2`. -/
theorem circNorm_le_half (x : ℝ) : circNorm x ≤ 1 / 2 := by
  have := AddCircle.norm_le_half_period (p := (1 : ℝ)) (x := (x : UnitAddCircle)) one_ne_zero
  simpa [circNorm] using this

/-- The distance to the nearest integer is at most the absolute value. -/
theorem circNorm_le_abs (x : ℝ) : circNorm x ≤ |x| := by
  rw [circNorm, UnitAddCircle.norm_eq]
  simpa using round_le x 0

/-- Subadditivity for differences. -/
theorem circNorm_sub_le (x y : ℝ) : circNorm (x - y) ≤ circNorm x + circNorm y := by
  simpa [sub_eq_add_neg, circNorm_neg] using circNorm_add_le x (-y)

/-- The distance to the nearest integer is `1`-Lipschitz. -/
theorem abs_circNorm_sub_circNorm_le (x y : ℝ) : |circNorm x - circNorm y| ≤ |x - y| := by
  rw [abs_sub_le_iff]
  constructor
  · have := circNorm_add_le (x - y) y
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (x - y)]
  · have := circNorm_add_le (y - x) x
    rw [sub_add_cancel] at this
    linarith [circNorm_le_abs (y - x), abs_sub_comm x y]

/-- Near `0`, the distance to the nearest integer is the absolute value. -/
theorem circNorm_eq_abs {x : ℝ} (hx : |x| ≤ 1 / 2) : circNorm x = |x| := by
  rw [circNorm, AddCircle.norm_coe_eq_abs_iff (p := (1 : ℝ)) one_ne_zero]
  simpa using hx

/-- The distance to the nearest integer is continuous. -/
theorem continuous_circNorm : Continuous circNorm :=
  continuous_norm.comp (AddCircle.continuous_mk' (1 : ℝ))

/-- Atoms of the form `θ (κ j) + q j`, with `κ` injective, rational `q j`, and `1, θ k`
rationally independent, are rationally independent. -/
theorem linearIndependent_add_rat {M : ℕ} {θ : ℕ → ℝ}
    (hθ : LinearIndependent ℚ (Option.elim' (1 : ℝ) θ)) (κ : Fin M → ℕ)
    (hκ : Function.Injective κ) (q : Fin M → ℚ) :
    LinearIndependent ℚ (fun j ↦ θ (κ j) + q j) := by
  have h := hθ.comp (Option.map κ) (Option.map_injective hκ)
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro g hg j
  have key := h (Option.elim' (∑ i, g i * q i) g) (by
    rw [Fintype.sum_option]
    simp only [Function.comp_apply, Option.map_none, Option.map_some, Option.elim'_none,
      Option.elim'_some, Rat.smul_def] at hg ⊢
    rw [← hg]
    push_cast
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    ring)
  simpa using key (some j)

/-- Rational independence rules out integer relations. -/
theorem eq_zero_of_sum_int_mul_eq_zero {ι : Type*} [Fintype ι] {c : ι → ℝ}
    (hc : LinearIndependent ℚ c) {m : ι → ℤ} (hm : ∑ j, (m j : ℝ) * c j = 0) : m = 0 := by
  rw [Fintype.linearIndependent_iff] at hc
  funext j
  have := hc (fun j ↦ (m j : ℚ)) (by simpa [Rat.smul_def] using hm) j
  simpa using this

section Erase

variable {M : ℕ}

/-- Extend an integer vector on the indices different from `j₀` by zero. -/
def extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (j : Fin M) : ℤ :=
  if h : j ≠ j₀ then m ⟨j, h⟩ else 0

/-- A sum against the extension by zero is the sum over the remaining indices. -/
theorem sum_extZero (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) (x : Fin M → ℝ) :
    ∑ j, (extZero j₀ m j : ℝ) * x j = ∑ j : {j // j ≠ j₀}, (m j : ℝ) * x j := by
  rw [← Fintype.sum_subtype_add_sum_subtype (fun j ↦ j ≠ j₀)]
  have h2 : ∑ j : {j // ¬ j ≠ j₀}, (extZero j₀ m j : ℝ) * x j = 0 := by
    refine Finset.sum_eq_zero fun j _ ↦ ?_
    simp [extZero, j.property]
  rw [h2, add_zero]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  simp [extZero, j.property]

/-- If the extension by zero vanishes, so does the vector. -/
theorem extZero_eq_zero_iff (j₀ : Fin M) (m : {j // j ≠ j₀} → ℤ) :
    extZero j₀ m = 0 → m = 0 := by
  intro h
  funext j
  have := congrFun h j.val
  simpa [extZero, j.property] using this

/-- After discarding one index, `1` and the numbers `t * c j` are rationally independent. -/
theorem exists_kroneckerIndependent_erase {c : Fin M → ℝ} (hc : LinearIndependent ℚ c)
    (hM : 0 < M) {t : ℝ} (ht : t ≠ 0) :
    ∃ j₀ : Fin M, KroneckerIndependent (fun j : {j // j ≠ j₀} ↦ t * c j) := by
  have rel : ∀ m : Fin M → ℤ, ∑ j, (m j : ℝ) * (t * c j) = 0 → m = 0 := by
    intro m hm
    apply eq_zero_of_sum_int_mul_eq_zero hc
    have : t * ∑ j, (m j : ℝ) * c j = 0 := by
      rw [Finset.mul_sum, ← hm]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    exact (mul_eq_zero.mp this).resolve_left ht
  by_cases hgood : KroneckerIndependent (fun j ↦ t * c j)
  · refine ⟨⟨0, hM⟩, fun m ⟨n, hn⟩ ↦ extZero_eq_zero_iff _ _ (hgood _ ⟨n, ?_⟩)⟩
    rw [sum_extZero]
    exact hn
  · simp only [KroneckerIndependent, not_forall] at hgood
    obtain ⟨k, ⟨n, hn⟩, hk⟩ := hgood
    obtain ⟨j₀, hj₀⟩ := Function.ne_iff.mp hk
    refine ⟨j₀, fun m ⟨n', hn'⟩ ↦ extZero_eq_zero_iff _ _ ?_⟩
    have hn'' : ∑ j, (extZero j₀ m j : ℝ) * (t * c j) = n' := by
      rw [sum_extZero (x := fun j ↦ t * c j)]
      exact hn'
    have hg := rel (fun j ↦ n' * k j - n * extZero j₀ m j) (by
      push_cast
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum, hn, hn'']
      ring)
    have h0 : (n' : ℤ) = 0 := by
      have := congrFun hg j₀
      simp only [extZero, ne_eq, not_true_eq_false, dite_false, mul_zero, sub_zero,
        Pi.zero_apply, mul_eq_zero] at this
      exact this.resolve_right hj₀
    subst h0
    exact rel _ (by simpa using hn'')

end Erase

/-- **Uniform approximation.** For rationally independent `c : Fin M → ℝ` with `M ≥ 1`, every
`ε > 0` and `T > 0`, one bound `K` works for all `t ∈ [T⁻¹, T]` and `s ∈ [0, T]`, at the cost
of discarding one index `j₀` (depending on `t` and `s`). -/
theorem exists_uniform_bound {M : ℕ} {c : Fin M → ℝ} (hc : LinearIndependent ℚ c) (hM : 0 < M)
    {ε T : ℝ} (hε : 0 < ε) (hT : 0 < T) :
    ∃ K : ℕ, ∀ t ∈ Icc T⁻¹ T, ∀ s ∈ Icc (0 : ℝ) T, ∃ k ≤ K, ∃ j₀ : Fin M,
      ∀ j, j ≠ j₀ → circNorm ((k * t - s) * c j) < ε := by
  let U : ℕ × Fin M → Set (ℝ × ℝ) := fun p ↦
    {x | ∀ j, j ≠ p.2 → circNorm ((p.1 * x.1 - x.2) * c j) < ε}
  have hU : ∀ p, IsOpen (U p) := by
    intro p
    simp only [U, Set.ofPred_forall]
    refine isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun _ ↦ ?_
    exact isOpen_lt (continuous_circNorm.comp (by fun_prop)) continuous_const
  have hcov : Icc T⁻¹ T ×ˢ Icc (0 : ℝ) T ⊆ ⋃ p, U p := by
    rintro ⟨t, s⟩ ⟨ht, -⟩
    have htpos : 0 < t := lt_of_lt_of_le (inv_pos.mpr hT) ht.1
    obtain ⟨j₀, hj₀⟩ := exists_kroneckerIndependent_erase hc hM htpos.ne'
    obtain ⟨m, -, hm⟩ := exists_ge_mem_of_isOpen hj₀
      (Metric.isOpen_ball (x := fun j : {j // j ≠ j₀} ↦ ((s * c j : ℝ) : UnitAddCircle))
        (ε := ε)) (Metric.nonempty_ball.mpr hε) 0
    refine mem_iUnion.mpr ⟨(m, j₀), fun j hj ↦ ?_⟩
    have hi := (dist_pi_lt_iff hε).mp (Metric.mem_ball.mp hm) ⟨j, hj⟩
    rw [dist_eq_norm, ← AddCircle.coe_sub] at hi
    simp only [circNorm]
    convert hi using 3
    ring
  obtain ⟨F, hF⟩ := (isCompact_Icc.prod isCompact_Icc).elim_finite_subcover U hU hcov
  refine ⟨F.sup Prod.fst, fun t ht s hs ↦ ?_⟩
  obtain ⟨p, hpF, hp⟩ := mem_iUnion₂.mp (hF (mk_mem_prod ht hs))
  exact ⟨p.1, Finset.le_sup (f := Prod.fst) hpF, p.2, hp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1487
