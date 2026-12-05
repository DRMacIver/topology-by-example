import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_10
import Engelking.Ch6.S6_1.I6_1_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.component-closed. The component of a point is a connected subspace: it is
`IsPreconnected`, which admits the empty set. -/
theorem isPreconnected_component_of_point {X : Type u} [TopologicalSpace X] (x : X) :
    IsPreconnected (connectedComponent x) :=
  -- The component is the union of all connected subspaces through `x`, which share the point `x`.
  isPreconnected_connectedComponent

/-- Engelking 6.1.D.component-closed. The component of a point is a closed subset of the space. -/
theorem isClosed_component_of_point {X : Type u} [TopologicalSpace X] (x : X) :
    IsClosed (connectedComponent x) := by
  -- The component `C` is connected, and by 6.1.11 so is its closure, since `C ⊆ cl C ⊆ cl C`.
  have hC : IsPreconnected (connectedComponent x) := isPreconnected_component_of_point x
  have hcl : IsPreconnected (closure (connectedComponent x)) :=
    isPreconnected_of_between_connected_closure hC (subset_closure) (subset_refl _)
  -- A connected set containing `x` lies in the component of `x`, and `x ∈ cl C`.
  have hsub : closure (connectedComponent x) ⊆ connectedComponent x :=
    hcl.subset_connectedComponent (subset_closure (mem_connectedComponent))
  exact isClosed_of_closure_subset hsub

end Engelking
