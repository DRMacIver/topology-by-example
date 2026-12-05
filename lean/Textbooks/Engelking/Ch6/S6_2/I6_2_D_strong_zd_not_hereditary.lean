import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.strong-zd-not-hereditary (cited from the last paragraph of Example 6.2.20 and
Problem 7.4.6, not proved here). Strong zero-dimensionality is not a hereditary property: some
strongly zero-dimensional space has a non-empty subspace that is not strongly zero-dimensional.
Hereditary is read over non-empty subsets, since strong zero-dimensionality already requires
non-emptiness. -/
def Cited.isStronglyZeroDimensional_not_hereditary : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsStronglyZeroDimensional X →
      ∀ A : Set X, A.Nonempty → IsStronglyZeroDimensional ↥A

end Engelking
