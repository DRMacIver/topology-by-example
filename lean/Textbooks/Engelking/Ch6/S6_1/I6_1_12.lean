import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.12. If a topological space contains a connected dense subspace, then the space itself
is connected. Here the subspace is a connected subset `A` that is dense in `X`, and "connected" is
`PreconnectedSpace` for the space and `IsPreconnected` for the subset. -/
theorem preconnectedSpace_of_isPreconnected_dense {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : IsPreconnected A) (hdense : Dense A) :
    PreconnectedSpace X := by
  -- The closure of a dense set is the whole space, and the closure of a connected set is connected.
  rw [preconnectedSpace_iff_univ, ← hdense.closure_eq]
  exact hA.closure

end Engelking
