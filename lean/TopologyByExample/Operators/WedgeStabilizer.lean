/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeRigidity

/-!
# Nontrivial point stabilizers in a wedge summand

A nonidentity homeomorphism fixing the chosen basepoint extends by the identity on the
other summand. The wedge is therefore nonrigid whenever all point stabilizers of one
summand are nontrivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ClosedPointWedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- Nontrivial point stabilizers in the right summand rule out rigidity of the wedge. -/
theorem not_rigid_of_stabilizer_right
    (h : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) :
    ¬RigidSpace (ClosedPointWedge X Y) := by
  obtain ⟨e, he, hne⟩ := h (canonicalBasepoint hY)
  exact not_rigidSpace_of_fix_right e he hne

/-- Nontrivial point stabilizers in the left summand rule out rigidity of the wedge. -/
theorem not_rigid_of_stabilizer_left
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ¬RigidSpace (ClosedPointWedge X Y) := by
  obtain ⟨e, he, hne⟩ := h (canonicalBasepoint hX)
  exact not_rigidSpace_of_fix_left e he hne

end TopologyByExample.ClosedPointWedge
