import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_8
open Set Topology
namespace Engelking

universe u

/-- The terms `2^{-(i+1)} ρ_i(x_i, y_i)` of formula (2) are summable when the metrics are nonnegative
and bounded by `1`. -/
private theorem summable_productTerm_422 {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hnn : ∀ i x y, 0 ≤ ρ i x y) (hle : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) (hnn i _ _))
    (fun i => mul_le_of_le_one_right (by positivity) (hle i _ _)) ?_
  exact (summable_nat_add_iff 1).mpr summable_geometric_two

/-- Open balls `{z | σ c z < s}` are open in the topology induced by a metric `σ` that induces the
given topology. -/
private theorem isOpen_ball_422 {Z : Type u} [TopologicalSpace Z] {σ : Z → Z → ℝ}
    (hσ : IsMetricOn σ) (c : Z) (s : ℝ) : IsOpen {z | σ c z < s} := by
  have h : @IsOpen Z (metricTopology σ) {z | σ c z < s} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : σ c z < s := hz
    refine ⟨s - σ c z, sub_pos.2 hz', fun w hw => ?_⟩
    show σ c w < s
    have := hσ.1.1.2.2.2 c z w
    linarith
  rw [hσ.2] at h
  exact h

/-- Finite geometric sum `∑_{i<k} 2^{-(i+1)} = 1 - 2^{-k}`. -/
private theorem sum_half_pow_range_422 (k : ℕ) :
    ∑ i ∈ Finset.range k, (1 / 2 : ℝ) ^ (i + 1) = 1 - (1 / 2 : ℝ) ^ k := by
  induction k with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

/-- The tail `∑_{i ≥ 0} 2^{-(i+n+1)}` equals `2^{-n}`. -/
private theorem tsum_half_pow_tail_422 (n : ℕ) :
    ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1) = (1 / 2 : ℝ) ^ n := by
  calc ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1)
      = ∑' i : ℕ, ((1 / 2 : ℝ) ^ n * (1 / 2)) * (1 / 2 : ℝ) ^ i :=
        tsum_congr (fun i => by ring)
    _ = (1 / 2 : ℝ) ^ n * (1 / 2) * ∑' i : ℕ, (1 / 2 : ℝ) ^ i := tsum_mul_left
    _ = (1 / 2 : ℝ) ^ n := by rw [tsum_geometric_two]; ring

private theorem summable_half_pow_tail_422 (n : ℕ) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + n + 1)) := by
  refine ((summable_geometric_two).mul_left ((1 / 2 : ℝ) ^ n * (1 / 2))).congr (fun i => ?_)
  ring

/-- Engelking 4.2.2 (presupposed in the statement). The weighted sum `ρ(x,y) = Σ 2^{-i} ρ_i(x_i,y_i)`
of metrics `ρ_i` bounded by `1` is a metric on the Cartesian product. The book calls `ρ` a metric
without proving it. -/
theorem isMetric_productMetric' {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) (hb : ∀ i x y, ρ i x y ≤ 1) :
    IsMetric (productMetric ρ) := by
  have hm : ∀ i, IsMetric (ρ i) := fun i => (hρ i).1
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hm i).1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => hb i a b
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
    rw [← Summable.tsum_add (summable_productTerm_422 ρ hnn hle x y)
      (summable_productTerm_422 ρ hnn hle y z)]
    refine Summable.tsum_le_tsum (fun i => ?_) (summable_productTerm_422 ρ hnn hle x z)
      ((summable_productTerm_422 ρ hnn hle x y).add (summable_productTerm_422 ρ hnn hle y z))
    rw [← mul_add]
    exact mul_le_mul_of_nonneg_left ((hm i).1.2.2.2 (x i) (y i) (z i)) (by positivity)
  · intro x y h
    funext i
    have hle0 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 0 := by
      have := (summable_productTerm_422 ρ hnn hle x y).le_tsum i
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

/-- Engelking 4.2.2. Let `X_i` be metrizable spaces with metrics `ρ_i` bounded by `1` that induce their
topologies. The topology induced on the product `∏ X_i` by the metric `ρ` of formula (2) is the product
topology. -/
theorem metricTopology_productMetric_eq_pi {X : ℕ → Type u} [∀ i, TopologicalSpace (X i)]
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetricOn (ρ i)) (hb : ∀ i x y, ρ i x y ≤ 1) :
    metricTopology (productMetric ρ) = (inferInstance : TopologicalSpace (∀ i, X i)) := by
  have hnn : ∀ i (a b : X i), 0 ≤ ρ i a b := fun i a b => (hρ i).1.1.2.1 a b
  have hle : ∀ i (a b : X i), ρ i a b ≤ 1 := fun i a b => hb i a b
  have hM : IsMetric (productMetric ρ) := isMetric_productMetric' ρ hρ hb
  -- Each coordinate projection is continuous from the metric topology (Prop. 4.1.8).
  have hcoord : ∀ i, @Continuous (∀ j, X j) (X i) (metricTopology (productMetric ρ))
      (metricTopology (ρ i)) (fun x => x i) := by
    intro i
    refine (@continuous_iff_forall_exists_dist_lt_of_isMetric (∀ j, X j) (X i)
      (productMetric ρ) (ρ i) hM (hρ i).1 (fun x => x i)).2 ?_
    intro x ε hε
    refine ⟨ε * (1 / 2 : ℝ) ^ (i + 1), by positivity, fun x' hx' => ?_⟩
    have hp : (0 : ℝ) < (1 / 2 : ℝ) ^ (i + 1) := by positivity
    have hle1 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (x' i)
        ≤ ∑' j : ℕ, (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (x' j) :=
      (summable_productTerm_422 ρ hnn hle x x').le_tsum i
        (fun j _ => mul_nonneg (by positivity) (hnn j _ _))
    have hx'' : ∑' j : ℕ, (1 / 2 : ℝ) ^ (j + 1) * ρ j (x j) (x' j) < ε * (1 / 2 : ℝ) ^ (i + 1) := hx'
    have h1 : (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (x' i) < (1 / 2 : ℝ) ^ (i + 1) * ε := by
      rw [mul_comm ((1 / 2 : ℝ) ^ (i + 1)) ε]
      exact lt_of_le_of_lt hle1 hx''
    exact lt_of_mul_lt_mul_left h1 hp.le
  have hcoord' : ∀ i, @Continuous (∀ j, X j) (X i) (metricTopology (productMetric ρ))
      (inferInstance : TopologicalSpace (X i)) (fun x => x i) := by
    intro i
    have h := hcoord i
    rw [(hρ i).2] at h
    exact h
  -- Hence the identity from the metric topology to the product topology is continuous.
  have hid : @Continuous (∀ j, X j) (∀ j, X j) (metricTopology (productMetric ρ))
      (inferInstance : TopologicalSpace (∀ j, X j)) id :=
    @continuous_pi (∀ j, X j) ℕ X (metricTopology (productMetric ρ)) _ _ (fun i => hcoord' i)
  -- Every product-open set is open for the metric topology (product topology is coarser).
  have easy : ∀ U : Set (∀ i, X i), IsOpen U → @IsOpen _ (metricTopology (productMetric ρ)) U := by
    intro U hU
    have h := (continuous_def.1 hid) U hU
    rwa [Set.preimage_id] at h
  -- Every metric-open set is open in the product topology: cylinders inside metric balls.
  have hard : ∀ U : Set (∀ i, X i), @IsOpen _ (metricTopology (productMetric ρ)) U → IsOpen U := by
    intro U hU
    rw [isOpen_pi_iff]
    intro x hxU
    obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff (ρ := productMetric ρ)).1 hU x hxU
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨Finset.range n, fun i => {z | ρ i (x i) z < r / 2},
      fun i _ => ⟨isOpen_ball_422 (hρ i) (x i) (r / 2),
        show ρ i (x i) (x i) < r / 2 by rw [(hρ i).1.1.1 (x i)]; exact half_pos hr⟩, ?_⟩
    intro y hy
    apply hball
    have hsum := summable_productTerm_422 ρ hnn hle x y
    have hsplit := hsum.sum_add_tsum_nat_add n
    have hyb : ∀ i ∈ Finset.range n,
        (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ (1 / 2 : ℝ) ^ (i + 1) * (r / 2) := by
      intro i hi
      have h : ρ i (x i) (y i) < r / 2 := Set.mem_pi.1 hy i (Finset.mem_coe.2 hi)
      exact mul_le_mul_of_nonneg_left h.le (by positivity)
    have hfin : ∑ i ∈ Finset.range n, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
        ≤ (1 - (1 / 2 : ℝ) ^ n) * (r / 2) := by
      rw [← sum_half_pow_range_422 n, Finset.sum_mul]
      exact Finset.sum_le_sum hyb
    have ht0 : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ n := by positivity
    have htail : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + n + 1) * ρ (i + n) (x (i + n)) (y (i + n))
        ≤ (1 / 2 : ℝ) ^ n := by
      rw [← tsum_half_pow_tail_422 n]
      refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff n).2 hsum)
        (summable_half_pow_tail_422 n)
      exact mul_le_of_le_one_right (by positivity) (hle _ _ _)
    show ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) < r
    rw [← hsplit]
    nlinarith [mul_nonneg ht0 hr.le]
  ext U
  constructor
  · exact hard U
  · exact easy U

end Engelking
