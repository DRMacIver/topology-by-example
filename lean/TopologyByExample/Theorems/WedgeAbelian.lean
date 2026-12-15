/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
public import TopologyByExample.Spaces.RigidBouquetPlane

/-!
# Fundamental groups of summands of a closed-point wedge

Both inclusions are split by retractions, so a nonabelian fundamental group
in a summand obstructs commutativity in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.SatX2.Wedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HasClosedPoint X] [HasClosedPoint Y]

/-- Abelian fundamental groups pass to the left summand. -/
theorem abelian_left_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

/-- Abelian fundamental groups pass to the right summand. -/
theorem abelian_right_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_right (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

end TopologyByExample.SatX2.Wedge
