/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Spaces.BucketHandle
public import Mathlib.Analysis.Real.Cardinality

/-!
# Periodic and non-wandering points of the full tent map

Problem TBE-OP-3330 records the question printed as Problem 13 on p. 324 of *Open Problems in
Topology II* (E. Pearl, ed., Elsevier, 2007; Chapter 35, "Open problems on dendroids"),
which is Question 4.7 of J. J. Charatonik and A. Illanes, "Mappings on dendrites", Topology
Appl. 144 (2004): is it true that for every tree `X` and every continuous map `f : X → X` the set
`P(f)` of periodic points and the set `Ω(f)` of non-wandering points have the same cardinality?

As printed in the problem book, the question is answered negatively by a standard example of
one-dimensional dynamics, the full tent map `T x = min (2 x) (2 - 2 x)` on the arc `[0, 1]`
(the map `BucketHandle.tent` of the bucket-handle file). The argument below is a short one of
our own; no published source stating this answer to this question was found, and it is not
claimed as new. The original paper was not read, so whether the printed question omits a
hypothesis of the original question is unknown.

* Every periodic point of `T` is rational: by induction, `T^[n] x = s * 2 ^ n * x + 2 * k` for
  some `s = ± 1` and some integer `k`, so `T^[n] x = x` with `n > 0` forces
  `(1 - s * 2 ^ n) * x = 2 * k` with a nonzero integer coefficient. Hence `P(T)` is countable.
* Every point is non-wandering: for each `n` and each dyadic interval
  `[j / 2 ^ n, (j + 1) / 2 ^ n] ⊆ [0, 1]`, the map `T^[n]` sends that interval onto `[0, 1]`.
  A neighbourhood of `x` contains such an interval around `x`, hence a point mapped to `x`.
  So `Ω(T) = [0, 1]`, which has cardinality `𝔠 > ℵ₀`.

The arc `[0, 1]` is a finite tree in the sense of the catalogue statement: a dendrite whose
endpoints lie in `{0, 1}`.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp3330.disproved`: the negation of
  `Opit2Ch18To37.CharatonikIllanesTreeMapPeriodicCardEqualsNonwanderingCard`.

## References

* E. Pearl (ed.), *Open Problems in Topology II*, Elsevier, 2007, p. 324, Problem 13, with the
  definitions of periodic and non-wandering points on pp. 323–324 (read directly).
* J. J. Charatonik and A. Illanes, "Mappings on dendrites", Topology Appl. 144 (2004),
  Question 4.7 (not read directly; known through the OPIT II chapter).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Function Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3330

/-- The full tent map on the real line, `t y = min (2 y) (2 - 2 y)`. -/
def tent (y : ℝ) : ℝ := min (2 * y) (2 - 2 * y)

/-- The full tent map on the unit interval, `BucketHandle.tent` from the bucket-handle file. -/
abbrev tentI : unitInterval → unitInterval := BucketHandle.tent

/-- Iterates of `tentI` are computed by iterates of `tent`. -/
theorem coe_iterate_tentI (n : ℕ) (x : I) : ((tentI^[n] x : I) : ℝ) = tent^[n] (x : ℝ) := by
  have h : Semiconj (Subtype.val : I → ℝ) tentI tent := fun _ ↦ rfl
  exact h.iterate_right n x

/-- Iterates of the tent map are affine with slope `± 2 ^ n` and an even intercept. -/
theorem tent_iterate_form (n : ℕ) (y : ℝ) :
    ∃ s k : ℤ, (s = 1 ∨ s = -1) ∧ tent^[n] y = s * 2 ^ n * y + 2 * k := by
  induction n with
  | zero => exact ⟨1, 0, Or.inl rfl, by simp⟩
  | succ n ih =>
    obtain ⟨s, k, hs, h⟩ := ih
    rw [iterate_succ_apply', h]
    rcases min_choice (2 * (s * 2 ^ n * y + 2 * k)) (2 - 2 * (s * 2 ^ n * y + 2 * k))
      with h' | h'
    · refine ⟨s, 2 * k, hs, ?_⟩
      rw [tent, h']
      push_cast
      ring
    · refine ⟨-s, 1 - 2 * k, by omega, ?_⟩
      rw [tent, h']
      push_cast
      ring

/-- Every periodic point of the tent map is rational. -/
theorem rational_of_periodic {n : ℕ} (hn : 0 < n) {x : ℝ} (hx : tent^[n] x = x) :
    x ∈ range ((↑) : ℚ → ℝ) := by
  obtain ⟨s, k, hs, h⟩ := tent_iterate_form n x
  have hpow : (2 : ℤ) ^ 1 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) hn
  have hd : (1 - s * 2 ^ n : ℤ) ≠ 0 := by
    rcases hs with rfl | rfl <;> · norm_num at hpow ⊢; omega
  have hdR : ((1 - s * 2 ^ n : ℤ) : ℝ) ≠ 0 := by exact_mod_cast hd
  refine ⟨(2 * k : ℚ) / (1 - s * 2 ^ n : ℤ), ?_⟩
  push_cast at hdR ⊢
  rw [div_eq_iff hdR]
  linarith

/-- The periodic points of the tent map on the unit interval form a countable set. -/
theorem countable_periodic :
    {x : I | ∃ n : ℕ, 0 < n ∧ tentI^[n] x = x}.Countable := by
  refine ((countable_range ((↑) : ℚ → ℝ)).preimage Subtype.val_injective).mono ?_
  rintro x ⟨n, hn, hx⟩
  have hx' : tent^[n] (x : ℝ) = x := by rw [← coe_iterate_tentI, hx]
  exact rational_of_periodic hn hx'

/-- The `n`-th iterate of the tent map sends each dyadic interval of length `2⁻ⁿ` inside
`[0, 1]` onto `[0, 1]`. The interval is written as `j ≤ 2 ^ n * y ≤ j + 1`. -/
theorem tent_iterate_surj (n : ℕ) : ∀ j : ℕ, j < 2 ^ n → ∀ z : ℝ, 0 ≤ z → z ≤ 1 →
    ∃ y : ℝ, (j : ℝ) ≤ 2 ^ n * y ∧ 2 ^ n * y ≤ j + 1 ∧ tent^[n] y = z := by
  induction n with
  | zero =>
    intro j hj z hz0 hz1
    obtain rfl : j = 0 := by simpa using hj
    exact ⟨z, by simpa using hz0, by simpa using hz1, rfl⟩
  | succ n ih =>
    intro j hj z hz0 hz1
    have hc : (0 : ℝ) < 2 ^ n := by positivity
    have hpow : (2 : ℕ) ^ (n + 1) = 2 * 2 ^ n := by ring
    by_cases hjn : j < 2 ^ n
    · obtain ⟨y', h1, h2, hy'⟩ := ih j hjn z hz0 hz1
      have hj1 : (j : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hjn
      have hy1 : y' ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
      refine ⟨y' / 2, ?_, ?_, ?_⟩
      · rw [pow_succ]; linarith
      · rw [pow_succ]; linarith
      · rw [iterate_succ_apply, tent, min_eq_left (by linarith)]
        rwa [show 2 * (y' / 2) = y' by ring]
    · set j' := 2 ^ (n + 1) - 1 - j with hj'def
      have hj'lt : j' < 2 ^ n := by omega
      have hj'eq : j' + j + 1 = 2 ^ (n + 1) := by omega
      have hj'R : (j' : ℝ) + j + 1 = 2 * 2 ^ n := by
        rw [← pow_succ']; exact_mod_cast hj'eq
      obtain ⟨y', h1, h2, hy'⟩ := ih j' hj'lt z hz0 hz1
      have hj1 : (j' : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hj'lt
      have hy1 : y' ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
      refine ⟨1 - y' / 2, ?_, ?_, ?_⟩
      · rw [pow_succ]; linarith
      · rw [pow_succ]; linarith
      · rw [iterate_succ_apply, tent, min_eq_right (by linarith)]
        rwa [show 2 - 2 * (1 - y' / 2) = y' by ring]

/-- Every point of the unit interval is non-wandering for the tent map. -/
theorem nonwandering_eq_univ :
    {x : I | ∀ U : Set I, IsOpen U → x ∈ U → ∃ y ∈ U, ∃ n : ℕ, 0 < n ∧ tentI^[n] y ∈ U} =
      Set.univ := by
  refine Set.eq_univ_of_forall fun x ↦ ?_
  intro U hU hxU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU x hxU
  obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  set n := m + 1
  have hc : (0 : ℝ) < 2 ^ n := by positivity
  have he : (2 : ℝ) ^ n * (1 / 2) ^ n = 1 := by rw [← mul_pow]; norm_num
  have hen : (1 / 2 : ℝ) ^ n < ε :=
    lt_of_le_of_lt (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ m)) hm
  obtain ⟨hx0, hx1⟩ := x.property
  -- a dyadic interval of level `n` containing `x`
  obtain ⟨j, hjlt, hj1, hj2⟩ : ∃ j : ℕ, j < 2 ^ n ∧ (j : ℝ) ≤ 2 ^ n * x ∧
      2 ^ n * (x : ℝ) ≤ j + 1 := by
    have hcx : 0 ≤ (2 : ℝ) ^ n * x := by positivity
    by_cases hfl : ⌊(2 : ℝ) ^ n * x⌋₊ < 2 ^ n
    · exact ⟨_, hfl, Nat.floor_le hcx, (Nat.lt_floor_add_one _).le⟩
    · refine ⟨2 ^ n - 1, by have := Nat.one_le_two_pow (n := n); omega, ?_, ?_⟩
      · have h1 : (2 : ℕ) ^ n ≤ ⌊(2 : ℝ) ^ n * x⌋₊ := not_lt.mp hfl
        have h2 : ((2 ^ n - 1 : ℕ) : ℝ) ≤ ((2 ^ n : ℕ) : ℝ) := by exact_mod_cast Nat.sub_le _ _
        have h3 := (Nat.le_floor_iff hcx).mp h1
        push_cast at h2 h3
        linarith
      · have h4 : ((2 ^ n - 1 : ℕ) : ℝ) = 2 ^ n - 1 := by
          rw [Nat.cast_sub Nat.one_le_two_pow]; push_cast; ring
        rw [h4]
        nlinarith
  obtain ⟨y, hy1, hy2, hy⟩ := tent_iterate_surj n j hjlt x hx0 hx1
  have hjn : (j : ℝ) + 1 ≤ 2 ^ n := by exact_mod_cast hjlt
  have hy0 : 0 ≤ y := by
    by_contra h
    nlinarith [not_le.mp h, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have hy1' : y ≤ 1 := le_of_mul_le_mul_left (by linarith) hc
  have hdist : |y - x| < ε := by
    have hu : y - x ≤ (1 / 2) ^ n := le_of_mul_le_mul_left (by linarith) hc
    have hl : x - y ≤ (1 / 2) ^ n := le_of_mul_le_mul_left (by linarith) hc
    exact lt_of_le_of_lt (abs_sub_le_iff.mpr ⟨hu, hl⟩) hen
  refine ⟨⟨y, hy0, hy1'⟩, hball ?_, n, Nat.succ_pos m, ?_⟩
  · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact hdist
  · have : tentI^[n] ⟨y, hy0, hy1'⟩ = x := Subtype.ext (by rw [coe_iterate_tentI]; exact hy)
    rw [this]
    exact hxU

/-- The unit interval is a finite tree: a dendrite with at most two endpoints. -/
theorem isFiniteTreeSpace_unitInterval : Opit2Ch18To37.IsFiniteTreeSpace I := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
    (hS.ordConnected.inter hT.ordConnected).isPreconnected
  refine ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance,
    hI.noSimpleClosedCurve⟩, ?_⟩
  refine (toFinite ({0, 1} : Set I)).subset fun p hp ↦ ?_
  rcases hp id Topology.IsEmbedding.id p rfl with h | h <;> simp [h]

/-- The question printed as OPIT II p. 324 Problem 13 (Charatonik–Illanes Question 4.7) has a
negative answer: for the full tent map on `[0, 1]` the periodic points form a countable set,
while every point is non-wandering. -/
theorem disproved : ¬ Opit2Ch18To37.CharatonikIllanesTreeMapPeriodicCardEqualsNonwanderingCard := by
  intro h
  have hcard := h I tentI isFiniteTreeSpace_unitInterval BucketHandle.tent.continuous
  rw [nonwandering_eq_univ, mk_univ, mk_Icc_real (by norm_num : (0 : ℝ) < 1)] at hcard
  have hle : #({x : I | ∃ n : ℕ, 0 < n ∧ tentI^[n] x = x} : Set I) ≤ ℵ₀ :=
    mk_le_aleph0_iff.mpr countable_periodic.to_subtype
  exact absurd (hcard ▸ hle) (not_le.mpr aleph0_lt_continuum)

end TopologyByExample.OpenProblems.Solutions.TbeOp3330
