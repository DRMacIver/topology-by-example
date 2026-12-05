import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_4.I3_4_16
import Engelking.Ch4.S4_2.I4_2_17
open Set Topology
namespace Engelking

universe u

/-! Helpers. For a compact `X` and a metric space `Y`, the sup metric on `C(X, Y)` is the
metric of Mathlib's `ContinuousMap` metric instance, so its topology is the compact-open topology.
Separability then follows from second countability of `X` and `Y`. -/

/-- For a compact `X` and a metric space `Y`, the topology induced by the sup distance on `C(X, Y)`
is the compact-open topology. -/
private lemma metricTopology_supMetric_eq_compactOpen {X Y : Type u} [TopologicalSpace X]
    [CompactSpace X] [MetricSpace Y] :
    metricTopology (fun f g : C(X, Y) => supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y)) =
      ContinuousMap.compactOpen := by
  have hd : (fun f g : C(X, Y) => supMetric (dist : Y → Y → ℝ) (f : X → Y) (g : X → Y)) =
      fun f g : C(X, Y) => dist f g := by
    funext f g
    unfold supMetric
    exact ContinuousMap.dist_eq_iSup.symm
  rw [hd]
  exact metricTopology_dist

/-- Engelking 4.2.18. For a compact metrizable space `X` and a separable metric space `(Y, ρ)`,
the space `Y^X` (the continuous maps `X → Y`) with the topology induced by the sup metric `ρ̂`
is separable. -/
theorem separable_supTopology_of_isCompact_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCompactSpace X) (hXm : IsMetrizable X)
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ) (hY : Separable Y) :
    @Separable C(X, Y) (supTopology (X := X) (Y := Y) ρ) := by
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  -- the topology of `Y` is the one induced by the metric `ρ`
  have H : ‹TopologicalSpace Y› = (hρ.1.toMetricSpace).toUniformSpace.toTopologicalSpace :=
    ((IsMetric.toMetricSpace_topology hρ.1).trans hρ.2).symm
  let M : MetricSpace Y := (hρ.1.toMetricSpace).replaceTopology H
  have key : supTopology (X := X) (Y := Y) ρ = (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) :=
    @metricTopology_supMetric_eq_compactOpen X Y _ _ M
  rw [key]
  have : TopologicalSpace.SeparableSpace Y := separable_iff.1 hY
  have : TopologicalSpace.MetrizableSpace Y := (isMetrizable_iff_metrizableSpace).1 ⟨ρ, hρ⟩
  have : TopologicalSpace.MetrizableSpace X := (isMetrizable_iff_metrizableSpace).1 hXm
  have : SecondCountableTopology Y := inferInstance
  have : SecondCountableTopology X := inferInstance
  exact separable_iff.2 inferInstance

end Engelking
