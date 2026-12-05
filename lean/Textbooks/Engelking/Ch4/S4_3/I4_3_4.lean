import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

/-! Helpers for the weighted sum `ρ(x,y) = Σ_i 2^{-(i+1)} ρ_i(x_i,y_i)` of formula (2) of 4.2.D.product-metric,
for coordinate metrics bounded by `1`. -/

private theorem hc_summable {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- A single term of the series is at most the whole sum. -/
private theorem hc_term_le {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y :=
  (hc_summable ρ hnn hle x y).le_tsum i (fun j _ => mul_nonneg (by positivity) (hnn j _ _))

/-- Tail estimate: if the first `N` coordinates are `η`-close, the sum is at most `η + 2^{-N}`. -/
private theorem hc_tail_le {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i)
    (N : ℕ) (η : ℝ) (hη : 0 ≤ η) (h : ∀ i, i < N → ρ i (x i) (y i) ≤ η) :
    productMetric ρ x y ≤ η + (1 / 2 : ℝ) ^ N := by
  have hgeo : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) :=
    (summable_nat_add_iff 1).mpr summable_geometric_two
  have hsum1 : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) = 1 := by
    have : (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1)) = fun i => (1 / 2 : ℝ) * (1 / 2 : ℝ) ^ i := by
      funext i
      rw [pow_succ]
      ring
    rw [this, tsum_mul_left, tsum_geometric_two]
    norm_num
  have hgs : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1)) := by
    refine Summable.of_nonneg_of_le (fun i => ?_) (fun i => ?_) (hgeo.mul_right (η + 1))
    · apply mul_nonneg (by positivity)
      split_ifs <;> linarith
    · apply mul_le_mul_of_nonneg_left _ (by positivity)
      split_ifs <;> linarith
  have hle' : productMetric ρ x y ≤
      ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1) := by
    unfold productMetric
    refine Summable.tsum_le_tsum (fun i => ?_) (hc_summable ρ hnn hle x y) hgs
    split_ifs with hi
    · exact mul_le_mul_of_nonneg_left (h i hi) (by positivity)
    · exact mul_le_mul_of_nonneg_left (hle i _ _) (by positivity)
  have hsplit := hgs.sum_add_tsum_nat_add N
  have hA : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1) ≤ η := by
    have hcongr : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * (if i < N then η else 1)
        = ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) * η :=
      Finset.sum_congr rfl fun i hi => by
        simp [Finset.mem_range.1 hi]
    rw [hcongr, ← Finset.sum_mul]
    have hc : ∑ i ∈ Finset.range N, (1 / 2 : ℝ) ^ (i + 1) ≤ 1 :=
      (Summable.sum_le_tsum _ (fun i _ => by positivity) hgeo).trans hsum1.le
    nlinarith [mul_le_mul_of_nonneg_right hc hη]
  have hB : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1)
      = (1 / 2 : ℝ) ^ N := by
    have : ∀ i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1)
        = (1 / 2 : ℝ) ^ N * (1 / 2 : ℝ) ^ (i + 1) := by
      intro i
      have hn : ¬ (i + N < N) := by omega
      simp only [hn, ↓reduceIte]
      ring
    simp_rw [this]
    rw [tsum_mul_left, hsum1, mul_one]
  have hshift : ∑' i : ℕ, (1 / 2 : ℝ) ^ ((i + N) + 1) * (if (i + N) < N then η else 1)
      = ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + N + 1) * (if i + N < N then η else 1) := rfl
  linarith [hle', hsplit, hA, hB, hshift]

/-- The metric of 4.2.D.product-metric with coordinate metrics bounded by `1` is a metric. -/
private theorem hc_isMetric {X : ℕ → Type} (ρ : ∀ i, X i → X i → ℝ)
    (hm : ∀ i, IsMetric (ρ i)) (hle : ∀ i x y, ρ i x y ≤ 1) :
    IsMetric (productMetric ρ) := by
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro x
    have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hm i).1.1 (x i)
    unfold productMetric
    simp [h0]
  · intro x y
    exact tsum_nonneg fun i => mul_nonneg (by positivity) (hnn i _ _)
  · intro x y
    unfold productMetric
    exact tsum_congr fun i => by rw [(hm i).1.2.2.1 (x i) (y i)]
  · intro x y z
    unfold productMetric
    rw [← Summable.tsum_add (hc_summable ρ hnn hle x y) (hc_summable ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (hc_summable ρ hnn hle x z)
      ((hc_summable ρ hnn hle x y).add (hc_summable ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (hc_summable ρ hnn hle x y).le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
      unfold productMetric at h
      rw [h] at this
      exact this
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hr : ρ i (x i) (y i) ≤ 0 := by
      by_contra hc
      have := mul_pos hpos (not_le.mp hc)
      linarith
    exact (hm i).2 (x i) (y i) (le_antisymm hr (hnn i _ _))

/-- Engelking 4.3.4. The Hilbert cube, with the metric `ρ(x, y) = Σ_i 2^{-i} |x_i - y_i|` built from
the usual metric on each factor `I = [0, 1]` (the product metric of 4.2.D.product-metric), is a metric
space (`ρ` is a metric on the cube, inducing its product topology) and is totally bounded. -/
theorem isMetricOn_and_isTotallyBoundedMetric_productMetric_hilbertCube :
    IsMetricOn
      (X := HilbertCube)
      (productMetric (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|)) ∧
    IsTotallyBoundedMetric
      (X := HilbertCube)
      (productMetric (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|)) := by
  set P : HilbertCube → HilbertCube → ℝ :=
    productMetric (X := fun _ : ℕ => unitInterval)
      (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) with hP
  have hnn : ∀ (i : ℕ) (a b : unitInterval), 0 ≤ |(a : ℝ) - (b : ℝ)| :=
    fun _ a b => abs_nonneg _
  have hle : ∀ (i : ℕ) (a b : unitInterval), |(a : ℝ) - (b : ℝ)| ≤ 1 := by
    intro _ a b
    have ha := a.2
    have hb := b.2
    rw [abs_le]
    constructor <;> linarith [ha.1, ha.2, hb.1, hb.2]
  have hcoordM : IsMetric (fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) := by
    have h : (fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) = dist := by
      funext a b
      rw [Subtype.dist_eq, Real.dist_eq]
    rw [h]
    exact isMetric_dist
  have hPmet : IsMetric P :=
    hc_isMetric (X := fun _ : ℕ => unitInterval)
      (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) (fun _ => hcoordM) hle
  -- each coordinate is continuous for the metric topology
  have hcont : ∀ i : ℕ, @Continuous HilbertCube unitInterval (metricTopology P) _ (fun y => y i) := by
    intro i
    rw [continuous_def]
    intro V hV
    rw [isOpen_metricTopology_iff]
    intro y hy
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (y i) hy
    refine ⟨ε * (1 / 2 : ℝ) ^ (i + 1), by positivity, fun z hz => hball ?_⟩
    have h1 : (1 / 2 : ℝ) ^ (i + 1) * |(y i : ℝ) - (z i : ℝ)| ≤ P y z :=
      hc_term_le (X := fun _ : ℕ => unitInterval)
        (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) hnn hle y z i
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have h2 : (1 / 2 : ℝ) ^ (i + 1) * |(y i : ℝ) - (z i : ℝ)|
        < (1 / 2 : ℝ) ^ (i + 1) * ε := by
      linarith
    have h3 : |(y i : ℝ) - (z i : ℝ)| < ε := lt_of_mul_lt_mul_left h2 hpos.le
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    linarith [abs_sub_comm (z i : ℝ) (y i : ℝ)]
  -- τ-open sets are open in the product topology
  have hopenP : ∀ U : Set HilbertCube, IsOpen[metricTopology P] U → IsOpen U := by
    intro U hU
    rw [isOpen_metricTopology_iff] at hU
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨r, hr, hball⟩ := hU x hx
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨Set.pi (Set.Iio N) (fun i => Metric.ball (x i) (r / 2)), ?_, ?_, ?_⟩
    · intro y hy
      apply hball y
      have hyb : ∀ i, i < N → |(x i : ℝ) - (y i : ℝ)| ≤ r / 2 := by
        intro i hi
        have hyi : y i ∈ Metric.ball (x i) (r / 2) := hy i hi
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm] at hyi
        exact hyi.le
      have h3 : P x y ≤ r / 2 + (1 / 2 : ℝ) ^ N :=
        hc_tail_le (X := fun _ : ℕ => unitInterval)
          (fun _ : ℕ => fun a b : unitInterval => |(a : ℝ) - (b : ℝ)|) hnn hle x y N (r / 2)
          (by positivity) hyb
      linarith
    · exact isOpen_set_pi (Set.finite_Iio N) (fun i _ => Metric.isOpen_ball)
    · intro i _
      exact Metric.mem_ball_self (by positivity)
  have hid : @Continuous HilbertCube HilbertCube (metricTopology P) _ id :=
    @continuous_pi HilbertCube ℕ (fun _ : ℕ => unitInterval) (metricTopology P) _ id
      (fun i => hcont i)
  have hτ : metricTopology P = (inferInstance : TopologicalSpace HilbertCube) := by
    ext U
    constructor
    · intro hU
      exact hopenP U hU
    · intro hU
      exact @Continuous.isOpen_preimage HilbertCube HilbertCube (metricTopology P) _ id hid U hU
  refine ⟨⟨hPmet, hτ⟩, ?_⟩
  intro ε hε
  have hopenB : ∀ x : HilbertCube, IsOpen (openBall P x ε) := by
    intro x
    have h : IsOpen[metricTopology P] (openBall P x ε) := by
      rw [isOpen_metricTopology_iff]
      intro z hz
      have hz' : P x z < ε := hz
      refine ⟨ε - P x z, sub_pos.2 hz', fun w hw => ?_⟩
      show P x w < ε
      have htri := hPmet.1.2.2.2 x z w
      linarith
    rw [hτ] at h
    exact h
  obtain ⟨t, ht⟩ := (isCompact_univ : IsCompact (univ : Set HilbertCube)).elim_finite_subcover
    (fun x : HilbertCube => openBall P x ε) hopenB
    (fun y _ => mem_iUnion.2 ⟨y, show P y y < ε by rw [hPmet.1.1 y]; exact hε⟩)
  refine ⟨(t : Set HilbertCube), t.finite_toSet, ?_⟩
  intro x
  have hx := ht (mem_univ x)
  rw [mem_iUnion₂] at hx
  obtain ⟨i, hi, hxi⟩ := hx
  exact ⟨i, Finset.mem_coe.2 hi, by rw [hPmet.1.2.2.1]; exact hxi⟩

end Engelking
