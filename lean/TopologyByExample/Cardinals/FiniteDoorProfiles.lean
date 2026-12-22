/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfileTables
public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces

/-!
# Unfloored cardinal profiles of finite door spaces

The size, weight, density, Lindelöf degree, spread and extent of finite door spaces: sums of finite
discrete spaces with small particular point and excluded point topologies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Cardinals.Unfloored.Examples

/-- The unfloored profile of the Sierpiński space plus two isolated points. -/
theorem sierpinskiPlusTwoPoints :
    Profile (Prop ⊕ Bool) 4 4 3 3 3 3 :=
  (Table.sierpinski.sum (Table.discrete Bool)).profile_t0
    ![.inl true, .inr false, .inr true]
    ![.inl false, .inr false, .inr true]
    ![.inl true, .inr false, .inr true]
    (Sum.elim (fun _ ↦ 0)
      (fun j ↦ if j = false then 1 else 2)) (by decide +kernel)

/-- The size of the Sierpiński space plus two isolated points. -/
theorem sierpinskiPlusTwoPoints_size : Cardinal.mk (Prop ⊕ Bool) = 4 := by
  simp

/-- The unfloored profile of the Sierpiński space plus three isolated points. -/
theorem sierpinskiPlusThreePoints :
    Profile (Prop ⊕ ThreePointDiscrete) 5 5 4 4 4 4 :=
  (Table.sierpinski.sum (Table.discrete ThreePointDiscrete)).profile_t0
    ![.inl true, .inr 0, .inr 1, .inr 2]
    ![.inl false, .inr 0, .inr 1, .inr 2]
    ![.inl true, .inr 0, .inr 1, .inr 2]
    (Sum.elim (fun _ ↦ 0)
      (fun j ↦ if j = 0 then 1 else if j = 1 then 2 else 3)) (by decide +kernel)

/-- The size of the Sierpiński space plus three isolated points. -/
theorem sierpinskiPlusThreePoints_size : Cardinal.mk (Prop ⊕ ThreePointDiscrete) = 5 := by
  simp

/-- The unfloored profile of the particular point topology on three points plus two isolated
points. -/
theorem particularPointFinitePlusTwoPoints :
    Profile (ClosedExtension Bool ⊕ Bool) 5 5 3 4 4 4 :=
  ((Table.discrete Bool).closedExtension.sum (Table.discrete Bool)).profile_t0
    ![.inl none, .inr false, .inr true]
    ![.inl (some false), .inl (some true), .inr false, .inr true]
    ![.inl (some false), .inl (some true), .inr false, .inr true]
    (Sum.elim (fun i ↦ if i = some true then 1 else 0)
      (fun j ↦ if j = false then 2 else 3)) (by decide +kernel)

/-- The size of the particular point topology on three points plus two isolated points. -/
theorem particularPointFinitePlusTwoPoints_size :
    Cardinal.mk (ClosedExtension Bool ⊕ Bool) = 5 := by
  simpa using particularPointFinitePlusTwoPoints.size

/-- The unfloored profile of the particular point topology on three points plus three isolated
points. -/
theorem particularPointFinitePlusThreePoints :
    Profile (ClosedExtension Bool ⊕ ThreePointDiscrete) 6 6 4 5 5 5 :=
  ((Table.discrete Bool).closedExtension.sum (Table.discrete ThreePointDiscrete)).profile_t0
    ![.inl none, .inr 0, .inr 1, .inr 2]
    ![.inl (some false), .inl (some true), .inr 0, .inr 1, .inr 2]
    ![.inl (some false), .inl (some true), .inr 0, .inr 1, .inr 2]
    (Sum.elim (fun i ↦ if i = some true then 1 else 0)
      (fun j ↦ if j = 0 then 2 else if j = 1 then 3 else 4)) (by decide +kernel)

/-- The size of the particular point topology on three points plus three isolated points. -/
theorem particularPointFinitePlusThreePoints_size :
    Cardinal.mk (ClosedExtension Bool ⊕ ThreePointDiscrete) = 6 := by
  simpa using particularPointFinitePlusThreePoints.size

/-- The unfloored profile of the excluded point topology on three points plus two isolated
points. -/
theorem excludedPointCountablePlusTwoPoints :
    Profile (OpenExtension Bool ⊕ Bool) 5 5 4 3 4 3 :=
  ((Table.discrete Bool).openExtension.sum (Table.discrete Bool)).profile_t0
    ![.inl (some false), .inl (some true), .inr false, .inr true]
    ![.inl none, .inr false, .inr true]
    ![.inl (some false), .inl (some true), .inr false, .inr true]
    (Sum.elim (fun i ↦ if i = some true then 1 else 0)
      (fun j ↦ if j = false then 2 else 3)) (by decide +kernel)

/-- The size of the excluded point topology on three points plus two isolated points. -/
theorem excludedPointCountablePlusTwoPoints_size : Cardinal.mk (OpenExtension Bool ⊕ Bool) = 5 := by
  simpa using excludedPointCountablePlusTwoPoints.size

/-- The unfloored profile of the excluded point topology on three points plus three isolated
points. -/
theorem excludedPointCountablePlusThreePoints :
    Profile (OpenExtension Bool ⊕ ThreePointDiscrete) 6 6 5 4 5 4 :=
  ((Table.discrete Bool).openExtension.sum (Table.discrete ThreePointDiscrete)).profile_t0
    ![.inl (some false), .inl (some true), .inr 0, .inr 1, .inr 2]
    ![.inl none, .inr 0, .inr 1, .inr 2]
    ![.inl (some false), .inl (some true), .inr 0, .inr 1, .inr 2]
    (Sum.elim (fun i ↦ if i = some true then 1 else 0)
      (fun j ↦ if j = 0 then 2 else if j = 1 then 3 else 4)) (by decide +kernel)

/-- The size of the excluded point topology on three points plus three isolated points. -/
theorem excludedPointCountablePlusThreePoints_size :
    Cardinal.mk (OpenExtension Bool ⊕ ThreePointDiscrete) = 6 := by
  simpa using excludedPointCountablePlusThreePoints.size

/-- The unfloored profile of the particular point topology on four points plus an isolated point. -/
theorem particularPointFourPlusPoint :
    Profile (ClosedExtension (Fin 3) ⊕ Unit) 5 5 2 4 4 4 :=
  ((Table.discrete (Fin 3)).closedExtension.sum (Table.discrete Unit)).profile_t0
    ![.inl none, .inr ()]
    ![.inl (some 0), .inl (some 1), .inl (some 2), .inr ()]
    ![.inl (some 0), .inl (some 1), .inl (some 2), .inr ()]
    (Sum.elim (fun i ↦ if i = some 1 then 1 else if i = some 2 then 2 else 0)
      (fun _ ↦ 3)) (by decide +kernel)

/-- The size of the particular point topology on four points plus an isolated point. -/
theorem particularPointFourPlusPoint_size : Cardinal.mk (ClosedExtension (Fin 3) ⊕ Unit) = 5 := by
  simpa using particularPointFourPlusPoint.size

/-- The unfloored profile of the excluded point topology on four points. -/
theorem excludedPointFour :
    Profile (OpenExtension (Fin 3)) 4 4 3 1 3 1 :=
  (Table.discrete (Fin 3)).openExtension.profile_t0
    ![some 0, some 1, some 2]
    ![none]
    ![some 0, some 1, some 2]
    (fun i ↦ if i = some 1 then 1 else if i = some 2 then 2 else 0) (by decide +kernel)

/-- The size of the excluded point topology on four points. -/
theorem excludedPointFour_size : Cardinal.mk (OpenExtension (Fin 3)) = 4 := by
  simpa using excludedPointFour.size

end TopologyByExample.Cardinals.Unfloored.Examples
