/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Capture.Frame.Events.BorelVariables

/-!
# Joint measurability of labels at a guide

The local form of preservation for variable families with a Borel graph.
Each member can use its own presentation as long as a simultaneous table
of input graphs is available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open CaptureEvents CaptureFrame Capture.Trace

/-- Labels of a jointly Borel family are jointly Borel in the prefix. -/
def BorelLabels {V : CTM.{u}} (Q : ForcingPoset V.carrier) (X S T T' Z k : ZFSet.{u}) :=
  ∀ (v : ZFSet.{u} → Q.ElementName T) A, A ∈ V.carrier →
    (∀ t ∈ S, (v t).Realizes (apply A t)) → BorelGraph X S v →
    ∀ l : ZFSet.{u} → ZFSet.{u}, (∀ t ∈ S, l t ∈ T' ∧ LabelAt Z k (apply A t) (l t)) →
      ∃ g ∈ tests V.carrier X S, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ l t = z

end TopologyByExample.Forcing.CaptureIteration
