/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Space
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Data.Rat.Encodable

/-!
# Complete metrizability of the thickened parameter space

Each condition on an extra factor is a disjunction of two closed
conditions. The allowed subset of the countable product is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GateRigid

open Gate

/-- Membership in the unrestricted parameter interval and membership
in the embedded circle are both closed conditions. -/
theorem isClosed_allowed (j : Index) :
    IsClosed {b : Parameters × (Index → Cell) | Allowed j b.1 (b.2 j)} := by
  have h : Continuous (fun b : Parameters × (Index → Cell) ↦ b.2 j) :=
    (continuous_apply j).comp continuous_snd
  have h' : Continuous (fun b : Parameters × (Index → Cell) ↦ (b.1 j.1 : ℝ)) :=
    continuous_subtypeVal.comp ((continuous_apply j.1).comp continuous_fst)
  exact (isClosed_Icc.preimage h').union
    (isClosed_eq (continuous_subtypeVal.comp h.fst) (h.snd.pow 2))

/-- The parameter space is closed in its ambient product. -/
theorem isClosed_parameters :
    IsClosed {b : Parameters × (Index → Cell) | ∀ j, Allowed j b.1 (b.2 j)} := by
  rw [ofPred_forall]
  exact isClosed_iInter isClosed_allowed

instance : PolishSpace B := isClosed_parameters.polishSpace

end TopologyByExample.GateRigid
