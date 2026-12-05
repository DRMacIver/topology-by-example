import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.4a. For any set `X`, the discrete metric (distance `1` between distinct
points, `0` between a point and itself) is a metric on `X`. -/
theorem discreteMetric_isMetric (X : Type u) : IsMetric (discreteMetric X) := by
  exact isMetric_discreteMetric X

/-- Engelking 4.1.4a. For the discrete metric on a set `X`, the open ball of radius `1` about
any point `x` is the singleton `{x}`. -/
theorem openBall_discreteMetric_one (X : Type u) (x : X) :
    openBall (discreteMetric X) x 1 = {x} := by
  ext y
  by_cases h : y = x
  · subst h
    simp [openBall, discreteMetric]
  · simp [openBall, discreteMetric, h, Ne.symm h]

/-- Engelking 4.1.4a. The topology induced by the discrete metric on a set `X` is the discrete
topology. -/
theorem discreteMetric_induces_discreteTopology (X : Type u) :
    @DiscreteTopology X (metricTopology (discreteMetric X)) := by
  rw [metricTopology_discreteMetric]
  exact discreteTopology_bot X

/-- Engelking 4.1.4a. Every discrete space is metrizable. -/
theorem isMetrizable_of_discreteTopology (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsMetrizable X := by
  refine ⟨discreteMetric X, isMetric_discreteMetric X, ?_⟩
  rw [metricTopology_discreteMetric]
  exact (DiscreteTopology.eq_bot).symm

end Engelking
