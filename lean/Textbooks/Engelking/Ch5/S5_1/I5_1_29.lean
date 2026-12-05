import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_28
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.29. A closed subspace of a paracompact space is paracompact: if `X` is paracompact
and `M ⊆ X` is closed, then the subspace `M` is paracompact. -/
theorem isParacompact_of_isClosed_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (M : Set X) (hM : IsClosed M) :
    IsParacompact ↥M := by
  -- A closed set is an `F_σ`-set (take the constant sequence), so 5.1.28 applies.
  exact isParacompact_of_isFsigma_subset hX M (IsClosed.isFsigma hM)

end Engelking
