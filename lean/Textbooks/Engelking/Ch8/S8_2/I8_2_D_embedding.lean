import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.embedding. For a uniformity `U` on `X` and a subset `M ⊆ X`, the inclusion map
`x ↦ x` from `M` (with the subspace uniformity) to `X` (with `U`) is uniformly continuous. -/
theorem embedding_isUniformlyContinuous {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (M : Set X) :
    IsUniformlyContinuous (subspaceUniformity U M) U (fun x : M => (x : X)) := by
  -- The hypothesis `hU` is not needed: the inclusion is uniformly continuous for any `U`.
  exact (fun _ : IsUniformity U => isUniformlyContinuous_subspaceVal M) hU

end Engelking
