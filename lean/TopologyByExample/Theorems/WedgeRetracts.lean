/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.RigidCountableHomotopy

/-!
# Homotopy and homology of the summands of a closed-point wedge

Each summand of a closed-point wedge is a retract, so its fundamental groups and homology
groups are retracts of those of the wedge. Finite generation, torsion-freeness and vanishing
therefore pass from the wedge to its summands.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample

namespace SatX2.Wedge

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X]
  [HasClosedPoint Y]

/-- Finitely generated fundamental groups pass from a wedge to its summands. -/
theorem finitelyGeneratedFundamentalGroup_of_wedge
    [FinitelyGeneratedFundamentalGroupSpace (ClosedPointWedge X Y)] :
    FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, k⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨fgFundamentalGroup_of_retract i r h,
    fgFundamentalGroup_of_retract j s k⟩

/-- Torsion-free fundamental groups pass from a wedge to its summands. -/
theorem torsionFreeFundamentalGroup_of_wedge
    [TorsionFreeFundamentalGroupSpace (ClosedPointWedge X Y)] :
    TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, k⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨torsionFreeFundamentalGroupSpace_of_retract i r h,
    torsionFreeFundamentalGroupSpace_of_retract j s k⟩

end

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X]
  [HasClosedPoint Y]

/-- Torsion-free homology passes from a wedge to its summands. -/
theorem torsionFreeHomology_of_wedge [TorsionFreeHomologySpace (ClosedPointWedge X Y)] :
    TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, k⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨torsionFreeHomology_of_retract i r h inferInstance,
    torsionFreeHomology_of_retract j s k inferInstance⟩

/-- Trivial first homology passes from a wedge to its summands. -/
theorem trivialFirstHomology_of_wedge [TrivialFirstHomologySpace (ClosedPointWedge X Y)] :
    TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, k⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨trivialFirstHomology_of_retract i r h inferInstance,
    trivialFirstHomology_of_retract j s k inferInstance⟩

/-- Finitely generated homology passes from a wedge to its summands. -/
theorem finitelyGeneratedHomology_of_wedge
    [FinitelyGeneratedHomologySpace (ClosedPointWedge X Y)] :
    FinitelyGeneratedHomologySpace X ∧ FinitelyGeneratedHomologySpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, k⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨fgHomology_of_retract i r h inferInstance,
    fgHomology_of_retract j s k inferInstance⟩

end SatX2.Wedge

end TopologyByExample
