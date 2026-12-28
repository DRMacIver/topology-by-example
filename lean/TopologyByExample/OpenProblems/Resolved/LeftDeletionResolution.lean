/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionHomogeneity
public import TopologyByExample.Spaces.LeftDeletionOrder
public import TopologyByExample.Spaces.LeftDeletionRegular
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# A connected CDH space without strong two-homogeneity

Van Mill's dyadic left deletion line answers Watson's ordered-pair
question negatively in ZFC. The failure is already witnessed by an
attempt to exchange the points zero and one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LeftDeletions

open Opit1SetTheoretic LeftDeletion

/-- TBE-OP-2122. The left deletion line is connected, Hausdorff and
countable dense homogeneous, but no two points can be exchanged. -/
theorem op2122 : ¬WatsonConnectedCdhTwoHomogeneous := by
  intro h
  let X := LeftDeletion.Line vanMill
  exact Line.not_two vanMill ⟨h X inferInstance inferInstance
    ⟨inferInstance, (Line.cdh vanMill).out⟩⟩

end TopologyByExample.OpenProblems.Resolved.LeftDeletions
