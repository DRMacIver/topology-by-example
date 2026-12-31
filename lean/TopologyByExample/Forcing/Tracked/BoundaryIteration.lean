/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary.Hechler
public import TopologyByExample.Forcing.Tracked.Boundary.Limit
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Iterating preservation of the clopen condition

The hypotheses on the completion pass to every earlier generic extension.
Thus we can use the given preservation at successor stages and fusion at
limit stages, including the final limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open ProperIteration NoNewReals

variable {M : CTM.{u}} {A : Boundary.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ}

/-- A countable support iteration of proper orders preserving the clopen
condition at single stages preserves it at all stages. -/
theorem holds_iteration (hT : A.T.Good M.carrier) (hc : A.T.Close M.carrier)
    (hr : A.Ready M.carrier) (h : A.Holds M.carrier) (hs : Supplies S A.Step)
    (hp : CSIterAllProper M S) (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S hβ) G) : A.Holds (M.extend _ hG).carrier := by
  refine ProperPreservation.extension_induction (S := S) (C := fun N ↦ A.Holds N.carrier)
    h ?_ ?_ β hβ G hG
  · intro a ha K hK ih
    exact hs.stage a ha K hK (hr.mono (subset_genericExtension _ hK.one_mem)
      (aleph1_stage hp _ hK)) ih
  · intro a ha hne hlim ih K hK
    exact holds_limit hp hT hc hr.exceptions hne hlim ih hK

end TopologyByExample.Forcing.Tracked.Boundary
