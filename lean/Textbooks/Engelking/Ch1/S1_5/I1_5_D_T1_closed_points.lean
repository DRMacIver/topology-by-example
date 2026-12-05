import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.T1-closed-points. A topological space is a `T₁`-space exactly when every
singleton subset is closed. -/
theorem t1Space_iff_forall_isClosed_singleton {X : Type u} [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, IsClosed ({x} : Set X) := by
  constructor
  · -- In a `T₁`-space every singleton is closed.
    intro h x
    exact isClosed_singleton
  · -- Conversely, closed singletons give `T₁` directly: for `x₁ ≠ x₂`, the set
    -- `X \ {x₂}` is open, contains `x₁` and misses `x₂`.
    intro h
    exact ⟨fun x => h x⟩

end Engelking
