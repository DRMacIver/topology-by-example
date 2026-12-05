import Engelking.Glossary.Ch6
import Engelking.Ch4.S4_1.I4_1_7
open Set Topology
namespace Engelking

-- A coordinate of `z - w` is bounded by the Hilbert distance of `z` and `w`.
private lemma coord_abs_le_dist (z w : HilbertSpace) (i : ℕ) : |z i - w i| ≤ dist z w := by
  rw [hilbert_dist_eq, ← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt ((summable_hilbert_sq_sub z w).le_tsum i (fun j _ => sq_nonneg _))

-- A real sequence whose squares are summable is square-summable.
private lemma memℓp_two_of_summable {f : ℕ → ℝ} (hf : Summable fun i => f i ^ 2) :
    Memℓp f 2 := by
  apply memℓp_gen
  simpa [Real.rpow_two, Real.norm_eq_abs, sq_abs] using hf

-- The first `n` coordinates of a rational sequence `s`, all other coordinates zero.
private noncomputable def trFun (n : ℕ) (s : ℕ → ℚ) : ℕ → ℝ :=
  fun i => if i < n then ((s i : ℚ) : ℝ) else 0

private lemma trFun_summable (n : ℕ) (s : ℕ → ℚ) : Summable fun i => trFun n s i ^ 2 := by
  refine summable_of_ne_finset_zero (s := Finset.range n) (fun i hi => ?_)
  have : ¬ i < n := fun h => hi (Finset.mem_range.2 h)
  simp [trFun, this]

private noncomputable def tr (n : ℕ) (s : ℕ → ℚ) : HilbertSpace :=
  ⟨trFun n s, memℓp_two_of_summable (trFun_summable n s)⟩

private lemma tr_apply (n : ℕ) (s : ℕ → ℚ) (i : ℕ) :
    tr n s i = if i < n then ((s i : ℚ) : ℝ) else 0 := rfl

private lemma tr_mem (n : ℕ) (s : ℕ → ℚ) : tr n s ∈ example619Set := by
  show ∀ i, ∃ q : ℚ, tr n s i = q
  intro i
  by_cases h : i < n
  · exact ⟨s i, by simp [tr_apply, h]⟩
  · exact ⟨0, by simp [tr_apply, h]⟩

private noncomputable def ptX (n : ℕ) (s : ℕ → ℚ) : ↥example619Set := ⟨tr n s, tr_mem n s⟩

private lemma tr_zero (s : ℕ → ℚ) : tr 0 s = 0 := by
  apply lp.ext
  funext i
  simp [tr_apply]

private lemma tr_succ_of_zero (s : ℕ → ℚ) (n : ℕ) (h : s n = 0) : tr (n + 1) s = tr n s := by
  apply lp.ext
  funext i
  by_cases hi : i < n
  · simp [tr_apply, hi, Nat.lt_succ_of_lt hi]
  · by_cases hin : i = n
    · simp [tr_apply, hin, h]
    · have h2 : ¬ i < n + 1 := by omega
      simp [tr_apply, hi, h2]

-- A point `x` of `example619Set` at distance at least one from the origin on coordinate `i`
-- cannot lie in the open unit ball about the origin.
private lemma abs_coord_lt_one (x₀ z : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (hz : z ∈ Metric.ball x₀ 1) (i : ℕ) : |(z : HilbertSpace) i| < 1 := by
  have h1 := coord_abs_le_dist (z : HilbertSpace) (x₀ : HilbertSpace) i
  have h2 : dist (z : HilbertSpace) (x₀ : HilbertSpace) < 1 := by
    rw [← Subtype.dist_eq]
    exact Metric.mem_ball.1 hz
  rw [hx₀] at h1 h2
  simp only [lp.coeFn_zero, Pi.zero_apply, sub_zero] at h1
  exact lt_of_le_of_lt h1 h2

-- The step predicates of the book's construction. `Gset U n s q` says that the point whose
-- first `n + 1` coordinates are those of `s`, with coordinate `n` replaced by `q / (n+1)`, lies in `U`.
-- `Wstep U n s k` says that `k` is a good index for the next coordinate.
private abbrev Gset (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) (q : ℚ) : Prop :=
  ptX (n + 1) (Function.update s n (q / ((n : ℚ) + 1))) ∈ U

private abbrev Wstep (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) (k : ℕ) : Prop :=
  Gset U n s (k : ℚ) ∧ ¬ Gset U n s ((k : ℚ) + 1)

open Classical in
private noncomputable def stepCoord (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) : ℚ :=
  if h : ∃ k : ℕ, Wstep U n s k then ((Classical.choose h : ℕ) : ℚ) / ((n : ℚ) + 1) else 0

private noncomputable def seqP (U : Set ↥example619Set) : ℕ → ℕ → ℚ
  | 0 => fun _ => 0
  | n + 1 => Function.update (seqP U n) n (stepCoord U n (seqP U n))

private lemma seqP_support (U : Set ↥example619Set) : ∀ n i, n ≤ i → seqP U n i = 0 := by
  intro n
  induction n with
  | zero => intro i _; rfl
  | succ n ih =>
    intro i hi
    show Function.update (seqP U n) n (stepCoord U n (seqP U n)) i = 0
    rw [Function.update_of_ne (show i ≠ n by omega), ih i (by omega)]

private lemma seqP_coh (U : Set ↥example619Set) (k m i : ℕ) (hi : i < k) (hkm : k ≤ m) :
    seqP U m i = seqP U k i := by
  induction hkm with
  | refl => rfl
  | @step m h ih =>
    have hne : i ≠ m := Nat.ne_of_lt (lt_of_lt_of_le hi h)
    show Function.update (seqP U m) m (stepCoord U m (seqP U m)) i = seqP U k i
    rw [Function.update_of_ne hne, ih]

private noncomputable def aSeq (U : Set ↥example619Set) (i : ℕ) : ℚ := seqP U (i + 1) i

private lemma seqP_eq_aSeq (U : Set ↥example619Set) {i m : ℕ} (h : i < m) :
    seqP U m i = aSeq U i :=
  seqP_coh U (i + 1) m i (Nat.lt_succ_self i) h

-- Some index `k` is good, provided the current point lies in `U`: the least `j` at which the
-- point leaves `U` gives the witness.
private lemma exists_wstep (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ) (s : ℕ → ℚ)
    (hs : ∀ i, n ≤ i → s i = 0) (hin : ptX n s ∈ U) : ∃ k : ℕ, Wstep U n s k := by
  classical
  have hG0 : Gset U n s ((0 : ℕ) : ℚ) := by
    show ptX (n + 1) (Function.update s n (((0 : ℕ) : ℚ) / ((n : ℚ) + 1))) ∈ U
    have e : Function.update s n (((0 : ℕ) : ℚ) / ((n : ℚ) + 1)) = s := by
      rw [Nat.cast_zero, zero_div, ← hs n le_rfl, Function.update_eq_self]
    rw [e]
    have e2 : ptX (n + 1) s = ptX n s := Subtype.ext (tr_succ_of_zero s n (hs n le_rfl))
    rw [e2]
    exact hin
  have hGn : ¬ Gset U n s ((n + 1 : ℕ) : ℚ) := by
    intro hmem
    have hc := abs_coord_lt_one x₀ _ hx₀ (hUV hmem) n
    have hv : (ptX (n + 1) (Function.update s n (((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1))) :
        HilbertSpace) n = 1 := by
      have h1 : ((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1) = 1 := by
        push_cast
        exact div_self (by positivity)
      show (if n < n + 1 then ((Function.update s n (((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1)) n : ℚ) : ℝ)
        else 0) = 1
      simp only [lt_add_one, ↓reduceIte, Function.update_self, h1, Rat.cast_one]
    rw [hv] at hc
    norm_num at hc
  have hex : ∃ j : ℕ, ¬ Gset U n s (j : ℚ) := ⟨n + 1, hGn⟩
  have hm0 : Nat.find hex ≠ 0 := fun h => Nat.find_spec hex (by rw [h]; exact hG0)
  obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨k, ?_, ?_⟩
  · exact not_not.1 (Nat.find_min hex (show k < Nat.find hex by omega))
  · have h := Nat.find_spec hex
    rw [hk] at h
    push_cast at h
    exact h

private lemma seqP_succ (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ)
    (hin : ptX n (seqP U n) ∈ U) :
    ∃ k : ℕ, Wstep U n (seqP U n) k ∧
      seqP U (n + 1) = Function.update (seqP U n) n ((k : ℚ) / ((n : ℚ) + 1)) := by
  have hex := exists_wstep x₀ hx₀ U hUV n (seqP U n) (seqP_support U n) hin
  refine ⟨Classical.choose hex, Classical.choose_spec hex, ?_⟩
  show Function.update (seqP U n) n (stepCoord U n (seqP U n)) = _
  simp only [stepCoord, hex, ↓reduceDIte]

private lemma inv_all (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hxU : x₀ ∈ U) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ) :
    ptX n (seqP U n) ∈ U := by
  induction n with
  | zero =>
    have e : ptX 0 (seqP U 0) = x₀ := by
      apply Subtype.ext
      rw [hx₀]
      exact tr_zero _
    rw [e]
    exact hxU
  | succ n ih =>
    obtain ⟨k, hk, hseq⟩ := seqP_succ x₀ hx₀ U hUV n ih
    rw [hseq]
    exact hk.1

-- Partial sums of the squares of the limit sequence are bounded by the squared radius.
private lemma partial_sq_le (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (N : ℕ)
    (hN : ptX N (seqP U N) ∈ U) :
    ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2 ≤ 1 := by
  have hball : dist (tr N (seqP U N)) (0 : HilbertSpace) < 1 := by
    have h := hUV hN
    rw [Metric.mem_ball, Subtype.dist_eq, hx₀] at h
    exact h
  rw [hilbert_dist_eq] at hball
  have hsum : ∑' i, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 < 1 := by
    have h := (Real.sqrt_lt' one_pos).1 hball
    simpa using h
  calc ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2
      = ∑ i ∈ Finset.range N, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 := by
        apply Finset.sum_congr rfl
        intro i hi
        have hi' : i < N := Finset.mem_range.1 hi
        simp [tr_apply, hi', seqP_eq_aSeq U hi']
    _ ≤ ∑' i, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 :=
        (summable_hilbert_sq_sub _ _).sum_le_tsum _ (fun i _ => sq_nonneg _)
    _ ≤ 1 := hsum.le

-- The truncations of the limit sequence converge to it in `H`.
private lemma tail_tendsto (U : Set ↥example619Set) (A : HilbertSpace)
    (hA : ∀ i, A i = ((aSeq U i : ℚ) : ℝ)) :
    Filter.Tendsto (fun N => dist A (tr N (seqP U N))) Filter.atTop (nhds 0) := by
  have hlim := tendsto_sum_nat_add (fun i => (A i - (0 : HilbertSpace) i) ^ 2)
  have hsqrt := (Real.continuous_sqrt.tendsto 0).comp hlim
  rw [Real.sqrt_zero] at hsqrt
  refine Filter.Tendsto.congr (fun N => ?_) hsqrt
  show Real.sqrt (∑' k, (A (k + N) - (0 : HilbertSpace) (k + N)) ^ 2)
    = dist A (tr N (seqP U N))
  rw [hilbert_dist_eq]
  congr 1
  have hg : Summable fun i => (A i - tr N (seqP U N) i) ^ 2 :=
    summable_hilbert_sq_sub A (tr N (seqP U N))
  rw [← hg.sum_add_tsum_nat_add N]
  have h0 : ∑ i ∈ Finset.range N, (A i - tr N (seqP U N) i) ^ 2 = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    have hi' : i < N := Finset.mem_range.1 hi
    simp [tr_apply, hi', hA, seqP_eq_aSeq U hi']
  rw [h0, zero_add]
  apply tsum_congr
  intro k
  have hk : ¬ (k + N < N) := by omega
  simp [tr_apply, hk]

-- The point of the step with a bumped coordinate is at distance `1/(n+1)` from the next truncation.
private lemma dist_update_step (n k : ℕ) (s : ℕ → ℚ) :
    dist (tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) : HilbertSpace)
      (tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1)))) ≤ 1 / ((n : ℝ) + 1) := by
  rw [hilbert_dist_eq]
  have hsum : ∑' i, (tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) i
      - tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1))) i) ^ 2
      = (1 / ((n : ℝ) + 1)) ^ 2 := by
    rw [tsum_eq_single n]
    · have hv : tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) n
          - tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1))) n
          = 1 / ((n : ℝ) + 1) := by
        simp only [tr_apply, lt_add_one, ↓reduceIte, Function.update_self]
        push_cast
        field_simp
        ring
      simp only [hv]
    · intro b hb
      simp [tr_apply, Function.update_of_ne hb]
  rw [hsum, Real.sqrt_sq (by positivity)]

private lemma compl_point (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ)
    (hin : ptX n (seqP U n) ∈ U) :
    ∃ z : ↥example619Set, z ∉ U ∧
      dist (z : HilbertSpace) (tr (n + 1) (seqP U (n + 1))) ≤ 1 / ((n : ℝ) + 1) := by
  obtain ⟨k, hk, hseq⟩ := seqP_succ x₀ hx₀ U hUV n hin
  refine ⟨ptX (n + 1) (Function.update (seqP U n) n (((k : ℚ) + 1) / ((n : ℚ) + 1))), hk.2, ?_⟩
  rw [hseq]
  exact dist_update_step n k (seqP U n)

/-- Engelking 6.2.19. The space `example619Set` of rational-coordinate points of the Hilbert space is
hereditarily disconnected (in the glossary sense, Mathlib's `TotallyDisconnectedSpace`). -/
theorem example619Set_totallyDisconnectedSpace :
    TotallyDisconnectedSpace ↥example619Set := by
  rw [hereditarilyDisconnected_iff]
  intro A hA x hx y hy
  by_contra hxy
  have hne : (x : HilbertSpace) ≠ (y : HilbertSpace) := fun h => hxy (Subtype.ext h)
  obtain ⟨i, hi⟩ : ∃ i, (x : HilbertSpace) i ≠ (y : HilbertSpace) i := by
    by_contra h
    simp only [not_exists, ne_eq, not_not] at h
    exact hne (lp.ext (funext h))
  -- Along coordinate `i` the set `A` maps onto a preconnected subset of `ℝ`, which cannot contain
  -- an irrational number between two of its values since its values are rational.
  have key : ∀ p q : ↥example619Set, p ∈ A → q ∈ A →
      (p : HilbertSpace) i < (q : HilbertSpace) i → False := by
    intro p q hp hq hpq
    have hc : Continuous (fun z : ↥example619Set => (z : HilbertSpace) i) := by
      refine (LipschitzWith.of_dist_le_mul (K := 1) fun z w => ?_).continuous
      simpa [Real.dist_eq, Subtype.dist_eq] using coord_abs_le_dist (z : HilbertSpace) (w : HilbertSpace) i
    have hpc : IsPreconnected ((fun z : ↥example619Set => (z : HilbertSpace) i) '' A) :=
      hA.image _ hc.continuousOn
    obtain ⟨t, ht, ht1, ht2⟩ := exists_irrational_btwn hpq
    have hmem : t ∈ (fun z : ↥example619Set => (z : HilbertSpace) i) '' A :=
      hpc.Icc_subset ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩ ⟨ht1.le, ht2.le⟩
    obtain ⟨z, _, hzt⟩ := hmem
    obtain ⟨r, hr⟩ : ∃ r : ℚ, (z : HilbertSpace) i = r :=
      (z.2 : ∀ j, ∃ r : ℚ, (z : HilbertSpace) j = r) i
    exact ht ⟨r, hr.symm.trans hzt⟩
  rcases lt_or_gt_of_ne hi with h | h
  · exact key x y hx hy h
  · exact key y x hy hx h

/-- Engelking 6.2.19. Let `x₀` be the origin of `example619Set`. Any open neighbourhood `U` of `x₀`
that lies in the open ball of radius `1` about `x₀` has non-empty frontier, so no such `U` is
open-and-closed. -/
theorem example619Set_frontier_nonempty_of_isNbhd_subset_ball
    (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hU : IsNbhd x₀ U) (hUV : U ⊆ Metric.ball x₀ 1) :
    (frontier U).Nonempty := by
  classical
  have hxU : x₀ ∈ U := hU.2
  have hinv : ∀ n, ptX n (seqP U n) ∈ U := fun n => inv_all x₀ hx₀ U hxU hUV n
  have hbound : ∀ N, ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2 ≤ 1 :=
    fun N => partial_sq_le x₀ hx₀ U hUV N (hinv N)
  have hsum : Summable fun i => ((aSeq U i : ℚ) : ℝ) ^ 2 :=
    summable_of_sum_range_le (fun i => sq_nonneg _) hbound
  obtain ⟨A, hA⟩ : ∃ A : HilbertSpace, ∀ i, A i = ((aSeq U i : ℚ) : ℝ) :=
    ⟨⟨fun i => ((aSeq U i : ℚ) : ℝ), memℓp_two_of_summable hsum⟩, fun i => rfl⟩
  have hAX : A ∈ example619Set := by
    show ∀ i, ∃ q : ℚ, A i = q
    intro i
    exact ⟨aSeq U i, hA i⟩
  have hT := tail_tendsto U A hA
  rw [frontier_eq_closure_inter_closure]
  refine ⟨⟨A, hAX⟩, ?_, ?_⟩
  · rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := ((tendsto_order.1 hT).2 ε hε).exists
    exact ⟨ptX N (seqP U N), hinv N, by rw [Subtype.dist_eq]; exact hN⟩
  · rw [Metric.mem_closure_iff]
    intro ε hε
    have h1 : Filter.Tendsto (fun n : ℕ => dist A (tr (n + 1) (seqP U (n + 1))))
        Filter.atTop (nhds 0) :=
      hT.comp (Filter.tendsto_add_atTop_nat 1)
    have h2 : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) Filter.atTop (nhds 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat
    obtain ⟨n, hn1, hn2⟩ := (((tendsto_order.1 h1).2 (ε / 2) (half_pos hε)).and
      ((tendsto_order.1 h2).2 (ε / 2) (half_pos hε))).exists
    obtain ⟨z, hzU, hz⟩ := compl_point x₀ hx₀ U hUV n (hinv n)
    refine ⟨z, hzU, ?_⟩
    have hz' : dist (tr (n + 1) (seqP U (n + 1))) (z : HilbertSpace) < ε / 2 := by
      rw [dist_comm]
      exact lt_of_le_of_lt hz hn2
    rw [Subtype.dist_eq]
    calc dist A (z : HilbertSpace)
        ≤ dist A (tr (n + 1) (seqP U (n + 1))) + dist (tr (n + 1) (seqP U (n + 1)))
            (z : HilbertSpace) := dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add hn1 hz'
      _ = ε := add_halves ε

/-- Engelking 6.2.19. The space `example619Set` is not zero-dimensional (in the glossary sense,
`IsZeroDimensional`). -/
theorem example619Set_not_isZeroDimensional :
    ¬ IsZeroDimensional ↥example619Set := by
  rintro ⟨_, _, B, hB, hcl⟩
  have hx0mem : (0 : HilbertSpace) ∈ example619Set := by
    show ∀ i, ∃ q : ℚ, (0 : HilbertSpace) i = q
    intro i
    exact ⟨0, by simp⟩
  let x₀ : ↥example619Set := ⟨0, hx0mem⟩
  have hx₀ : (x₀ : HilbertSpace) = 0 := rfl
  obtain ⟨U, hUB, hxU, hUsub⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x₀ (Metric.ball x₀ 1)
    ⟨Metric.isOpen_ball, Metric.mem_ball_self one_pos⟩
  have hfr := example619Set_frontier_nonempty_of_isNbhd_subset_ball x₀ hx₀ U
    ⟨(hcl U hUB).isOpen, hxU⟩ hUsub
  rw [(hcl U hUB).frontier_eq] at hfr
  exact Set.not_nonempty_empty hfr

end Engelking
