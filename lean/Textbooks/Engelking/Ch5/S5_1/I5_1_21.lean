import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_10.I3_10_16
import Engelking.Ch3.S3_1.I3_1_27_b
import Engelking.Ch5.S5_1.I5_1_20
import Engelking.Ch5.S5_1.I5_1_D_countably_compact_normal_is_cwn
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.21. The space of all countable ordinals `W₀` (the subspace `ordinalW0` of `OrdinalW`) is not paracompact. -/
theorem ordinalW0_not_isParacompact : ¬ IsParacompact ↥ordinalW0 := by
  -- A paracompact countably compact space is compact (5.1.20), but `W₀` is not compact (3.10.16).
  intro h
  exact not_isCompactSpace_ordinalW0
    (isCompactSpace_of_isCountablyCompactSpace_of_isParacompact isCountablyCompactSpace_ordinalW0 h)

/-- Engelking 5.1.21. The space `W₀` is countably compact (the book's Example 3.10.16 for the subspace `ordinalW0`). -/
theorem ordinalW0_isCountablyCompact : IsCountablyCompactSpace ↥ordinalW0 :=
  isCountablyCompactSpace_ordinalW0

/-- Engelking 5.1.21. The space `W₀` is normal. -/
theorem ordinalW0_isNormal : IsNormalSpace ↥ordinalW0 :=
  ordinalW0_isNormalSpace

/-- Engelking 5.1.21. The space `W₀` is collectionwise normal: it is countably compact and normal, hence collectionwise normal. -/
theorem ordinalW0_isCollectionwiseNormal : IsCollectionwiseNormal ↥ordinalW0 :=
  isCollectionwiseNormal_of_isCountablyCompactSpace_of_isNormalSpace
    ordinalW0_isCountablyCompact ordinalW0_isNormal

end Engelking
