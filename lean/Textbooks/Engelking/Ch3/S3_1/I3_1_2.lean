import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.2. A closed subset of a compact space, with the subspace topology, is again a
compact space. -/
theorem isCompactSpace_subtype_of_isClosed {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) {M : Set X} (hM : IsClosed M) :
    Engelking.IsCompactSpace ↥M := by
  obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 hX
  have := hT
  have := hC
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hM.isCompact⟩

end Engelking
