import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_16
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch4.S4_1.I4_1_13
import Engelking.Ch4.S4_2.I4_2_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.2.9. A second-countable space is metrizable exactly when it is a regular space. -/
theorem isMetrizable_iff_isRegularSpace_of_secondCountable {X : Type u} [TopologicalSpace X]
    (hX : SecondCountable X) :
    IsMetrizable X ↔ IsRegularSpace X := by
  constructor
  · -- Metrizable spaces are regular (Mathlib gives `T3Space`).
    intro hM
    have hMS : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hM
    exact isRegularSpace_iff_t3Space.2 inferInstance
  · -- A second-countable regular space is `T₃`, hence metrizable by Urysohn's theorem.
    intro hR
    have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hR
    have hSC : SecondCountableTopology X := secondCountable_iff.1 hX
    exact isMetrizable_iff_metrizableSpace.2 inferInstance

end Engelking
