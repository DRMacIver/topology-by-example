import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.complete-regularity-not-invariant (cited from Exercise 3.7.D): complete regularity
(Tychonoff, `IsTychonoff`) is not an invariant of perfect mappings. That is, it is not the case that for
every perfect mapping `f : X → Y` of `X` onto `Y`, if `X` is Tychonoff then so is `Y`. The book does not
prove this here and relies on Exercise 3.7.D, which comes later in the book. -/
def Cited.complete_regularity_not_invariant_of_perfect : Prop :=
  ¬ IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => IsTychonoff X) perfectMappingClass

end Engelking
