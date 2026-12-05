import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.4.D.point-space-homeomorphism. For a one-point space `P = {p}` and any
topological space `Y`, the map sending `y ∈ Y` to the constant mapping `P → Y` with value `y`
(the element `i_Y(y)` of `Y^P`) is a homeomorphism of `Y` onto `Y^P` with the compact-open
topology. This is the statement that the map is a homeomorphism. -/
theorem isHomeomorphism_const_onePoint (P : Type u) [TopologicalSpace P] (p : P)
    (hP : ∀ q : P, q = p) (Y : Type v) [TopologicalSpace Y] :
    IsHomeomorphism (fun y : Y => ContinuousMap.const P y) := by
  -- The one-point space `P` has a unique element, so Mathlib's homeomorphism between `Y` and
  -- `C(P, Y)` (constant maps) is exactly the map in question.
  have : Unique P := ⟨⟨p⟩, hP⟩
  rw [isHomeomorphism_iff_exists_homeomorph]
  exact ⟨Homeomorph.continuousMapOfUnique, rfl⟩

/-- Engelking 3.4.D.point-space-homeomorphism. The constant mapping `i_Y(y)` sends the point `p`
of the one-point space `P = {p}` to `y`, that is `[i_Y(y)](p) = y`. -/
theorem const_apply_point_onePoint (P : Type u) [TopologicalSpace P] (p : P)
    (hP : ∀ q : P, q = p) (Y : Type v) [TopologicalSpace Y] (y : Y) :
    (ContinuousMap.const P y : C(P, Y)) p = y := by
  -- Evaluation of a constant map does not depend on the one-point structure of `P`.
  have _hp : p = p := hP p ▸ rfl
  rfl

end Engelking
