/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Transfer.TestTransfer
public import TopologyByExample.Forcing.Capture.Steps.Transfer.GuideTransfer
public import TopologyByExample.Forcing.Capture.Steps.Branch.Lists

/-!
# Preserving the guide panel and lists for a tree

Every level of each guiding filter uses the same tests and the same
numerical budgets in the two extensions. Thus the original panel works
with the discrepancy estimates needed in the larger model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open CaptureStart CaptureFrame CaptureTraces

variable {M N V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  [TransitiveModel V] [TransitiveModel W] {X S U Ω π : ZFSet.{u}}

/-- Transfer the panel with exactly the test family of the larger model. -/
theorem Panel.lift_tests (p : Panel V Ω π S (tests V X S) U)
    (k : FixedCounts V W) (b : Base V X S) (hs : Sections V X) :
    Panel W Ω π S (tests W X S) U := by
  rw [k.tests_eq b hs]
  exact p.lift k

/-- Transfer all discrepancy estimates, also enlarging the underlying ground. -/
theorem AllLists.lift (l : AllLists M V Ω S (tests V X S) U)
    (h : FixedCounts M N) (k : FixedCounts V W) (b : Base V X S) (hs : Sections V X) :
    AllLists N W Ω S (tests W X S) U := by
  rw [k.tests_eq b hs]
  exact fun η hη α hα ↦ (l η hη α hα).lift h k.sub

end TopologyByExample.Forcing.CaptureBranch
