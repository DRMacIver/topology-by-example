import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_9
import Engelking.Ch3.S3_10.I3_10_13
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.14. The product of a countably compact space and a compact space is countably compact. -/
theorem isCountablyCompactSpace_prod_of_isCountablyCompactSpace_isCompactSpace
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsCountablyCompactSpace X) (hY : IsCompactSpace Y) :
    IsCountablyCompactSpace (X × Y) := by
  -- A compact space is Hausdorff, so it is a k-space: it is locally compact (hence a k-space
  -- by 3.3.D.lc-is-k), and it is countably compact (by the glossary bridge for compact spaces).
  have : T2Space Y := hY.1
  have : CompactSpace Y := hY.2
  have hloc : IsLocallyCompactSpace Y :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hk : IsKSpace Y := isKSpace_of_isLocallyCompactSpace hloc
  exact isCountablyCompactSpace_prod hX hY.isCountablyCompactSpace hk

end Engelking
