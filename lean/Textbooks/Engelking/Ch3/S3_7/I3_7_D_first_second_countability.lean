import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.first-second-countability (cited from Exercise 3.7.F): first-countability is not an
inverse invariant of perfect mappings. That is, it is not the case that for every perfect mapping
`f : X → Y` onto `Y`, if `Y` is first-countable then so is `X`. The book does not prove this here and
relies on Exercise 3.7.F, which comes later in the book. -/
def Cited.firstCountable_not_inverseInvariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => FirstCountable X) perfectMappingClass

/-- Engelking 3.7.D.first-second-countability (cited from Exercise 3.7.F): second-countability is not an
inverse invariant of perfect mappings. That is, it is not the case that for every perfect mapping
`f : X → Y` onto `Y`, if `Y` is second-countable then so is `X`. The book does not prove this here and
relies on Exercise 3.7.F, which comes later in the book. -/
def Cited.secondCountable_not_inverseInvariant_of_perfect : Prop :=
  ¬ IsInverseInvariantOf (fun (X : Type u) [TopologicalSpace X] => SecondCountable X) perfectMappingClass

end Engelking
