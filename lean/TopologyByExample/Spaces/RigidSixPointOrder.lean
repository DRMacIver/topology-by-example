/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileWave2
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# A rigid finite space with vanishing Euler characteristic

The order has three minimal points and three maximal points. The degrees
of the strict comparability graph on each level are one, two and three.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.RigidSixPointOrder

open FinitePoset

/-- Put point i below point 3+j for i+j ≤ 2, with both indices in {0,1,2}. -/
def code : Code := ⟨[1, 2, 4, 15, 19, 33], by decide +kernel⟩

/-- The upper set topology on the six-point order. -/
abbrev Space := code.Space

/-- The first two minimal points are distinct. -/
theorem nontrivial : Nontrivial Space := ⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩

/-- The least label gives a point. -/
theorem nonempty : Nonempty Space := ⟨⟨0, by decide⟩⟩

/-- The order has only six points. -/
theorem finite : Finite Space := inferInstance

/-- The order is antisymmetric. -/
theorem t0 : T0Space Space := inferInstance

private def sizes (x : Space) : ℕ × ℕ :=
  (Fintype.card {y : Space // y ≤ x}, Fintype.card {y : Space // x ≤ y})

private theorem unique_sizes : ∀ x y, sizes x = sizes y → x = y := by decide +kernel

/-- The sizes of the principal lower and upper sets distinguish every point. -/
theorem rigid : RigidSpace Space := by
  apply rigidSpace_iff.mpr
  intro e he x
  apply unique_sizes
  have low : {y : Space // y ≤ x} ≃ {y : Space // y ≤ e x} :=
    e.subtypeEquiv fun y ↦ (he y x).symm
  have high : {y : Space // x ≤ y} ≃ {y : Space // e x ≤ y} :=
    e.subtypeEquiv fun y ↦ (he x y).symm
  exact Prod.ext (Fintype.card_congr low).symm (Fintype.card_congr high).symm

/-- There are six vertices and six edges in the order complex, with no higher cells. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  rw [FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, Code.eulerNumber_space]
  decide +kernel

open Cardinals.Unfloored

/-- The three maximal points are dense. The minimal points give a closed
antichain, and the pairs of labels summing to five cover the order by chains. -/
theorem finiteProfile : Profile Space 6 6 3 3 3 3 :=
  (Table.code code 6 rfl).profile_t0
    ![(3 : Fin 6), 4, 5]
    ![(0 : Fin 6), 1, 2]
    ![(0 : Fin 6), 1, 2]
    ![(0 : Fin 3), 1, 2, 2, 1, 0]
    (by decide +kernel)

/-- The six labels are distinct. -/
theorem size : Cardinal.mk Space = 6 := by simpa using finiteProfile.size

end TopologyByExample.RigidSixPointOrder
