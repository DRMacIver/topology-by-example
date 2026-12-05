import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_2
import Engelking.Ch4.S4_2.I4_2_2
open Set Topology
namespace Engelking

universe u

/-- Sequential convergence in a metric is convergence in the topology the metric induces. -/
private theorem convergesTo_iff_nhds_4212 {X : Type u} {ρ : X → X → ℝ}
    (h : IsMetric ρ) (s : ℕ → X) (x : X) :
    ConvergesTo ρ s x ↔ @Filter.Tendsto ℕ X s Filter.atTop (@nhds X (metricTopology ρ) x) := by
  let _m := h.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology h]
  exact convergesTo_dist_iff

/-- In a discrete space, convergence of `xs` in the product topology means that each coordinate is
eventually constant equal to the coordinate of the limit. -/
private theorem tendsto_pi_iff_coord_4212 {M : Type u} [TopologicalSpace M] [DiscreteTopology M]
    (xs : ℕ → (ℕ → M)) (x : ℕ → M) :
    Filter.Tendsto xs Filter.atTop (𝓝 x) ↔ ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  constructor
  · intro h i
    have hi : Filter.Tendsto (fun j => xs j i) Filter.atTop (𝓝 (x i)) :=
      ((continuous_apply i).tendsto x).comp h
    rw [nhds_discrete, Filter.tendsto_pure] at hi
    exact Filter.eventually_atTop.1 hi
  · intro h
    rw [tendsto_pi_nhds]
    intro i
    obtain ⟨k, hk⟩ := h i
    rw [nhds_discrete, Filter.tendsto_pure]
    exact Filter.eventually_atTop.2 ⟨k, hk⟩

open Classical in
/-- If `x` and `y` agree at all indices `i ≤ n`, then `ρ(x,y) < 1/(n+1)`. -/
private theorem bpm_lt_of_agree_4212 {M : Type u} {x y : ℕ → M} {n : ℕ} (h : ∀ i ≤ n, x i = y i) :
    bairePointMetric x y < 1 / ((n : ℝ) + 1) := by
  unfold bairePointMetric
  split_ifs with hex
  · have hlt : n < Nat.find hex := by
      by_contra hc
      exact Nat.find_spec hex (h _ (not_lt.1 hc))
    have hlt' : (n : ℝ) < (Nat.find hex : ℝ) := by exact_mod_cast hlt
    exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  · positivity

/-- Sequential convergence for formula (6) is coordinatewise eventual agreement. -/
private theorem convergesTo_bpm_iff_coord_4212 {M : Type u} (xs : ℕ → (ℕ → M)) (x : ℕ → M) :
    ConvergesTo (bairePointMetric : (ℕ → M) → (ℕ → M) → ℝ) xs x ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  constructor
  · intro hT i
    have hpos : (0 : ℝ) < 1 / ((i : ℝ) + 1) := by positivity
    have hT' : Filter.Tendsto (fun j => bairePointMetric x (xs j)) Filter.atTop (𝓝 0) := hT
    have hev : ∀ᶠ j in Filter.atTop, bairePointMetric x (xs j) < 1 / ((i : ℝ) + 1) :=
      hT'.eventually (gt_mem_nhds hpos)
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
    exact ⟨N, fun j hj => ((bairePointMetric_lt_imp (hN j hj)) i le_rfl).symm⟩
  · intro hc
    choose k hk using hc
    unfold ConvergesTo
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine Filter.eventually_atTop.2 ⟨(Finset.range (n + 1)).sup k, fun j hj => ?_⟩
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (bairePointMetric_nonneg _ _)]
    refine lt_of_lt_of_le (bpm_lt_of_agree_4212 (n := n) (fun i hi => ?_)) hn.le
    exact (hk i j (le_trans (Finset.le_sup (f := k) (Finset.mem_range.2 (Nat.lt_succ_of_le hi))) hj)).symm

/-- The discrete metric `ρ_i` on `D(𝔪)` induces the discrete topology, so it is a metric on `D(𝔪)`.
(The hypothesis `𝔪 ≥ ℵ₀` is not needed for this.) -/
theorem isMetricOn_discreteMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) := by
  have _hm := h𝔪
  exact ⟨isMetric_discreteMetric _, metricTopology_discreteMetric _⟩

/-- Engelking 4.2.12. The space `B(𝔪) = [D(𝔪)]^{ℵ₀}`, realised as the product `∏ X_i` of countably many
copies of `D(𝔪)`, is metrizable (the claim obtained from Theorem 4.2.2). -/
theorem isMetrizable_nat_pi_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetrizable (ℕ → DiscreteSpace 𝔪) := by
  have hρ : ∀ _ : ℕ, IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) :=
    fun _ => isMetricOn_discreteMetric_discreteSpace 𝔪 h𝔪
  have hb : ∀ (_ : ℕ) (x y : DiscreteSpace 𝔪), discreteMetric (DiscreteSpace 𝔪) x y ≤ 1 :=
    fun _ x y => by unfold discreteMetric; split_ifs <;> norm_num
  exact ⟨_, isMetric_productMetric' (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb,
    metricTopology_productMetric_eq_pi (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb⟩

/-- Engelking 4.2.12. Every mapping of the discrete set `ℕ` into `D(𝔪)` is continuous, so the set of
continuous mappings `[D(𝔪)]^{ℵ₀}` is the whole set of functions `ℕ → D(𝔪)`, which is the product `∏ X_i`
as a set. -/
theorem continuous_nat_to_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (f : ℕ → DiscreteSpace 𝔪) :
    Continuous f := by
  have _hm := h𝔪
  exact continuous_of_discreteTopology

/-- Engelking 4.2.12, formula (2). The formula `σ(x, y) = Σ 2^{-i} ρ_i(x_i, y_i)` with each `ρ_i` the
discrete metric on `D(𝔪)` defines a metric on the product space `∏ X_i`, inducing its product topology. -/
theorem isMetricOn_productMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
      (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) := by
  have hρ : ∀ _ : ℕ, IsMetricOn (discreteMetric (DiscreteSpace 𝔪)) :=
    fun _ => isMetricOn_discreteMetric_discreteSpace 𝔪 h𝔪
  have hb : ∀ (_ : ℕ) (x y : DiscreteSpace 𝔪), discreteMetric (DiscreteSpace 𝔪) x y ≤ 1 :=
    fun _ x y => by unfold discreteMetric; split_ifs <;> norm_num
  exact ⟨isMetric_productMetric' (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb,
    metricTopology_productMetric_eq_pi (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪)) hρ hb⟩

/-- Engelking 4.2.12, formula (6). The function `ρ(x, y) = 1/k` (where `k` is the first index at which
`x` and `y` differ) for `x ≠ y`, and `ρ(x, x) = 0`, is a metric on the set `B(𝔪)`. -/
theorem isMetric_bairePointMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetric (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) := by
  have _hm := h𝔪
  exact isMetric_bairePointMetric

/-- Engelking 4.2.12. The metric of formula (6) is a metric on the space `B(𝔪)`: it induces the
product topology of `∏ X_i`. -/
theorem isMetricOn_bairePointMetric_discreteSpace (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪) :
    IsMetricOn (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) := by
  have hP := isMetricOn_productMetric_discreteSpace 𝔪 h𝔪
  have h1 : IsMetric (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) :=
    isMetric_bairePointMetric_discreteSpace 𝔪 h𝔪
  have hE : metricTopology (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ) =
      metricTopology (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
        (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) := by
    refine (equivalentMetrics_iff_same_convergence h1 hP.1).2 ?_
    intro x s
    have hR : ConvergesTo (productMetric (X := fun _ : ℕ => DiscreteSpace 𝔪)
        (fun _ : ℕ => discreteMetric (DiscreteSpace 𝔪))) s x ↔
        ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, s j i = x i :=
      (convergesTo_iff_nhds_4212 hP.1 s x).trans (by rw [hP.2]; exact tendsto_pi_iff_coord_4212 s x)
    exact (convergesTo_bpm_iff_coord_4212 s x).trans hR.symm
  exact ⟨h1, hE.trans hP.2⟩

/-- Engelking 4.2.12. A sequence `x^j` in `∏ X_i` converges to `x` in the product topology if and only if
for every coordinate `i` there is `k(i)` with `x^j_i = x_i` for all `j ≥ k(i)`. -/
theorem tendsto_nat_pi_discreteSpace_iff_coordinatewise (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (xs : ℕ → (ℕ → DiscreteSpace 𝔪)) (x : ℕ → DiscreteSpace 𝔪) :
    Filter.Tendsto xs Filter.atTop (𝓝 x) ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  have _hm := h𝔪
  exact tendsto_pi_iff_coord_4212 xs x

/-- Engelking 4.2.12. The same coordinatewise condition is necessary and sufficient for convergence of
`x^j` to `x` in the metric topology of the metric of formula (6) on `B(𝔪)`. -/
theorem tendsto_bairePointMetric_iff_coordinatewise (𝔪 : Cardinal.{u}) (h𝔪 : Cardinal.aleph0 ≤ 𝔪)
    (xs : ℕ → (ℕ → DiscreteSpace 𝔪)) (x : ℕ → DiscreteSpace 𝔪) :
    Filter.Tendsto xs Filter.atTop
        (@nhds _ (metricTopology (bairePointMetric : (ℕ → DiscreteSpace 𝔪) → (ℕ → DiscreteSpace 𝔪) → ℝ)) x) ↔
      ∀ i : ℕ, ∃ k : ℕ, ∀ j ≥ k, xs j i = x i := by
  have _hm := h𝔪
  exact (convergesTo_iff_nhds_4212 isMetric_bairePointMetric xs x).symm.trans
    (convergesTo_bpm_iff_coord_4212 xs x)

end Engelking
