import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts about the series defining `productMetric` -/

/-- The finite geometric sum `∑_{s<n} (1/2)^(s+1) = 1 - (1/2)^n`. -/
private lemma half_pow_sum_range (n : ℕ) :
    ∑ s ∈ Finset.range n, (1 / 2 : ℝ) ^ (s + 1) = 1 - (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih, pow_succ]; ring

/-- The diagonal-value of `productMetric` vanishes. -/
private lemma productMetric_self {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (x : ∀ i, X i) : productMetric ρ x x = 0 := by
  have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hρ i).1.1 _
  unfold productMetric
  simp [h0]

/-- `productMetric` is symmetric. -/
private lemma productMetric_symm {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (x y : ∀ i, X i) : productMetric ρ x y = productMetric ρ y x := by
  unfold productMetric
  exact tsum_congr fun i => by rw [(hρ i).1.2.2.1 (x i) (y i)]

/-- The series defining `productMetric` is summable (its terms are dominated by `(1/2)^i`). -/
private lemma summable_productTerm {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) ((hρ i).1.2.1 _ _))
    (fun i => ?_) (summable_geometric_two.mul_left (1 / 2 : ℝ))
  have hi : (0 : ℝ) ≤ (1 / 2) ^ i := by positivity
  have hb := hbound i (x i) (y i)
  have hnn := (hρ i).1.2.1 (x i) (y i)
  show (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 1 / 2 * (1 / 2) ^ i
  rw [pow_succ]
  nlinarith [mul_nonneg hi (sub_nonneg.2 hb)]

/-- Each term of the series is at most the whole sum. -/
private lemma term_le_productMetric {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerm ρ hρ hbound x y).le_tsum i
    (fun j _ => mul_nonneg (by positivity) ((hρ j).1.2.1 _ _))

/-- Coordinates of a point close in `productMetric` are close in the factor metrics. -/
private lemma coord_lt {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i)
    (N : ℕ) (hN : productMetric ρ x y < 1 / 2 ^ N) (s K : ℕ) (hK : s + 1 + K ≤ N) :
    ρ s (x s) (y s) < 1 / 2 ^ K := by
  have h1 := term_le_productMetric ρ hρ hbound x y s
  have hN' : productMetric ρ x y < (1 / 2 : ℝ) ^ N := by rwa [one_div_pow]
  have h2 : (1 / 2 : ℝ) ^ N ≤ (1 / 2) ^ (s + 1 + K) := by
    rw [one_div_pow, one_div_pow]
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hK)
  have h4 : (1 / 2 : ℝ) ^ (s + 1 + K) = (1 / 2) ^ (s + 1) * (1 / 2) ^ K := pow_add _ _ _
  have h3 : (1 / 2 : ℝ) ^ (s + 1) * ρ s (x s) (y s) < (1 / 2) ^ (s + 1) * (1 / 2) ^ K := by
    rw [← h4]
    exact lt_of_le_of_lt h1 (lt_of_lt_of_le hN' h2)
  have h5 : ρ s (x s) (y s) < (1 / 2 : ℝ) ^ K :=
    lt_of_mul_lt_mul_left h3 (by positivity)
  rwa [← one_div_pow]

/-- If every coordinate `s < k+1` is within `1/2^(k+1)`, the product distance is below `1/2^k`. -/
private lemma productMetric_lt_of_coords {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (k : ℕ) (x y : ∀ i, X i)
    (h : ∀ s < k + 1, ρ s (x s) (y s) < 1 / 2 ^ (k + 1)) :
    productMetric ρ x y < 1 / 2 ^ k := by
  have hS := summable_productTerm ρ hρ hbound x y
  have hsplit := hS.sum_add_tsum_nat_add (k + 1)
  have hpos : (0 : ℝ) < (1 / 2) ^ (k + 1) := by positivity
  have h' : ∀ s < k + 1, ρ s (x s) (y s) < (1 / 2 : ℝ) ^ (k + 1) := fun s hs => by
    rw [one_div_pow]; exact h s hs
  -- the first `k+1` terms
  have hA : ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
      ≤ (1 - (1 / 2 : ℝ) ^ (k + 1)) * (1 / 2) ^ (k + 1) := by
    calc ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
        ≤ ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * (1 / 2) ^ (k + 1) :=
          Finset.sum_le_sum fun i hi =>
            mul_le_mul_of_nonneg_left (le_of_lt (h' i (Finset.mem_range.1 hi))) (by positivity)
      _ = (∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1)) * (1 / 2) ^ (k + 1) :=
          (Finset.sum_mul _ _ _).symm
      _ = (1 - (1 / 2 : ℝ) ^ (k + 1)) * (1 / 2) ^ (k + 1) := by rw [half_pow_sum_range]
  -- the tail
  have hTS : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i) :=
    summable_geometric_two.mul_left ((1 / 2 : ℝ) ^ (k + 1) * (1 / 2))
  have hTail : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + (k + 1) + 1) * ρ (i + (k + 1)) (x (i + (k + 1)))
      (y (i + (k + 1))) ≤ ∑' i : ℕ, (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := by
    refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff (k + 1)).2 hS) hTS
    have hb := hbound (i + (k + 1)) (x (i + (k + 1))) (y (i + (k + 1)))
    have hpow : (1 / 2 : ℝ) ^ (i + (k + 1) + 1) = (1 / 2) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := by
      ring
    calc (1 / 2 : ℝ) ^ (i + (k + 1) + 1) * ρ (i + (k + 1)) (x (i + (k + 1))) (y (i + (k + 1)))
        ≤ (1 / 2 : ℝ) ^ (i + (k + 1) + 1) := mul_le_of_le_one_right (by positivity) hb
      _ = (1 / 2) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := hpow
  have hRHS : ∑' i : ℕ, (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i = (1 / 2) ^ (k + 1) := by
    rw [tsum_mul_left, tsum_geometric_two]; ring
  have hk2 : (1 : ℝ) / 2 ^ k = 2 * (1 / 2) ^ (k + 1) := by
    rw [← one_div_pow, pow_succ]; ring
  unfold productMetric
  rw [← hsplit, hk2]
  nlinarith [mul_pos hpos hpos, hA, hTail, hRHS]

/-- A metric ball `{p | d p.1 p.2 < 1/2^k}` (for a symmetric, zero-diagonal `d`) is an entourage of the diagonal. -/
private lemma isDiag_pseudoEntourage {X : Type u} (d : X → X → ℝ) (hself : ∀ x, d x x = 0)
    (hsymm : ∀ x y, d x y = d y x) (k : ℕ) : IsDiagEntourage (pseudoEntourage d k) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show d p.1 p.2 < 1 / 2 ^ k
    rw [hp', hself]
    positivity
  · ext p
    show d p.2 p.1 < 1 / 2 ^ k ↔ d p.1 p.2 < 1 / 2 ^ k
    rw [hsymm]

/-! ### The main proposition -/

/-- Engelking 8.2.D.product-metric. Let `ρ i` be metrics on `X i` (for `i : ℕ`) that are bounded by `1`,
and let `U i` be the uniformity induced by `ρ i`. Then the product uniformity `∏ U i` on `∀ i, X i`
is the uniformity induced by the product metric `productMetric ρ` (formula (2) of §4.2). -/
theorem productUniformity_eq_metricUniformity_productMetric {X : ℕ → Type u}
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetric (ρ i))
    (hbound : ∀ i x y, ρ i x y ≤ 1)
    (U : ∀ i, Set (Set (X i × X i))) (hU : ∀ i, U i = metricUniformity (ρ i)) :
    productUniformity U = metricUniformity (productMetric ρ) := by
  ext V
  constructor
  · -- Every product entourage contains a metric ball of the product metric.
    rintro ⟨hVd, W0, hW0, hWV⟩
    obtain ⟨F, W, hW, rfl⟩ := mem_productBase.1 hW0
    have hKex : ∀ i, ∃ k : ℕ, 1 ≤ k ∧ pseudoEntourage (ρ i) k ⊆ W i := by
      intro i
      have hmem : W i ∈ U i := hW i
      rw [hU i] at hmem
      obtain ⟨_, d, hd, k, hk, _, hsub⟩ := hmem
      rw [Set.mem_singleton_iff] at hd
      subst hd
      exact ⟨k, hk, hsub⟩
    choose K hK1 hKsub using hKex
    obtain ⟨n, hFn⟩ := Finset.exists_nat_subset_range F
    obtain ⟨N, hN⟩ : ∃ N : ℕ, N = 1 + ∑ j ∈ Finset.range n, (j + 1 + K j) := ⟨_, rfl⟩
    have hbN : ∀ s ∈ F, s + 1 + K s ≤ N := by
      intro s hs
      have hle := Finset.single_le_sum (f := fun j => j + 1 + K j) (fun j _ => Nat.zero_le _)
        (hFn hs)
      omega
    have hdiag : IsDiagEntourage (pseudoEntourage (productMetric ρ) N) :=
      isDiag_pseudoEntourage _ (productMetric_self hρ) (productMetric_symm hρ) N
    refine ⟨hVd, productMetric ρ, Set.mem_singleton _, N, by omega, hdiag, ?_⟩
    intro p hp
    refine hWV ?_
    rw [Set.mem_ofPred_eq]
    intro s hs
    exact hKsub s (coord_lt ρ hρ hbound p.1 p.2 N hp s (K s) (hbN s hs))
  · -- Every metric ball of the product metric contains a product cylinder.
    rintro ⟨hVd, d, hd, k, hk, hdiagB, hBV⟩
    rw [Set.mem_singleton_iff] at hd
    subst hd
    have hWmem : ∀ s, pseudoEntourage (ρ s) (k + 1) ∈ U s := by
      intro s
      rw [hU s]
      exact ⟨isDiag_pseudoEntourage _ (fun z => (hρ s).1.1 z) (fun z w => (hρ s).1.2.2.1 z w)
        (k + 1), _, Set.mem_singleton _, k + 1, by omega,
        isDiag_pseudoEntourage _ (fun z => (hρ s).1.1 z) (fun z w => (hρ s).1.2.2.1 z w) (k + 1),
        subset_rfl⟩
    refine ⟨hVd, {p | ∀ s ∈ Finset.range (k + 1), (p.1 s, p.2 s) ∈ pseudoEntourage (ρ s) (k + 1)},
      mem_productBase.2 ⟨Finset.range (k + 1), fun s => pseudoEntourage (ρ s) (k + 1), hWmem, rfl⟩, ?_⟩
    intro p hp
    rw [Set.mem_ofPred_eq] at hp
    refine hBV ?_
    show productMetric ρ p.1 p.2 < 1 / 2 ^ k
    exact productMetric_lt_of_coords ρ hρ hbound k p.1 p.2
      (fun s hs => hp s (Finset.mem_range.2 hs))

end Engelking
