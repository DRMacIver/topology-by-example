import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.embedding-closed-open-iff-subspace. The inclusion embedding of a subspace `M`
into `X` is a closed embedding exactly when `M` is a closed subset of `X`. -/
theorem isClosedEmbedding_subtypeVal_iff_isClosed {M : Set X} :
    IsClosedEmbedding (Subtype.val : M → X) ↔ IsClosed M := by
  constructor
  · intro h
    simpa using h.isClosed_range
  · exact fun h => h.isClosedEmbedding_subtypeVal

/-- Engelking 2.1.D.embedding-closed-open-iff-subspace. The inclusion embedding of a subspace `M`
into `X` is an open embedding exactly when `M` is an open subset of `X`. -/
theorem isOpenEmbedding_subtypeVal_iff_isOpen {M : Set X} :
    IsOpenEmbedding (Subtype.val : M → X) ↔ IsOpen M := by
  constructor
  · intro h
    simpa using h.isOpen_range
  · exact fun h => h.isOpenEmbedding_subtypeVal

end Engelking
