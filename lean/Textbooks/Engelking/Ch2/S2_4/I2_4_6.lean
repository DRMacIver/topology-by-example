import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_5
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.6. Let `f : X → Y` be continuous, and let `A ⊆ X` be a set whose image under `f`
is all of `Y`. If the restriction of `f` to `A` is a quotient mapping, then `f` is a quotient
mapping. -/
theorem isQuotientMapping_of_restriction_isQuotientMapping
    {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {A : Set X} (hA : f '' A = univ)
    (hres : IsQuotientMapping (fun a : A => f (a : X))) :
    IsQuotientMapping f := by
  -- The surjectivity `f '' A = univ` is not needed: the restriction is the composite of the
  -- inclusion `A ↪ X` (continuous) with `f`, so 2.4.5 applied to that composite gives the claim.
  have _unused := hA
  exact isQuotientMapping_of_isQuotientMapping_comp (fun a : A => (a : X)) f
    continuous_subtype_val hf hres

end Engelking
