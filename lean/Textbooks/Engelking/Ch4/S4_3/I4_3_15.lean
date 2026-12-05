import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- A metrizable space carries a metric whose topology is the given one. -/
private theorem exists_metric_topology_eq {X : Type u} [t : TopologicalSpace X] (h : IsMetrizable X) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t := by
  obtain ⟨ρ, hρ, hτ⟩ := h
  exact ⟨hρ.toMetricSpace, (IsMetric.toMetricSpace_topology hρ).trans hτ⟩

/-- Engelking 4.3.15. Every metrizable space is embeddable in a completely metrizable space: for a
metrizable space `X` there is a completely metrizable space `Y` and a homeomorphic embedding of `X`
into `Y`. -/
theorem exists_completelyMetrizable_of_isMetrizable (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), TopologicalSpace.IsCompletelyMetrizableSpace Y ∧ IsEmbeddableIn X Y := by
  -- Take the metric compatible with the topology and pass to its completion: the completion of
  -- a metric space is complete and contains the original space as an isometric dense subspace.
  obtain ⟨m, rfl⟩ := exists_metric_topology_eq hX
  refine ⟨UniformSpace.Completion X, inferInstance, ⟨⟨inferInstance, rfl, inferInstance⟩⟩, ?_⟩
  exact ⟨(↑), (UniformSpace.Completion.isUniformEmbedding_coe X).isEmbedding⟩

end Engelking
