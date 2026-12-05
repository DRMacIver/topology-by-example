import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hd-T1. Every hereditarily disconnected space (Mathlib's `TotallyDisconnectedSpace`,
the glossary form of 6.2.D.hereditarily-disconnected) is a `T₁`-space. -/
theorem t1Space_of_hereditarilyDisconnected {X : Type u} [TopologicalSpace X]
    (h : TotallyDisconnectedSpace X) : T1Space X := by
  -- Hereditary disconnectedness makes every connected component a singleton,
  -- and components are always closed.
  refine ⟨fun x => ?_⟩
  have hsing : connectedComponent x = {x} :=
    (totallyDisconnectedSpace_iff_connectedComponent_singleton.mp h) x
  rw [← hsing]
  exact isClosed_connectedComponent

end Engelking
