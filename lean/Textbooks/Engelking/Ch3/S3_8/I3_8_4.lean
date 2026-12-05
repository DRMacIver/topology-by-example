import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.4. Every closed subspace of a Lindelöf space is a Lindelöf space. The subspace
is given by a closed set `M` of `X`, with its subspace topology. -/
theorem isLindelofSpace_closed_subspace {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) (M : Set X) (hM : IsClosed M) :
    IsLindelofSpace ↥M := by
  -- Pass to the Mathlib form (T3 plus Lindelöf); both properties pass to closed subspaces.
  rw [isLindelofSpace_iff_mathlib] at hX ⊢
  obtain ⟨hT, hL⟩ := hX
  have := hT
  have := hL
  exact ⟨inferInstance, hM.isClosedEmbedding_subtypeVal.LindelofSpace⟩

end Engelking
