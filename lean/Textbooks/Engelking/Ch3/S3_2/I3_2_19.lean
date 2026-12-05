import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_18
open Set Topology
namespace Engelking

universe u

/-- The recursively defined polynomials `w_i` of the book: `w_0 = 0` (this is the book's `w_1`)
and `w_{i+1} = w_i + (1/2) (X - w_i^2)`. -/
private noncomputable def wSeq : ℕ → Polynomial ℝ
  | 0 => 0
  | i + 1 => wSeq i + Polynomial.C (1 / 2 : ℝ) * (Polynomial.X - wSeq i ^ 2)

private lemma wSeq_eval_zero (t : ℝ) : (wSeq 0).eval t = 0 := by
  simp [wSeq]

private lemma wSeq_eval_succ (i : ℕ) (t : ℝ) :
    (wSeq (i + 1)).eval t = (wSeq i).eval t + (t - ((wSeq i).eval t) ^ 2) / 2 := by
  simp only [wSeq, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_pow]
  ring

/-- Induction for `0 ≤ w_i(t) ≤ √t` on `[0, 1]`. -/
private lemma wSeq_bounds (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (i : ℕ) :
    0 ≤ (wSeq i).eval t ∧ (wSeq i).eval t ≤ Real.sqrt t := by
  induction i with
  | zero => simp [wSeq_eval_zero, Real.sqrt_nonneg]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    rw [wSeq_eval_succ]
    have hs : Real.sqrt t ^ 2 = t := Real.sq_sqrt ht0
    have hs0 : 0 ≤ Real.sqrt t := Real.sqrt_nonneg t
    have hs1 : Real.sqrt t ≤ 1 := by nlinarith
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.2 h1) (add_nonneg h0 hs0)]
    · nlinarith [mul_nonneg (sub_nonneg.2 h1)
        (show (0 : ℝ) ≤ 2 - (Real.sqrt t + (wSeq n).eval t) by linarith)]

/-- The sequence `w_i` is pointwise nondecreasing on `[0, 1]`. -/
private lemma wSeq_mono (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (i : ℕ) :
    (wSeq i).eval t ≤ (wSeq (i + 1)).eval t := by
  obtain ⟨h0, h1⟩ := wSeq_bounds t ht0 ht1 i
  have hs : Real.sqrt t ^ 2 = t := Real.sq_sqrt ht0
  rw [wSeq_eval_succ]
  nlinarith [mul_nonneg (sub_nonneg.2 h1) (add_nonneg h0 (Real.sqrt_nonneg t))]

/-- For `t ∈ [0, 1]` the sequence `w_i(t)` converges to `√t`. -/
private lemma wSeq_tendsto (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Filter.Tendsto (fun i => (wSeq i).eval t) Filter.atTop (𝓝 (Real.sqrt t)) := by
  have hmono : Monotone (fun i => (wSeq i).eval t) :=
    monotone_nat_of_le_succ (wSeq_mono t ht0 ht1)
  have hbdd : BddAbove (Set.range fun i => (wSeq i).eval t) :=
    ⟨Real.sqrt t, by rintro _ ⟨i, rfl⟩; exact (wSeq_bounds t ht0 ht1 i).2⟩
  obtain ⟨L, hL⟩ : ∃ L, Filter.Tendsto (fun i => (wSeq i).eval t) Filter.atTop (𝓝 L) :=
    ⟨_, tendsto_atTop_ciSup hmono hbdd⟩
  have hL0 : 0 ≤ L :=
    ge_of_tendsto hL (Filter.Eventually.of_forall fun i => (wSeq_bounds t ht0 ht1 i).1)
  have hsucc : Filter.Tendsto (fun i => (wSeq (i + 1)).eval t) Filter.atTop (𝓝 L) :=
    (Filter.tendsto_add_atTop_iff_nat 1).2 hL
  have hfun : (fun i => (wSeq (i + 1)).eval t) =
      fun i => (wSeq i).eval t + (t - ((wSeq i).eval t) ^ 2) / 2 :=
    funext fun i => wSeq_eval_succ i t
  have h2 : Filter.Tendsto (fun i => (wSeq (i + 1)).eval t) Filter.atTop
      (𝓝 (L + (t - L ^ 2) / 2)) := by
    rw [hfun]
    exact hL.add ((tendsto_const_nhds.sub (hL.pow 2)).div_const 2)
  have hLeq : L = L + (t - L ^ 2) / 2 := tendsto_nhds_unique hsucc h2
  have hsq : L ^ 2 = t := by linarith
  have hsqrt : Real.sqrt t = L := by
    rw [← hsq, Real.sqrt_sq hL0]
  rw [hsqrt]
  exact hL

/-- Engelking 3.2.19. There is a sequence of real polynomials, indexed by the natural numbers,
whose evaluations on the closed unit interval `I` converge uniformly to the square-root function
`t ↦ √t` on `I`. -/
theorem exists_polynomial_seq_isUniformLimit_sqrt_on_unitInterval :
    ∃ w : ℕ → Polynomial ℝ,
      IsUniformLimit (fun i (t : unitInterval) => (w i).eval (t : ℝ))
        (fun t : unitInterval => Real.sqrt (t : ℝ)) := by
  refine ⟨wSeq, ?_⟩
  refine isUniformLimit_of_monotone_of_tendsto_of_isCompactSpace (X := unitInterval)
    ⟨inferInstance, inferInstance⟩
    (fun i (t : unitInterval) => (wSeq i).eval (t : ℝ)) ?_ ?_ (fun t : unitInterval => Real.sqrt (t : ℝ))
    (Real.continuous_sqrt.comp continuous_subtype_val) ?_
  · intro i
    exact (Polynomial.continuous _).comp continuous_subtype_val
  · intro i x
    exact wSeq_mono x.1 x.2.1 x.2.2 i
  · intro x
    exact wSeq_tendsto x.1 x.2.1 x.2.2

end Engelking
