import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_10
import Engelking.Ch7.S7_1.I7_1_11
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.cannot-generalize. Cited fact (Problem 7.4.5, not proved in the text): there is a compact
space `X` with `ind X = Ind X = 2` and `dim X = 1`. Compact means `IsCompactSpace` (Engelking's compact sets
are Hausdorff). The dimensions are those of `Engelking.Glossary.S7_1`. -/
def Cited.exists_compact_ind_Ind_two_dim_one : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsCompactSpace X ∧
    ind X = ((2 : ℤ) : WithTop ℤ) ∧ Ind X = ((2 : ℤ) : WithTop ℤ) ∧ dim X = ((1 : ℤ) : WithTop ℤ)

/-- Engelking 7.1.D.cannot-generalize. Cited fact (Theorem 7.2.9, not proved in the text): there is a compact
space `X` with `ind X = dim X = 2` and `Ind X = 3`. Compact means `IsCompactSpace`. -/
def Cited.exists_compact_ind_dim_two_Ind_three : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsCompactSpace X ∧
    ind X = ((2 : ℤ) : WithTop ℤ) ∧ dim X = ((2 : ℤ) : WithTop ℤ) ∧ Ind X = ((3 : ℤ) : WithTop ℤ)

end Engelking
