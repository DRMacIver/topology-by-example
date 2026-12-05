import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_3.I7_3_17
open Set Topology
namespace Engelking

universe u

/-- Engelking 7.3.D.cannot-be-equality. Cited from Exercise 7.3.G (not proved in the text): there are
separable metrizable spaces `X` and `Y` whose product has Brouwer-Čech dimension `Ind` strictly smaller
than `Ind X + Ind Y`. This is why the inequality of Theorem 7.3.17 cannot be an equality in general. -/
def Cited.exists_separable_metrizable_Ind_prod_lt : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    Separable X ∧ IsMetrizable X ∧ Separable Y ∧ IsMetrizable Y ∧
      Ind (X × Y) < Ind X + Ind Y

/-- Engelking 7.3.D.cannot-be-equality. Cited from Exercise 7.3.G (not proved in the text): the same
phenomenon occurs already for compact metrizable spaces, `X` and `Y`, with `Ind (X × Y) < Ind X + Ind Y`. -/
def Cited.exists_compact_metrizable_Ind_prod_lt : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsCompactSpace X ∧ IsMetrizable X ∧ IsCompactSpace Y ∧ IsMetrizable Y ∧
      Ind (X × Y) < Ind X + Ind Y

end Engelking
