import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

-- Helper: on a compact metric space, a continuous map to a metric space is uniformly continuous
-- for the given metrics (Heine-Cantor, which is the book's Lebesgue-number argument).
private theorem uniformlyContinuous_dist_of_compact {X Y : Type u}
    [PseudoMetricSpace X] [PseudoMetricSpace Y] [CompactSpace X] {f : X → Y} (hf : Continuous f) :
    UniformlyContinuousWrt (dist : X → X → ℝ) (dist : Y → Y → ℝ) f :=
  uniformlyContinuousWrt_dist_iff.mpr (CompactSpace.uniformContinuous_of_continuous hf)

/-- Engelking 4.3.32. A continuous map from a compact metrizable space to a metrizable space is
uniformly continuous with respect to any metrics on the two spaces that induce their topologies.
Here `IsMetricOn ρ` says that `ρ` is a metric on the set `X` whose metric topology is the given
topology of `X`, and `UniformlyContinuousWrt ρ σ f` is uniform continuity in the sense of 4.1.D. -/
theorem uniformlyContinuousWrt_of_continuous_compactMetrizable {X Y : Type u}
    [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y)
    (f : X → Y) (hf : Continuous f)
    (ρ : X → X → ℝ) (hρ : IsMetricOn ρ)
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) :
    UniformlyContinuousWrt ρ σ f := by
  -- The metrics `ρ`, `σ` below already witness metrizability, so `hX` and `hY` are not needed.
  have _hXY : IsMetrizable X ∧ IsMetrizable Y := ⟨hX, hY⟩
  -- The metric spaces `(X, ρ)` and `(Y, σ)` carry the given topologies.
  have hXt : hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      = ‹TopologicalSpace X› :=
    (hρ.1.toMetricSpace_topology).trans hρ.2
  have hYt : hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      = ‹TopologicalSpace Y› :=
    (hσ.1.toMetricSpace_topology).trans hσ.2
  have hcX : @CompactSpace X
      hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace := by
    rw [hXt]
    infer_instance
  have hfc : @Continuous X Y
      hρ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace
      hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace f := by
    rw [hXt, hYt]
    exact hf
  exact @uniformlyContinuous_dist_of_compact X Y hρ.1.toMetricSpace.toPseudoMetricSpace
    hσ.1.toMetricSpace.toPseudoMetricSpace hcX f hfc

end Engelking
