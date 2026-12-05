import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_2
import Engelking.Ch3.S3_1.I3_1_8

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.2.D.hereditary. A closed subspace of a compact space is compact
(the first half of the hereditary property of compactness, from 3.1.2). -/
theorem isCompactSpace_subtype_of_isClosed' {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (F : Set X) (hF : IsClosed F) :
    IsCompactSpace F :=
  -- Engelking 3.1.2 gives exactly this: a closed subset of a compact space is compact.
  Engelking.isCompactSpace_subtype_of_isClosed hX hF

/-- Engelking 3.2.D.hereditary. In a Hausdorff space, a compact subspace is closed
(the converse half of the hereditary property: compactness is inherited only by closed
subspaces, from 3.1.8). The ambient space is only assumed Hausdorff, as in the book. -/
theorem isClosed_of_isCompact_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    (A : Set X) (hA : IsCompact A) :
    IsClosed A :=
  -- Engelking 3.1.8 gives exactly this: compact subsets of a Hausdorff space are closed.
  Engelking.isClosed_of_isCompact_of_t2Space hA

end Engelking
