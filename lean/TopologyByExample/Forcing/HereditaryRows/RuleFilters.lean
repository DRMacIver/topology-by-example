/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageRule
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.HereditaryRows.StageFilters

/-!
# Free or bounded sets after an iteration given by a rule

In the last model of an iteration given by a rule each relation on `ω₁` has an uncountable set which
is free or all of whose finite subsets have upper bounds.

* `StageRule.Governs.freeOrBoundedIn`: this property.

This file was written by Claude (Anthropic's AI model) and revised by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {r : StageRule.{u}} {G : Set ZFSet.{u}}

/-- **Free or bounded sets.** Schedule the free set order of each nonempty thin relation. -/
theorem StageRule.Governs.freeOrBoundedIn (hB : r.Governs B) (hr : r.In M.carrier)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hG : IsGeneric (B.poset B.index_top) G) : FreeOrBoundedIn (M.extend _ hG).carrier :=
  Book.SchedulesCompanions.freeOrBoundedIn (Q := r.Companion) hB.late
    (fun hc h1 ↦ hc.exists_isCopy (hr.index.trans h1.symm)) hgood hG

end TopologyByExample.Forcing
