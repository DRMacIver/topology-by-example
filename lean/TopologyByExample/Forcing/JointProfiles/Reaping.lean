/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Category
public import TopologyByExample.Forcing.Principles.Miller
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category

/-!
# Profiles with small bounding number and large splitting number

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.InvariantValues

open TransitiveModel

/-- The invariants of a model with `𝔰 > ℵ₁` in which Miller reaping holds. -/
theorem of_reaping {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : ¬ SplittingNumberEqAleph1In N) (hr : MillerReapingIn N) :
    InvariantValues N false false true false true false false :=
  .of_bounding hs hr.boundingNumberEqAleph1In
    (iff_of_false Bool.false_ne_true (not_not_intro hr.meagreCoveringEqAleph1In))

end TopologyByExample.Forcing.InvariantValues
