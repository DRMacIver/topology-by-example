import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hd-components. A space is hereditarily disconnected (Mathlib's
`TotallyDisconnectedSpace`) if and only if the component of every point is the singleton of that point. -/
theorem totallyDisconnectedSpace_iff_connectedComponent_eq_singleton
    {X : Type u} [TopologicalSpace X] :
    TotallyDisconnectedSpace X ↔ ∀ x : X, connectedComponent x = {x} := by
  -- Mathlib's `TotallyDisconnectedSpace` is the book's hereditary disconnectedness,
  -- and its characterisation through singleton components is exactly the claim.
  exact totallyDisconnectedSpace_iff_connectedComponent_singleton

end Engelking
