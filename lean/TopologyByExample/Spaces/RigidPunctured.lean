/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.RigidRetraction
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Spaces.LeafBundle015

/-!
# A rigid extension of the integer-punctured plane

Distinct finite chains above a dense sequence force rigidity. The collapse
to the punctured plane preserves its obstructions to finite generation,
and a countable basis lifts to a countable basis after adding chain tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.RigidPunctured

/-- Attach a chain of size n + 1 above term n of a dense sequence in the plane
punctured at the integer points of the horizontal axis. -/
def Space := RigidRetraction.Space IntegerPuncturedPlane.Space

instance : TopologicalSpace Space :=
  RigidRetraction.instTopologicalSpaceSpace (X := IntegerPuncturedPlane.Space)

instance : Nonempty Space :=
  inferInstanceAs (Nonempty (RigidRetraction.Space IntegerPuncturedPlane.Space))

/-- The chain sizes distinguish the nodes and the attachment points are dense. -/
theorem rigid : RigidSpace Space :=
  RigidRetraction.rigid (X := IntegerPuncturedPlane.Space)

/-- The inverse images of a countable basis and the chain tails form a countable basis. -/
theorem secondCountable : SecondCountableTopology Space :=
  RigidRetraction.secondCountable (X := IntegerPuncturedPlane.Space)

/-- A countable basis provides countable neighbourhood bases at all points. -/
theorem firstCountable : FirstCountableTopology Space := by
  have := secondCountable
  infer_instance

private def incl : C(IntegerPuncturedPlane.Space, Space) :=
  ⟨RigidRetraction.includeBase, RigidRetraction.continuous_includeBase⟩

private def collapse : C(Space, IntegerPuncturedPlane.Space) :=
  ⟨RigidRetraction.retract, RigidRetraction.continuous_retract⟩

private theorem split : Function.LeftInverse collapse incl := RigidRetraction.leftInverse

/-- Finite generation would pass to the fundamental groups of the punctured plane. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space :=
  fun _ ↦ IntegerPuncturedPlane.not_fg (fgFundamentalGroup_of_retract incl collapse split)

/-- Homology of the punctured plane is a quotient under collapse. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ IntegerPuncturedPlane.not_fgHomology (fgHomology_of_retract incl collapse split h)

/-- Cozero complementation would isolate an attachment point in the punctured plane. -/
theorem not_cozero : ¬CozeroComplementedSpace Space := by
  intro h
  obtain ⟨⟨x, hx⟩⟩ := RigidRetraction.isolated_of_cozero (X := IntegerPuncturedPlane.Space) h
  have := IntegerPuncturedPlane.pathConnected
  have hc : IsClopen ({x} : Set IntegerPuncturedPlane.Space) := ⟨isClosed_singleton, hx⟩
  exact Set.singleton_ne_univ x (hc.eq_univ (Set.singleton_nonempty x))

end TopologyByExample.RigidPunctured
