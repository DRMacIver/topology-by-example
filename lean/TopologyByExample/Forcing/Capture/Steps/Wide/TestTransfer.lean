/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Extension
public import TopologyByExample.Forcing.Capture.Frame.Start.Bounds
public import TopologyByExample.Forcing.Capture.Frame.Start.Borel

/-!
# Configuration tests and lists in paired extensions

The old tests generate the entire algebra of tests in an extension.
If there are no new countable subsets of old sets, generation adds
nothing. The numerical budgets and bounds in the enlarged ground also
come from the smaller one. Hence the same discrepancy lists work for
the same matrices in the paired extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open CaptureStart CaptureTraces CaptureFrame

variable {M N V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  [TransitiveModel V] [TransitiveModel W] {X S B U D : ZFSet.{u}}

/-- Under the section property, preserving countable data preserves all
configuration tests. -/
theorem CaptureStart.FixedCounts.tests_eq (h : FixedCounts V W) (b : Base V X S)
    (hs : Sections V X) : tests W X S = tests V X S :=
  (b.generated_extension h.sub hs).trans ((h.generated_eq b.basis).trans
    (b.generated_extension (Set.Subset.refl V) hs).symm)

omit [TransitiveModel V] [TransitiveModel W] in
/-- A change of ground adding no countable data preserves discrepancy lists
for a fixed test algebra and a fixed set of input letters. -/
theorem Capture.Trace.Lists.lift (l : Capture.Trace.Lists M V S B U D)
    (h : FixedCounts M N) (e : V ⊆ W) : Capture.Trace.Lists N W S B U D := by
  intro c hc b hb A hA
  obtain ⟨⟨_, hb⟩, hs⟩ := hb
  obtain ⟨L, hL, he⟩ := l _ (h.budget hc) b ⟨⟨_, h.width hb⟩, hs⟩ A hA
  exact ⟨L, ⟨e hL.mem, hL.sub, hL.bound⟩, he⟩

end TopologyByExample.Forcing
