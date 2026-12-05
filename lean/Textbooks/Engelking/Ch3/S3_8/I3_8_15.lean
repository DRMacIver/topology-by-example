import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_12
import Engelking.Ch3.S3_8.I3_8_2
import Engelking.Ch3.S3_8.I3_8_14
open Set Topology
namespace Engelking

/-- Engelking 3.8.15. The product of the Sorgenfrey line with itself is not a normal space.
The product carries the ordinary product topology of the named Sorgenfrey topology. -/
theorem not_isNormalSpace_sorgenfreyLine_prod :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) :=
  sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace

/-- Engelking 3.8.15 (proof remark). The Cartesian product of two Lindelöf spaces need not be a
Lindelöf space: the property is not preserved by products in general. Stated for spaces in
universe `0`, where the Sorgenfrey line lives. -/
theorem not_forall_isLindelofSpace_prod :
    ¬ ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      IsLindelofSpace X → IsLindelofSpace Y → IsLindelofSpace (X × Y) := by
  intro h
  -- Take two copies of the Lindelöf Sorgenfrey line. If their product were Lindelöf it would be
  -- normal by 3.8.2, contradicting the previous theorem.
  have hL : IsLindelofSpace (SorgenfreyLine × SorgenfreyLine) :=
    h SorgenfreyLine SorgenfreyLine isLindelofSpace_sorgenfreyLine isLindelofSpace_sorgenfreyLine
  exact not_isNormalSpace_sorgenfreyLine_prod (isNormalSpace_of_isLindelofSpace _ hL)

end Engelking
