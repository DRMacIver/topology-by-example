import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.quasi-component-closed. Every quasi-component of a topological space is a closed
subset of the space. Here `quasiComponent x` is the glossary's quasi-component of the point `x`. -/
theorem quasiComponent_isClosed_forall {X : Type u} [TopologicalSpace X] :
    ∀ x : X, IsClosed (quasiComponent x) := by
  -- The quasi-component of `x` is the intersection of the clopen sets containing `x`,
  -- and each of those is closed, so the intersection is closed.
  intro x
  exact isClosed_sInter fun _ hF => hF.1.isClosed

end Engelking
