/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeAbs
public import Mathlib.Topology.ContinuousMap.Algebra

/-!
# Operators which are small on disjoint functions

Let T be a bounded operator on the space of continuous real functions on a compact space K, and for
a point x let |T|ₓ(f) be the supremum of T h (x) over |h| ≤ f. Suppose that ‖T hₙ‖ tends to 0 for
every bounded sequence of functions hₙ with pairwise disjoint supports. Then for every increasing
sequence Fₖ with values in [0, 1] the values |T|ₓ on the functions (Fₗ - Fₖ - 4b)⁺ are uniformly
small for l ≥ k and k large.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {K : Type} [TopologicalSpace K] [CompactSpace K]

/-- The functional f ↦ T f (x). -/
noncomputable def ev (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (x : K) : C(K, ℝ) →L[ℝ] ℝ :=
  (ContinuousMap.evalCLM ℝ x).comp T

omit [CompactSpace K] in
@[simp] theorem ev_apply (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (x : K) (f : C(K, ℝ)) : ev T x f = T f x :=
  rfl

theorem norm_ev_le (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) (x : K) : ‖ev T x‖ ≤ ‖T‖ :=
  ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun f =>
    ((T f).norm_coe_le_norm x).trans (T.le_opNorm f)

/-- The supports of the functions are pairwise disjoint. -/
def Disj (h : ℕ → C(K, ℝ)) : Prop := ∀ n m, n ≠ m → ∀ x, h n x = 0 ∨ h m x = 0

/-- The operator tends to 0 on bounded sequences with pairwise disjoint supports. -/
def SmallOnDisjoint (T : C(K, ℝ) →L[ℝ] C(K, ℝ)) : Prop :=
  ∀ h : ℕ → C(K, ℝ), (∀ n x, |h n x| ≤ 1) → Disj h →
    ∀ ε > 0, ∀ᶠ n in atTop, ∀ x, |T (h n) x| ≤ ε

variable {T : C(K, ℝ) →L[ℝ] C(K, ℝ)}

omit [CompactSpace K] in
theorem SmallOnDisjoint.mass (hT : SmallOnDisjoint T) {e : ℕ → C(K, ℝ)} (h0 : ∀ n x, 0 ≤ e n x)
    (h1 : ∀ n x, e n x ≤ 1) (hd : Disj e) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x, absVal (ev T x) (e n) ≤ ε := by
  have h2 (n : ℕ) : ∃ h : C(K, ℝ), (∀ x, |h x| ≤ e n x) ∧
      ((∀ x, |T h x| ≤ ε) → ∀ x, absVal (ev T x) (e n) ≤ ε) := by
    by_cases h : ∃ h : C(K, ℝ), (∀ x, |h x| ≤ e n x) ∧ ∃ x, ε < |T h x|
    · obtain ⟨h, h3, x, h4⟩ := h
      exact ⟨h, h3, fun h5 => absurd (h5 x) (not_le.mpr h4)⟩
    · push Not at h
      exact ⟨0, fun x => by simpa using h0 n x, fun _ x => absVal_le (h0 n) fun h' H =>
        (le_abs_self _).trans (h h' H x)⟩
  choose h h3 h4 using h2
  refine (hT h (fun n x => (h3 n x).trans (h1 n x)) (fun n m hnm x => ?_) ε hε).mono
    fun n hn => h4 n hn
  refine (hd n m hnm x).imp (fun h5 => ?_) fun h5 => ?_
  · exact abs_nonpos_iff.mp ((h3 n x).trans_eq h5)
  · exact abs_nonpos_iff.mp ((h3 m x).trans_eq h5)

theorem absVal_sum {φ : C(K, ℝ) →L[ℝ] ℝ} {ι : Type} (s : Finset ι) {e : ι → C(K, ℝ)}
    (h : ∀ i x, 0 ≤ e i x) : absVal φ (∑ i ∈ s, e i) = ∑ i ∈ s, absVal φ (e i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simpa using absVal_smul (φ := φ) (f := 0) (fun _ => le_rfl) (c := 0) le_rfl
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, absVal_add (h a) fun x => ?_, ih]
    rw [ContinuousMap.sum_apply]
    exact Finset.sum_nonneg fun i _ => h i x

/-- The part of the difference of two functions above a threshold. -/
def gap (b : ℝ) (F F' : C(K, ℝ)) : C(K, ℝ) := ⟨fun x => max (F' x - F x - b) 0, by fun_prop⟩

omit [CompactSpace K] in
theorem gap_nonneg (b : ℝ) (F F' : C(K, ℝ)) (x : K) : 0 ≤ gap b F F' x := le_max_right _ _

omit [CompactSpace K] in
theorem le_gap (b : ℝ) (F F' : C(K, ℝ)) (x : K) : F' x ≤ F x + (gap b F F' x + b) := by
  have : F' x - F x - b ≤ gap b F F' x := le_max_left _ _
  linarith

/-- The increments of an increasing sequence are eventually small. -/
theorem SmallOnDisjoint.exists_gap (hT : SmallOnDisjoint T) {F : ℕ → C(K, ℝ)}
    (h0 : ∀ n x, 0 ≤ F n x) (h1 : ∀ n x, F n x ≤ 1) (hF : ∀ n x, F n x ≤ F (n + 1) x) {b ε : ℝ}
    (hb : 0 < b) (hε : 0 < ε) :
    ∃ k, ∀ l ≥ k, ∀ x, absVal (ev T x) (gap (4 * b) (F k) (F l)) ≤ ε := by
  by_contra! H
  choose l hl y hy using H
  let k : ℕ → ℕ := fun i => Nat.rec 0 (fun _ k => l k) i
  have hk (i : ℕ) : k (i + 1) = l (k i) := rfl
  have hF' (x : K) : Monotone fun n => F n x := monotone_nat_of_le_succ fun n => hF n x
  have hkm : Monotone k := monotone_nat_of_le_succ fun i => (hl (k i)).le
  let e (q i : ℕ) : C(K, ℝ) :=
    ⟨fun x => max 0 (min (F (k (i + 1)) x - (q + 1) * b) (q * b - F (k i) x)), by fun_prop⟩
  have he (q i : ℕ) (x : K) (h : e q i x ≠ 0) :
      (q + 1) * b < F (k (i + 1)) x ∧ F (k i) x < q * b := by
    by_contra h2
    refine h (max_eq_left ?_)
    rw [not_and_or, not_lt, not_lt] at h2
    rcases h2 with h2 | h2
    · exact (min_le_left _ _).trans (by linarith)
    · exact (min_le_right _ _).trans (by linarith)
  have hed (q : ℕ) : Disj (e q) := by
    have key (i j : ℕ) (hij : i < j) (x : K) : e q i x = 0 ∨ e q j x = 0 := by
      by_contra! h
      have h2 := (he q i x h.1).1
      have h3 := (he q j x h.2).2
      have h4 : F (k (i + 1)) x ≤ F (k j) x := hF' x (hkm hij)
      linarith
    intro i j hij x
    rcases hij.lt_or_gt with h | h
    · exact key i j h x
    · exact (key j i h x).symm
  have he0 (q i : ℕ) (x : K) : 0 ≤ e q i x := le_max_left _ _
  have he1 (q i : ℕ) (x : K) : e q i x ≤ 1 := by
    refine max_le zero_le_one ((min_le_left _ _).trans ?_)
    have := h1 (k (i + 1)) x
    have : 0 ≤ (q + 1) * b := by positivity
    linarith
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / b + 2)
  have hN' : 1 + 2 * b < N * b := by
    have := mul_lt_mul_of_pos_right hN hb
    rwa [add_mul, one_div_mul_cancel hb.ne'] at this
  have hpos : 0 < ε * b / (N + 1) := by positivity
  have h2 : ∀ᶠ i in atTop, ∀ q ∈ Finset.range N, ∀ x,
      absVal (ev T x) (e q i) ≤ ε * b / (N + 1) :=
    (Finset.eventually_all _).mpr fun q _ => hT.mass (he0 q) (he1 q) (hed q) hpos
  obtain ⟨i, hi⟩ := h2.exists
  have h3 (x : K) : gap (4 * b) (F (k i)) (F (l (k i))) x ≤
      (b⁻¹ • ∑ q ∈ Finset.range N, e q i) x := by
    rw [ContinuousMap.smul_apply, ContinuousMap.sum_apply, smul_eq_mul]
    have h4 : 0 ≤ ∑ q ∈ Finset.range N, e q i x := Finset.sum_nonneg fun q _ => he0 q i x
    by_cases h5 : F (l (k i)) x - F (k i) x - 4 * b ≤ 0
    · exact (max_eq_right h5).trans_le (by positivity)
    · push Not at h5
      have h6 := h0 (k i) x
      have h7 := h1 (l (k i)) x
      obtain ⟨q, h8, h9⟩ : ∃ q : ℕ, F (k i) x + b ≤ q * b ∧ q * b < F (k i) x + 2 * b := by
        refine ⟨⌈(F (k i) x + b) / b⌉₊, ?_, ?_⟩
        · exact (div_le_iff₀ hb).mp (Nat.le_ceil _)
        · have := Nat.ceil_lt_add_one (a := (F (k i) x + b) / b) (by positivity)
          have := mul_lt_mul_of_pos_right this hb
          rw [add_mul, div_mul_cancel₀ _ hb.ne'] at this
          linarith
      have h10 : q ∈ Finset.range N := by
        rw [Finset.mem_range]
        have : (q : ℝ) * b < N * b := by linarith
        exact_mod_cast lt_of_mul_lt_mul_right this hb.le
      have h11 : b ≤ e q i x := by
        refine le_max_of_le_right (le_min ?_ (by linarith))
        rw [hk]
        linarith
      have h12 : b ≤ ∑ q ∈ Finset.range N, e q i x :=
        h11.trans (Finset.single_le_sum (f := fun q => e q i x) (fun q _ => he0 q i x) h10)
      calc gap (4 * b) (F (k i)) (F (l (k i))) x ≤ 1 := max_le (by linarith) zero_le_one
        _ = b⁻¹ * b := (inv_mul_cancel₀ hb.ne').symm
        _ ≤ _ := mul_le_mul_of_nonneg_left h12 (by positivity)
  refine absurd (hy (k i)) (not_lt.mpr ?_)
  refine (absVal_mono (gap_nonneg _ _ _) h3).trans ?_
  rw [absVal_smul (fun x => ?_) (by positivity), absVal_sum _ fun q x => he0 q i x]
  · rw [inv_mul_le_iff₀ hb]
    refine (Finset.sum_le_sum fun q hq => hi q hq _).trans ?_
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_div_assoc',
      div_le_iff₀ (by positivity)]
    nlinarith [mul_pos hε hb]
  · rw [ContinuousMap.sum_apply]
    exact Finset.sum_nonneg fun q _ => he0 q i x

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
