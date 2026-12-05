import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.4. In a Hausdorff space, a finite union of closed sets is compact (as a subspace)
exactly when each of the closed sets is compact. -/
theorem isCompact_iUnion_fin_iff {X : Type u} [TopologicalSpace X] [T2Space X] {k : ℕ}
    (F : Fin k → Set X) (hF : ∀ i, IsClosed (F i)) :
    IsCompact (⋃ i, F i) ↔ ∀ i, IsCompact (F i) := by
  constructor
  · -- each piece is a closed subset of the compact union, hence compact
    intro hU i
    exact hU.of_isClosed_subset (hF i) (subset_iUnion F i)
  · -- a finite union of compact sets is compact
    intro h
    exact isCompact_iUnion h

end Engelking
