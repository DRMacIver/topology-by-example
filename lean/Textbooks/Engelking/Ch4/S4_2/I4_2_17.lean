import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- The sup distance dominates each pointwise distance, for continuous maps from a compact space. -/
private lemma dist_le_supMetric_cs {X Y : Type u} [TopologicalSpace X] [CompactSpace X] [MetricSpace Y]
    (f g : C(X, Y)) (x : X) : dist (f x) (g x) ≤ supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) := by
  have hc : Continuous fun x => dist (f x) (g x) :=
    continuous_dist.comp (f.continuous.prodMk g.continuous)
  exact le_ciSup (isCompact_range hc).bddAbove x

/-- A sup distance bounded pointwise by a nonnegative `r` is at most `r`. -/
private lemma supMetric_le_of_forall {X Y : Type u} [MetricSpace Y] (f g : X → Y) {r : ℝ} (hr : 0 ≤ r)
    (h : ∀ x, dist (f x) (g x) ≤ r) : supMetric (dist : Y → Y → ℝ) f g ≤ r :=
  Real.iSup_le h hr

/-- Core of 4.2.17 for a fixed metric space structure on `Y`. -/
private lemma supTopology_eq_compactOpen_metric {X Y : Type u} [TopologicalSpace X] [CompactSpace X]
    [MetricSpace Y] :
    supTopology (X := X) (Y := Y) dist = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  apply le_antisymm
  · -- every compact-open subbasic set is sup-open
    rw [ContinuousMap.compactOpen_eq]
    apply le_generateFrom
    rintro _ ⟨K, hK, W, hW, rfl⟩
    have hK' : IsCompact K := hK
    have hW' : IsOpen W := hW
    refine isOpen_metricTopology_iff.2 ?_
    intro f hf
    have hcomp : IsCompact ((f : X → Y) '' K) := hK'.image f.continuous
    have hsubW : (f : X → Y) '' K ⊆ W := by
      rintro _ ⟨x, hx, rfl⟩
      exact hf hx
    obtain ⟨δ, hδ, hthick⟩ := hcomp.exists_thickening_subset_open hW' hsubW
    refine ⟨δ, hδ, fun g hg x hx => ?_⟩
    have hg' : supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) < δ := hg
    apply hthick
    exact Metric.mem_thickening_iff.2 ⟨(f : X → Y) x, mem_image_of_mem _ hx,
      by rw [dist_comm]; exact lt_of_le_of_lt (dist_le_supMetric_cs f g x) hg'⟩

  · -- every sup-open set is compact-open open
    intro U hU
    have hU' : ∀ f ∈ U, ∃ r > 0, ∀ g : C(X, Y), supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) < r → g ∈ U :=
      isOpen_metricTopology_iff.1 hU
    rw [isOpen_iff_forall_mem_open]
    intro f hf
    obtain ⟨r, hr, hball⟩ := hU' f hf
    have hUo : ∀ x : X, IsOpen (f ⁻¹' Metric.ball (f x) (r / 4)) :=
      fun x => Metric.isOpen_ball.preimage f.continuous
    have hcov : (univ : Set X) ⊆ ⋃ x, f ⁻¹' Metric.ball (f x) (r / 4) := fun x _ => by
      simp only [mem_iUnion, mem_preimage]
      exact ⟨x, Metric.mem_ball_self (by linarith)⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
      (fun x : X => f ⁻¹' Metric.ball (f x) (r / 4)) hUo hcov
    let V : Set C(X, Y) := ⋂ x ∈ t,
      {g : C(X, Y) | MapsTo g (closure (f ⁻¹' Metric.ball (f x) (r / 4))) (Metric.ball (f x) (r / 3))}
    have hVo : IsOpen V := by
      refine isOpen_biInter_finset fun x _ => ContinuousMap.isOpen_setOfPred_mapsTo ?_ Metric.isOpen_ball
      exact isClosed_closure.isCompact
    have hfV : f ∈ V := by
      simp only [V, mem_iInter₂, mem_ofPred_eq]
      intro x _ y hy
      have hsub : closure (f ⁻¹' Metric.ball (f x) (r / 4)) ⊆ f ⁻¹' Metric.closedBall (f x) (r / 4) :=
        closure_minimal (fun y hy => Metric.ball_subset_closedBall hy)
          (Metric.isClosed_closedBall.preimage f.continuous)
      have h1 : dist (f y) (f x) ≤ r / 4 := Metric.mem_closedBall.1 (hsub hy)
      exact Metric.mem_ball.2 (by linarith)
    have hVU : V ⊆ U := by
      intro g hg
      apply hball g
      have hgx : ∀ x, dist (f x) (g x) ≤ 2 * r / 3 := by
        intro x
        obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ x))
        have hgi : g x ∈ Metric.ball (f i) (r / 3) := by
          have hg' : g ∈ V := hg
          simp only [V, mem_iInter₂, mem_ofPred_eq] at hg'
          exact hg' i hi (subset_closure hxi)
        have hxi' : dist (f x) (f i) < r / 4 := Metric.mem_ball.1 hxi
        have hgi' : dist (g x) (f i) < r / 3 := Metric.mem_ball.1 hgi
        linarith [dist_triangle (f x) (f i) (g x), dist_comm (f i) (g x)]
      calc supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y) ≤ 2 * r / 3 :=
            supMetric_le_of_forall _ _ (by positivity) hgx
        _ < r := by linarith
    exact ⟨V, hVU, hVo, hfV⟩
/-- Engelking 4.2.17. For a compact space `X` and a metrizable space `Y` with a metric `ρ` inducing its
topology, the topology on `Y^X` induced by the sup metric `ρ̂` is the compact-open topology. -/
theorem supTopology_eq_compactOpen {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : IsMetrizable Y) (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) :
    supTopology (X := X) (Y := Y) ρ = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  have _ : IsMetrizable Y := hY
  have : CompactSpace X := hX.2
  obtain ⟨hP, hτ⟩ := hρ
  obtain ⟨m, rfl, ht⟩ : ∃ m : MetricSpace Y,
      ρ = (fun a b => @dist Y m.toPseudoMetricSpace.toDist a b) ∧
        m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace Y› :=
    ⟨hP.toMetricSpace, rfl, (IsMetric.toMetricSpace_topology hP).trans hτ⟩
  subst ht
  exact supTopology_eq_compactOpen_metric

/-- Engelking 4.2.17. For a compact space `X` and a metrizable space `Y`, the topology on `Y^X` induced by
the sup metric does not depend on which metric `ρ` on `Y` (inducing the topology of `Y`) is used. -/
theorem supTopology_indep_of_metric {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hY : IsMetrizable Y) (ρ σ : Y → Y → ℝ) (hρ : IsMetricOn ρ)
    (hσ : IsMetricOn σ) :
    supTopology (X := X) (Y := Y) ρ = supTopology (X := X) (Y := Y) σ :=
  (supTopology_eq_compactOpen hX hY ρ hρ).trans (supTopology_eq_compactOpen hX hY σ hσ).symm

end Engelking
