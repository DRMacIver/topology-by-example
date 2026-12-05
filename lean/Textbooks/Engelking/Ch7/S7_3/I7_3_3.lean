import Engelking.Glossary.Ch7
import Engelking.Ch4.S4_1.I4_1_16
import Engelking.Ch7.S7_1.I7_1_2
import Engelking.Ch7.S7_2.I7_2_7
import Engelking.Ch7.S7_3.I7_3_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.3. For a separable metrizable space, the small inductive dimension, the large inductive
dimension and the covering dimension all agree. -/
theorem ind_eq_Ind_eq_dim_of_separable_metrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) (hsep : Separable X) :
    ind X = Ind X ∧ Ind X = dim X := by
  -- A metrizable space is normal, and separable metrizable spaces are Lindelöf.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hN : IsNormalSpace X := isNormalSpace_iff_t4Space.2 (by have := hM; infer_instance)
  have hL : IsLindelofSpace X := (isLindelofSpace_iff_separable_of_isMetrizable hX).2 hsep
  -- The chain ind ≤ Ind = dim ≤ ind closes up to equalities.
  have h1 : ind X ≤ Ind X := ind_le_Ind_of_isNormalSpace hN
  have h2 : Ind X = dim X := Ind_eq_dim_of_isMetrizable hX
  have h3 : dim X ≤ ind X := dim_le_ind_of_isLindelofSpace hL
  exact ⟨le_antisymm h1 (h2.trans_le h3), le_antisymm h2.le (h3.trans h1)⟩

end Engelking
