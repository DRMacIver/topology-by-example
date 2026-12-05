import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_3
import Engelking.Ch4.S4_1.I4_1_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.P.countably-compact-lindelof. A countably compact metrizable space has the
Lindelöf property (regular, with every open cover having a countable subcover). Stated with
`IsMetrizable`, `IsCountablyCompactSpace` and `IsLindelofSpace` from the glossary. -/
theorem isLindelofSpace_of_isCountablyCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hc : IsCountablyCompactSpace X) :
    IsLindelofSpace X := by
  -- Pass to Mathlib's notions via the glossary bridges.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hCC : CountablyCompactSpace X := (isCountablyCompactSpace_iff.1 hc).2
  -- In a metrizable space a countably compact set is sequentially compact, hence compact
  -- (the Lindelöf property of metrizable spaces is then automatic for compact spaces).
  have hseq : IsSeqCompact (univ : Set X) := (isCountablyCompact_univ_iff.2 hCC).isSeqCompact
  have hcompact : IsCompact (univ : Set X) := hseq.isCompact
  have hlind : LindelofSpace X := isLindelof_univ_iff.1 hcompact.isLindelof
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, hlind⟩

end Engelking
