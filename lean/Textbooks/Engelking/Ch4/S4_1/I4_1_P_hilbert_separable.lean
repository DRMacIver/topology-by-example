import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

/-- The element of `H` whose `n`-th coordinate is the rational `g n`. Its support is finite. -/
private noncomputable def ratSeq (g : ℕ →₀ ℚ) : HilbertSpace :=
  ⟨fun n => ((g n : ℚ) : ℝ), by
    refine memℓp_gen ?_
    refine summable_of_ne_finset_zero (s := g.support) ?_
    intro n hn
    have h0 : g n = 0 := Finsupp.notMem_support_iff.mp hn
    simp [h0]⟩

/-- For `w ∈ H`, the squares of its coordinates are summable with sum `‖w‖²`. -/
private lemma hasSum_sq_norm (w : HilbertSpace) :
    HasSum (fun n => ‖w n‖ ^ 2) (‖w‖ ^ 2) := by
  have h : HasSum (fun n => ‖w n‖ ^ (2 : ENNReal).toReal) (‖w‖ ^ (2 : ENNReal).toReal) :=
    lp.hasSum_norm (by norm_num) w
  simpa [Real.rpow_two] using h

/-- Engelking 4.1.P.hilbert-separable. The Hilbert space `H` is separable: it has a dense
countable subset. -/
theorem hilbertSpace_separable : Separable HilbertSpace := by
  refine separable_iff.2 ?_
  refine ⟨Set.range ratSeq, Set.countable_range ratSeq, ?_⟩
  intro x
  rw [Metric.mem_closure_iff]
  intro ε hε
  -- Tail of the squared coordinates of `x` is small beyond some index `N`.
  have htail := tendsto_sum_nat_add (fun n => ‖x n‖ ^ 2)
  obtain ⟨N, hN⟩ :=
    (htail.eventually (gt_mem_nhds (show (0 : ℝ) < ε ^ 2 / 2 by positivity))).exists
  have hT : ∑' i, ‖x (i + N)‖ ^ 2 < ε ^ 2 / 2 := hN
  -- Round the first `N` coordinates to rationals within `η`.
  set η : ℝ := ε / (2 * ((N : ℝ) + 1)) with hη_def
  have hηpos : 0 < η := by positivity
  have hηN : η * ((N : ℝ) + 1) = ε / 2 := by
    rw [hη_def]; field_simp
  have hη_le : η ≤ ε / 2 := by nlinarith
  have hc : ∀ n : ℕ, ∃ q : ℚ, |x n - (q : ℝ)| < η := by
    intro n
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x n - η < x n + η by linarith)
    exact ⟨q, abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩⟩
  choose c hc using hc
  have hgex : ∃ g : ℕ →₀ ℚ, (∀ i, i < N → g i = c i) ∧ (∀ i, N ≤ i → g i = 0) := by
    refine ⟨∑ m ∈ Finset.range N, Finsupp.single m (c m), ?_, ?_⟩
    · intro i hi
      simp [Finset.sum_apply', Finsupp.single_apply, hi]
    · intro i hi
      rw [Finset.sum_apply']
      apply Finset.sum_eq_zero
      intro m hm
      have hm' := Finset.mem_range.1 hm
      rw [Finsupp.single_apply]
      split_ifs with h
      · omega
      · rfl
  obtain ⟨g, hg1, hg2⟩ := hgex
  refine ⟨ratSeq g, ⟨g, rfl⟩, ?_⟩
  rw [dist_eq_norm]
  set w : HilbertSpace := x - ratSeq g with hw_def
  have hcoord : ∀ i, w i = x i - ((g i : ℚ) : ℝ) := fun i => rfl
  have hs := hasSum_sq_norm w
  have hsplit : ∑ i ∈ Finset.range N, ‖w i‖ ^ 2 + ∑' i, ‖w (i + N)‖ ^ 2 = ‖w‖ ^ 2 :=
    (Summable.sum_add_tsum_nat_add N hs.summable).trans hs.tsum_eq
  -- The first `N` coordinates contribute at most `N η²`.
  have h1 : ∑ i ∈ Finset.range N, ‖w i‖ ^ 2 ≤ ∑ i ∈ Finset.range N, η ^ 2 := by
    apply Finset.sum_le_sum
    intro i hi
    have hi' := Finset.mem_range.1 hi
    have e : w i = x i - (c i : ℝ) := by rw [hcoord i, hg1 i hi']
    rw [e, Real.norm_eq_abs]
    have := hc i
    nlinarith [abs_nonneg (x i - (c i : ℝ))]
  -- Beyond `N` the rounding is zero, so the tail is the tail of `x`.
  have h2 : ∑' i, ‖w (i + N)‖ ^ 2 = ∑' i, ‖x (i + N)‖ ^ 2 := by
    apply tsum_congr
    intro i
    rw [hcoord (i + N), hg2 (i + N) (by omega)]
    simp
  have hN_η : (N : ℝ) * η ^ 2 ≤ ε ^ 2 / 4 := by
    have A : (N : ℝ) * η ^ 2 ≤ ((N : ℝ) + 1) * η ^ 2 := by nlinarith [sq_nonneg η]
    have B : ((N : ℝ) + 1) * η ^ 2 = η * (ε / 2) := by rw [← hηN]; ring
    have C : η * (ε / 2) ≤ (ε / 2) * (ε / 2) := mul_le_mul_of_nonneg_right hη_le (by positivity)
    nlinarith
  have hsum_η : ∑ i ∈ Finset.range N, η ^ 2 = (N : ℝ) * η ^ 2 := by simp
  have hfin : ‖w‖ ^ 2 < ε ^ 2 := by
    have hε2 : 0 < ε ^ 2 := by positivity
    rw [hsum_η] at h1
    linarith [hsplit, h2, h1, hN_η, hT]
  nlinarith [norm_nonneg w]

end Engelking
