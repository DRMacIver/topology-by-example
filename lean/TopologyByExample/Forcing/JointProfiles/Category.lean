/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Profiles from the size and covering number of the meagre ideal

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Small nonmeagre sets and large covering number determine the remaining invariants. -/
theorem InvariantValues.of_small_uniformity {N : Set ZFSet.{u}} [TransitiveModel N]
    (hn : MeagreUniformityEqAleph1In N) (hc : ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N true false true true false false false := by
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hf := Bool.false_ne_true
  exact .of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false hf (not_not_intro hb)) (iff_of_true rfl hc) (iff_of_false hf (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

end TopologyByExample.Forcing
