import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_2
import Engelking.Ch7.S7_3.I7_3_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.D.ind-Ind-question. Cited fact (Roy, see the historical notes of 7.3; not proved in the
text): there is a completely metrizable space `X` whose small inductive dimension `ind X` is `0`, while its
large inductive dimension `Ind X` and its covering dimension `dim X` are both `1`. Complete metrizability is
Mathlib's `IsCompletelyMetrizableSpace`; the dimensions are those of `Engelking.Glossary.S7_1`. -/
def Cited.exists_completelyMetrizable_ind_zero_Ind_dim_one : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), TopologicalSpace.IsCompletelyMetrizableSpace X ∧
    ind X = ((0 : ℤ) : WithTop ℤ) ∧ Ind X = ((1 : ℤ) : WithTop ℤ) ∧ dim X = ((1 : ℤ) : WithTop ℤ)

end Engelking
