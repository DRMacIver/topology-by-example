import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hereditarily-meaning-remark. In the disconnectedness context, "hereditarily" does not carry
its general meaning (every subspace has the property). Under that general meaning, no space is disconnected in
the sense of every subspace being disconnected: for every space `X` some subset of `X` is connected. -/
theorem not_forall_subspace_disconnected {X : Type u} [TopologicalSpace X] :
    ¬ (∀ A : Set X, ¬ IsPreconnected A) := by
  -- The empty subset is connected in Mathlib's sense, so the universal claim fails.
  intro h
  exact h ∅ isPreconnected_empty

end Engelking
