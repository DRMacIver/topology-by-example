import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.functionally-closed-is-closed. Every functionally closed subset of a space
is closed in that space. -/
theorem isClosed_of_isFunctionallyClosed (X : Type u) [TopologicalSpace X] (A : Set X)
    (h : IsFunctionallyClosed A) :
    IsClosed A := by
  -- A is the preimage of the closed point {0} under a continuous map, hence closed.
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

end Engelking
