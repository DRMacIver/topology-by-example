import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

/-- Engelking 1.4.2. Every mapping out of a discrete space is continuous. -/
theorem continuous_of_discreteTopology {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [DiscreteTopology X] (f : X → Y) : Continuous f := by
  -- Every open set of a discrete space is open, so every preimage is open.
  exact _root_.continuous_of_discreteTopology

/-- Engelking 1.4.2. Every mapping into an anti-discrete space is continuous. The anti-discrete
topology on `Y` is the topology `⊤`. -/
theorem continuous_of_antiDiscrete_codomain {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hY : (inferInstance : TopologicalSpace Y) = ⊤) (f : X → Y) : Continuous f := by
  -- The codomain carries the indiscrete topology `⊤`, so every map into it is continuous.
  have : IndiscreteTopology Y := ⟨hY⟩
  exact _root_.continuous_of_indiscreteTopology

end Engelking
