import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_4.I2_4_G
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.D.simon-remark (cited from Simon [1980], not proved here). There are compact
Fréchet spaces `X` and `Y` whose Cartesian product `X × Y` is not a Fréchet space. -/
def Cited.exists_compact_frechet_factors_with_non_frechet_product : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y),
    IsCompactSpace X ∧ IsFrechetSpace X ∧ IsCompactSpace Y ∧ IsFrechetSpace Y ∧
      ¬ IsFrechetSpace (X × Y)

end Engelking
