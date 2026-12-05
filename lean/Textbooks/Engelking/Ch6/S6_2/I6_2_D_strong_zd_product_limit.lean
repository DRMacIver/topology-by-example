import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_15
open Set Topology
namespace Engelking

universe u

-- Item 6.2.D.strong-zd-product-limit is a remark with two claims. Both are existence claims whose
-- justification is Problem 6.3.25, which the book does not prove in the text, so both are `Cited`.

/-- Engelking 6.2.D.strong-zd-product-limit (cited: Problem 6.3.25). The Cartesian product of two strongly
zero-dimensional spaces need not be strongly zero-dimensional: there are strongly zero-dimensional spaces
`X` and `Y` whose product `X × Y` is not strongly zero-dimensional. -/
def Cited.exists_isStronglyZeroDimensional_prod_not_isStronglyZeroDimensional : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y),
    IsStronglyZeroDimensional X ∧ IsStronglyZeroDimensional Y ∧ ¬ IsStronglyZeroDimensional (X × Y)

/-- Engelking 6.2.D.strong-zd-product-limit (cited: Problem 6.3.25). The limit of an inverse sequence of
strongly zero-dimensional spaces need not be strongly zero-dimensional or empty: there is an inverse sequence
`S` indexed by the positive integers, with every term strongly zero-dimensional, whose limit `S.Limit` is
neither strongly zero-dimensional nor empty. -/
def Cited.exists_inverseSequence_limit_not_isStronglyZeroDimensional_nor_empty : Prop :=
  ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
    (∀ i, IsStronglyZeroDimensional (X i)) ∧
      ¬ IsStronglyZeroDimensional S.Limit ∧ ¬ IsEmpty S.Limit

end Engelking
