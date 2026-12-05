import Engelking.Glossary.Ch4
open Set Topology

/-!
Engelking 4.1.R.uniform-continuity-not-topological. The closing sentence of the remark places the
concept of uniform continuity in the theory of uniform spaces (Chapter 8; Exercise 8.1.A(a) and
Problem 8.5.19(a)). That sentence points to where the theory is developed and is not a
mathematical claim, so it is not formalized as a declaration here. The declarations below cover
the remark's mathematical content: uniform continuity depends on the chosen metrics.
-/

namespace Engelking

universe u

/-- Engelking 4.1.R.uniform-continuity-not-topological (local construction): the metric
`|arctan x − arctan y|` on `ℝ`. It is not in the glossary; the remark uses it to exhibit a second
metric on `ℝ` that induces the usual topology. -/
-- LOCAL DEF
noncomputable def arctanMetric (x y : ℝ) : ℝ := |Real.arctan x - Real.arctan y|

/-- Helper: `arctan` is 1-Lipschitz, on ordered pairs. -/
private theorem abs_arctan_sub_le_of_le {x y : ℝ} (hxy : x ≤ y) :
    |Real.arctan y - Real.arctan x| ≤ |y - x| := by
  have hd : ∀ t : ℝ, deriv Real.arctan t ≤ 1 := fun t => by
    rw [(Real.hasDerivAt_arctan t).deriv]
    exact (div_le_one (by positivity)).2 (by linarith [sq_nonneg t])
  have key := image_sub_le_mul_sub_of_deriv_le Real.differentiable_arctan hd hxy
  rw [abs_of_nonneg (sub_nonneg.2 (Real.arctan_mono hxy)), abs_of_nonneg (sub_nonneg.2 hxy)]
  linarith

/-- Helper: `arctan` is 1-Lipschitz. -/
private theorem abs_arctan_sub_le (x y : ℝ) :
    |Real.arctan x - Real.arctan y| ≤ |x - y| := by
  rcases le_total x y with h | h
  · rw [abs_sub_comm (Real.arctan x) (Real.arctan y), abs_sub_comm x y]
    exact abs_arctan_sub_le_of_le h
  · exact abs_arctan_sub_le_of_le h

/-- Helper: the topology of `dist ∘ g` equals the topology of `arctanMetric ∘ g`, for any map
`g` into `ℝ`. Both are characterised by the same open-ball condition, using that `arctan` and
`tan` are continuous and inverse to each other. -/
private theorem metricTopology_dist_comp_eq_arctan {α : Type*} (g : α → ℝ) :
    metricTopology (fun x y : α => dist (g x) (g y)) =
      metricTopology (fun x y : α => arctanMetric (g x) (g y)) := by
  ext U
  simp only [isOpen_metricTopology_iff, arctanMetric]
  constructor
  · intro h x hx
    obtain ⟨r, hr, hU⟩ := h x hx
    have hcont : ContinuousAt Real.tan (Real.arctan (g x)) :=
      Real.continuousAt_tan.2 (Real.cos_arctan_pos _).ne'
    obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 hcont r hr
    refine ⟨δ, hδ, fun y hy => hU y ?_⟩
    have hyx : dist (Real.arctan (g y)) (Real.arctan (g x)) < δ := by
      rw [Real.dist_eq, abs_sub_comm]
      exact hy
    have h1 := hδ' hyx
    rw [Real.tan_arctan, Real.tan_arctan, Real.dist_eq] at h1
    rw [Real.dist_eq, abs_sub_comm]
    exact h1
  · intro h x hx
    obtain ⟨s, hs, hU⟩ := h x hx
    have hcont : ContinuousAt Real.arctan (g x) := Real.continuous_arctan.continuousAt
    obtain ⟨δ, hδ, hδ'⟩ := Metric.continuousAt_iff.1 hcont s hs
    refine ⟨δ, hδ, fun y hy => hU y ?_⟩
    have hyx : dist (g y) (g x) < δ := by
      rw [dist_comm]
      exact hy
    have h2 := hδ' hyx
    rw [Real.dist_eq] at h2
    rw [abs_sub_comm]
    exact h2

/-- Helper: a metric on `ℝ` pulled back along `ULift.down` is a metric on `ULift ℝ`. -/
private theorem isMetric_comp_down {ρ : ℝ → ℝ → ℝ} (h : IsMetric ρ) :
    IsMetric (fun x y : ULift.{u} ℝ => ρ x.down y.down) := by
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := h
  exact ⟨⟨fun x => h1 x.down, fun x y => h2 x.down y.down, fun x y => h3 x.down y.down,
    fun x y z => h4 x.down y.down z.down⟩, fun x y hxy => ULift.ext (h5 x.down y.down hxy)⟩

/-- Engelking 4.1.R.uniform-continuity-not-topological: the arctangent metric is a metric on `ℝ`. -/
theorem isMetric_arctanMetric : IsMetric arctanMetric := by
  refine ⟨⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩, fun x y h => ?_⟩
  · unfold arctanMetric
    simp
  · unfold arctanMetric
    exact abs_nonneg _
  · unfold arctanMetric
    exact abs_sub_comm _ _
  · unfold arctanMetric
    exact abs_sub_le _ _ _
  · unfold arctanMetric at h
    have h' : Real.arctan x - Real.arctan y = 0 := abs_eq_zero.1 h
    exact Real.arctan_injective (sub_eq_zero.1 h')

/-- Engelking 4.1.R.uniform-continuity-not-topological: the arctangent metric induces the same
topology on `ℝ` as the usual metric, so the two metrics are equivalent. -/
theorem equivalentMetrics_dist_arctanMetric :
    EquivalentMetrics (dist : ℝ → ℝ → ℝ) arctanMetric := by
  unfold EquivalentMetrics
  exact metricTopology_dist_comp_eq_arctan id

/-- Engelking 4.1.R.uniform-continuity-not-topological: the identity of `ℝ` is uniformly continuous
from the usual metric to the arctangent metric. -/
theorem uniformlyContinuousWrt_id_dist_arctanMetric :
    UniformlyContinuousWrt (dist : ℝ → ℝ → ℝ) arctanMetric id := by
  unfold UniformlyContinuousWrt
  intro ε hε
  refine ⟨ε, hε, fun x x' h => ?_⟩
  rw [Real.dist_eq] at h
  unfold arctanMetric
  exact lt_of_le_of_lt (abs_arctan_sub_le x x') h

/-- Engelking 4.1.R.uniform-continuity-not-topological: the identity of `ℝ` is not uniformly
continuous from the arctangent metric to the usual metric, although the two metrics induce the
same topology. -/
theorem not_uniformlyContinuousWrt_id_arctanMetric_dist :
    ¬ UniformlyContinuousWrt arctanMetric (dist : ℝ → ℝ → ℝ) id := by
  unfold UniformlyContinuousWrt
  intro h
  obtain ⟨δ, hδ, hh⟩ := h 1 one_pos
  have hlim : Filter.Tendsto Real.arctan Filter.atTop (nhds (Real.pi / 2)) :=
    Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (Metric.tendsto_nhds.1 hlim (δ / 2) (half_pos hδ))
  have h1 : |Real.arctan N - Real.pi / 2| < δ / 2 := by
    have := hN N le_rfl
    rwa [Real.dist_eq] at this
  have h2 : |Real.arctan (N + 1) - Real.pi / 2| < δ / 2 := by
    have := hN (N + 1) (by linarith)
    rwa [Real.dist_eq] at this
  rw [abs_lt] at h1 h2
  have hlt : arctanMetric N (N + 1) < δ := by
    unfold arctanMetric
    rw [abs_lt]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  have hd := hh N (N + 1) hlt
  have hd1 : dist (id N) (id (N + 1)) = 1 := by
    show dist N (N + 1) = 1
    rw [Real.dist_eq, show N - (N + 1) = -1 by ring, abs_neg, abs_one]
  linarith

/-- Engelking 4.1.R.uniform-continuity-not-topological: uniform continuity of a map depends on the
metrics chosen, not only on the topology. There are spaces `X`, `Y` and metrics `ρ`, `σ` on `X`
that induce the same topology, and a metric `τ` on `Y`, such that a map `f : X → Y` is uniformly
continuous for `ρ` and `τ` but not for `σ` and `τ`. -/
theorem exists_uniformlyContinuous_depends_on_equivalent_metrics :
    ∃ (X : Type u) (ρ σ : X → X → ℝ) (Y : Type u) (τ : Y → Y → ℝ) (f : X → Y),
      IsMetric ρ ∧ IsMetric σ ∧ EquivalentMetrics ρ σ ∧ IsMetric τ ∧
        UniformlyContinuousWrt ρ τ f ∧ ¬ UniformlyContinuousWrt σ τ f := by
  refine ⟨ULift.{u} ℝ, fun x y => dist x.down y.down, fun x y => arctanMetric x.down y.down,
    ULift.{u} ℝ, fun x y => dist x.down y.down, id, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact isMetric_comp_down isMetric_dist
  · exact isMetric_comp_down isMetric_arctanMetric
  · exact metricTopology_dist_comp_eq_arctan ULift.down
  · exact isMetric_comp_down isMetric_dist
  · unfold UniformlyContinuousWrt
    intro ε hε
    exact ⟨ε, hε, fun x x' h => h⟩
  · intro h
    unfold UniformlyContinuousWrt at h
    refine not_uniformlyContinuousWrt_id_arctanMetric_dist ?_
    unfold UniformlyContinuousWrt
    intro ε hε
    obtain ⟨δ, hδ, hh⟩ := h ε hε
    exact ⟨δ, hδ, fun x x' hx => hh (ULift.up x) (ULift.up x') hx⟩

end Engelking
