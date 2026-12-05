import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.D.product-inverse-invariance. If a property `P` of spaces is an inverse invariant
of the perfect mappings, then for a compact space `X` and a Hausdorff space `Y` with `P`, the
product `X × Y` has `P`. The statement follows from 3.7.1, which says that the projection
`X × Y → Y` is perfect.

Degenerate case (D7): when `X` is empty the product is empty, and the projection is not onto `Y`
unless `Y` is empty. The hypothesis `[Nonempty X]` excludes this case, as the book tacitly does. -/
theorem prod_hasProperty_of_isInverseInvariantOf {P : SpaceProperty.{u}}
    (hP : IsInverseInvariantOf P perfectMappingClass)
    {X : Type u} [TopologicalSpace X] [Nonempty X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] (hY : T2Space Y) (hPY : P Y) :
    P (X × Y) := by
  -- By 3.7.1 the projection `X × Y → Y` is perfect; it is continuous, and it is onto since `X`
  -- has a point to pair with each `y`. Inverse invariance then transfers `P` from `Y` to `X × Y`.
  obtain ⟨x0⟩ := ‹Nonempty X›
  exact hP (X × Y) Y Prod.snd (isPerfectMapping_snd_of_isCompactSpace hX hY) continuous_snd
    (fun y => ⟨(x0, y), rfl⟩) hPY

end Engelking
