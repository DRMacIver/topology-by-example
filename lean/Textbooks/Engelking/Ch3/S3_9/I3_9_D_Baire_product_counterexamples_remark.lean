import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Oxtoby [1961], under the continuum
hypothesis). There are Baire spaces `X`, `Y` whose Cartesian product is not a Baire space, assuming
`ℵ₁ = 𝔠`. -/
def Cited.oxtoby_example_under_CH : Prop :=
  Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} →
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, P. E. Cohen [1976]). There are Baire
spaces `X`, `Y` whose Cartesian product is not a Baire space, with no use of the continuum hypothesis. -/
def Cited.cohen_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Krom [1974]). From any pair of Baire
spaces whose product is not a Baire space, one obtains a pair of metrizable spaces with the same property. -/
def Cited.krom_metrizable_pair : Prop :=
  ∀ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsBaireSpace X → IsBaireSpace Y → ¬ IsBaireSpace (X × Y) →
      ∃ (X' : Type u) (Y' : Type u) (_ : TopologicalSpace X') (_ : TopologicalSpace Y'),
        TopologicalSpace.MetrizableSpace X' ∧ TopologicalSpace.MetrizableSpace Y' ∧
        IsBaireSpace X' ∧ IsBaireSpace Y' ∧ ¬ IsBaireSpace (X' × Y')

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, Fleissner and Kunen [1978]). There are
metrizable Baire spaces whose Cartesian product is not a Baire space. -/
def Cited.fleissner_kunen_metrizable_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.MetrizableSpace Y ∧
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

/-- Engelking 3.9.D.Baire-product-counterexamples-remark (cited, R. Pol [1979]). There are metrizable
Baire spaces whose Cartesian product is not a Baire space. -/
def Cited.pol_metrizable_example : Prop :=
  ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    TopologicalSpace.MetrizableSpace X ∧ TopologicalSpace.MetrizableSpace Y ∧
    IsBaireSpace X ∧ IsBaireSpace Y ∧ ¬ IsBaireSpace (X × Y)

end Engelking
