import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_2
import Engelking.Ch3.S3_1.I3_1_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.9. Every compact space (Hausdorff and quasi-compact) is a normal space. -/
theorem isNormalSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : Engelking.IsCompactSpace X) : Engelking.IsNormalSpace X := by
  -- Unpack the compact space into its Hausdorff and quasi-compact parts.
  obtain ⟨hT, hC⟩ := isCompactSpace_iff.1 hX
  have := hT
  have := hC
  -- T1 comes from Hausdorff. For disjoint closed sets, both are compact (closed in a compact
  -- space), so the separation for disjoint compact sets in a Hausdorff space applies.
  refine ⟨inferInstance, fun A B hA hB hd => ?_⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    isCompact_isCompact_separated_of_t2Space hA.isCompact hB.isCompact hd
  exact ⟨U, V, hU, hV, hAU, hBV, hUV⟩

end Engelking
