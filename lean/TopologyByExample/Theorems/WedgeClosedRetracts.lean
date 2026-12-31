/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.AttachedLineRetracts

/-!
# Closed retracts of a wedge

Each summand of a closed-point wedge is a retract, so the closed retract property passes
to both summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.SatX2.Wedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HasClosedPoint X] [HasClosedPoint Y]

/-- If all retracts of a closed-point wedge are closed, so are those of each summand. -/
theorem closedRetracts_of_wedge [ClosedRetracts (ClosedPointWedge X Y)] :
    ClosedRetracts X ∧ ClosedRetracts Y := by
  obtain ⟨i, r, hi⟩ := exists_retract_left (X := X) (Y := Y)
  obtain ⟨j, s, hj⟩ := exists_retract_right (X := X) (Y := Y)
  exact ⟨ClosedRetracts.of_leftInverse i.continuous r.continuous hi,
    ClosedRetracts.of_leftInverse j.continuous s.continuous hj⟩

end TopologyByExample.SatX2.Wedge
