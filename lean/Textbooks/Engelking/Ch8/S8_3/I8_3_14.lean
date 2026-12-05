import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_3.I4_3_27
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.14. A uniformity on a compact uniform space (the topology it induces is compact) is totally bounded. -/
theorem isTotallyBoundedUniform_of_isCompactUniform {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hc : IsCompactUniform U) :
    IsTotallyBoundedUniform U := by
  -- Compactness of the induced topology gives compactness of the whole space, and a compact subset of a
  -- uniform space is totally bounded; the bridge lemma translates this back to Engelking's notion.
  rw [isTotallyBoundedUniform_iff hU]
  have hcs : @CompactSpace X (topOfUniformity U hU) := (isCompactUniform_iff_compactSpace hU).1 hc
  have hcomp : @IsCompact X hU.uniformSpace.toTopologicalSpace univ :=
    @isCompact_univ X (topOfUniformity U hU) hcs
  exact @IsCompact.totallyBounded X hU.uniformSpace univ hcomp

end Engelking
