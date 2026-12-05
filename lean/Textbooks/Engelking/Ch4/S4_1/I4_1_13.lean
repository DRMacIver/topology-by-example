import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_19
import Engelking.Ch4.S4_1.I4_1_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.13. A metrizable space is perfectly normal (normal, with every closed set a
`G_δ`-set). Stated with `IsMetrizable` and `IsPerfectlyNormal` from the glossary. -/
theorem isPerfectlyNormal_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : IsPerfectlyNormal X := by
  -- A metrizable space is `T₁` and normal (Mathlib), and every closed set is a `G_δ`-set by 4.1.12.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact ⟨isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun F hF => isGδ_of_isClosed_of_isMetrizable hX hF⟩

end Engelking
