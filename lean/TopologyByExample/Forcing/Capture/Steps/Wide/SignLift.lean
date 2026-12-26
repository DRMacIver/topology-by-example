/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.PointRows
public import TopologyByExample.Forcing.Capture.Steps.Wide.TestTransfer

/-!
# Sign rows across the closed preparation

The initial sign assignments are fixed before preparing the patterns.
Through a change of ground preserving countable subsets of old sets,
the family of tests is unchanged. Thus the same grading remains
available, including after a comparison of two prefix extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel CaptureStart CaptureFrame CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S B Z r : ZFSet.{u}}

/-- A numbering remains valid in any larger model with the same
first uncountable ordinal. -/
theorem Ranked.lift (h : Ranked V B r) (hs : V ⊆ W) (he : aleph1In W = aleph1In V) :
    Ranked W B r :=
  ⟨hs h.mem, hs h.graph, he.symm ▸ h.inj⟩

/-- Keep the original family of tests and its grading. -/
theorem Origin.Rows.lift (h : Origin.Rows V S B r Z) (hs : V ⊆ W)
    (he : aleph1In W = aleph1In V) : Origin.Rows W S B r Z :=
  ⟨h.ranked.lift hs he, hs h.mem, he.symm ▸ h.func, fun _ hδ ↦ h.graded _ (he ▸ hδ)⟩

/-- The entire family of tests at the start of the iteration still
has its original grading. -/
theorem Origin.Rows.fixed (h : Origin.Rows V S (tests V X S) r Z)
    (e : FixedCounts V W) (b : Base V X S) (hs : Sections V X) :
    Origin.Rows W S (tests W X S) r Z := by
  rw [e.tests_eq b hs]
  exact h.lift e.sub e.aleph1

/-- If the smaller model already splits every infinite set, so does
any larger model with the same countable data. -/
theorem SplitsAt.lift (h : SplitsAt V Z) (e : FixedCounts V W) : SplitsAt W Z := by
  intro A ha hi
  rw [e.aleph1]
  exact h A (e.old _ omega_mem _ ha hi.1 (isCountableIn_of_subset ha omega_mem hi.1
    isCountableIn_omega)) hi

end TopologyByExample.Forcing.CaptureSmall
