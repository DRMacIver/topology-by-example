/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.BooleanRadical
public import Mathlib.Analysis.Normed.Group.Completion
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A Polish Boolean group without a faithful reflexive representation

The marker remains nonzero in the completion and retains its permutation
property. Since the original Boolean group is countable, its completion
is Polish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open UniformSpace TopologicalSpace Multiplicative

namespace TopologyByExample.Banach.BooleanGrid

/-- The completed group is Polish. -/
theorem polishSpace_completion : PolishSpace (Multiplicative (Completion Carrier)) :=
  inferInstanceAs (PolishSpace (Completion Carrier))

/-- The completion is again a Boolean group. -/
theorem neg_eq_completion (x : Completion Carrier) : -x = x := by
  induction x using Completion.induction_on with
  | hp => exact isClosed_eq continuous_neg continuous_id
  | ih y => rw [← Completion.coe_neg, neg_eq]

/-- The image of the marker retains the permutation property. -/
theorem hasPermutedWords_completion :
    HasPermutedWords (ofAdd (marker : Completion Carrier)) 1 := by
  let f : Multiplicative Carrier →* Multiplicative (Completion Carrier) :=
    { toFun := fun x ↦ ofAdd (x.toAdd : Completion Carrier)
      map_one' := congrArg ofAdd Completion.coe_zero
      map_mul' := fun x y ↦ congrArg ofAdd (Completion.coe_add x.toAdd y.toAdd) }
  have h := hasPermutedWords_marker.map f (Completion.continuous_coe Carrier)
  rw [map_one] at h
  exact h

/-- Even the Polish completion admits no faithful strongly continuous
representation on a reflexive real normed space. -/
theorem not_injective_completion {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hV : IsReflexive V) (π : StrongLinearAction (Multiplicative (Completion Carrier)) V) :
    ¬ Function.Injective (fun g v ↦ π.act g v) := by
  intro hi
  have hm : (marker : Completion Carrier) = 0 :=
    ofAdd.injective (hi (funext fun v ↦ DFunLike.congr_fun
      (hasPermutedWords_completion.act_eq hV π) v))
  exact marker_ne_zero (Completion.coe_injective Carrier (hm.trans Completion.coe_zero.symm))

end TopologyByExample.Banach.BooleanGrid
