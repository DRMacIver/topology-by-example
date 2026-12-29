/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.ReachingMix
public import TopologyByExample.Forcing.SilverModels.FreeStages

/-!
# Reserving the limit stages in a bookkeeping iteration

The bookkeeping function leaves even stages available. Agreement there gives access to
both sides of any partition of the limit stages into reaching sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplitsFreeStages

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different

variable {M : CTM.{u}} {b : ZFSet.{u}} {S A B : CSIterSpec M (aleph2In M.carrier)}

/-- Limit stages are even and therefore have no task. -/
theorem sameOnLimits (hb : SplitsFreeStages M b) (h : UsesAtEmpty b S A) :
    SameOnLimits S A :=
  fun β hβ hl ↦ h β hβ (hb.even β (mem_evens_of_isLimitOrdinal hβ hl) hβ)

/-- If the stages without a task alternate, the first iterand gets all limit stages. -/
theorem sameOnLimits_alternate (hb : SplitsFreeStages M b)
    (h : UsesAtEmpty b S (alternate A B)) : SameOnLimits S A :=
  fun β hβ hl ↦ (hb.sameOnLimits h β hβ hl).trans (.mix_left _ (mem_evens_of_isLimitOrdinal hβ hl))

end TopologyByExample.Forcing.SplitsFreeStages
