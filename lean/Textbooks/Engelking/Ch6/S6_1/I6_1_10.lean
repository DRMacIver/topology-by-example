import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.10. If a family of connected subspaces of a space has a common point, then the union
of the family is connected. -/
theorem isPreconnected_iUnion_of_nonempty_iInter {X : Type u} [TopologicalSpace X] {S : Type v}
    (C : S → Set X) (hC : ∀ s : S, IsPreconnected (C s))
    (h : (⋂ s : S, C s).Nonempty) :
    IsPreconnected (⋃ s : S, C s) := by
  -- Take a point x common to all the C s. Each C s is connected and contains x, so the union
  -- of the family is connected (the standard "chain of connected sets through a point" argument,
  -- packaged in Mathlib as `isPreconnected_iUnion`).
  exact isPreconnected_iUnion h hC

end Engelking
