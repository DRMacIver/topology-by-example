import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_6.I2_6_12
import Engelking.Ch3.S3_4.I3_4_1
import Engelking.Ch4.S4_1.I4_1_14
import Engelking.Ch4.S4_2.I4_2_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.16. Let `X` be any topological space and `(Y, ρ)` a metric space whose metric
induces the topology of `Y`. If every continuous mapping of `X` into `(Y, ρ)` is bounded,
so that `B(X,(Y,ρ)) = Y^X`, then the topology on `Y^X` induced by the sup metric `ρ̂` is finer than
the compact-open topology. -/
theorem supTopology_le_compactOpen {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetricOn ρ)
    (hB : boundedContinuousMaps (X := X) (Y := Y) ρ = Set.univ) :
    supTopology (X := X) (Y := Y) ρ ≤ (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  -- The sup topology is admissible by 4.2.15, and the compact-open topology is proper by 3.4.1.
  -- By 2.6.12(iii), an admissible topology is finer than any proper one.
  exact finer_iff_le.1
    (finer_of_isProperTopology_of_isAdmissibleTopology (isProperTopology_compactOpen X Y)
      (isAdmissibleTopology_supTopology ρ hρ hB))

end Engelking
