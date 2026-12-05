import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_3.I2_3_12
import Engelking.Ch3.S3_8.I3_8_14
import Engelking.Ch5.S5_1.I5_1_2
import Engelking.Ch5.S5_1.I5_1_5
open Set Topology
namespace Engelking

/-- Engelking 5.1.31. The Sorgenfrey line is paracompact. -/
theorem isParacompact_sorgenfreyLine : IsParacompact SorgenfreyLine := by
  exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine

/-- Engelking 5.1.31. The product of the Sorgenfrey line with itself is not normal. -/
theorem not_isNormalSpace_sorgenfreyLine_prod :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) := by
  exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace

/-- Engelking 5.1.31. The product of two paracompact spaces need not be paracompact: there are
paracompact spaces whose Cartesian product is not paracompact. -/
theorem exists_isParacompact_prod_not_isParacompact :
    ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsParacompact X ∧ IsParacompact Y ∧ ¬ IsParacompact (X × Y) := by
  refine ⟨SorgenfreyLine, SorgenfreyLine, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine
  · exact isParacompact_of_isLindelofSpace isLindelofSpace_sorgenfreyLine
  · intro h
    exact sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace (isNormalSpace_of_isParacompact h)

end Engelking
