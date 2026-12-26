/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives

/-!
# Deciding events at a guide

The choice of a prescribed guide only restricts which conditions may
make a decision. A positive answer on the opposite event is equivalent
to a negative answer on the event itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel


open CaptureEvents

/-- Every event can be decided by a condition recognized at this guide. -/
def GuideDecisions {V : CTM.{u}} (Q : ForcingPoset V.carrier) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ ⦃T E t⦄, T ∈ V.carrier → Code Q T E → t ∈ T →
    ∃ p ∈ Q.P, R p ∧ (CaptureEvents.Forces Q E p t ∨ Refutes Q E p t)

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} {R S : ZFSet.{u} → Prop}

theorem GuideDecisions.mono (h : GuideDecisions Q R)
    (hs : ∀ ⦃p⦄, p ∈ Q.P → R p → S p) : GuideDecisions Q S := by
  intro T E t ht he ht'
  obtain ⟨p, hp, hr, ha⟩ := h ht he ht'
  exact ⟨p, hp, hs hp hr, ha⟩

/-- A positive answer for the complementary column refutes the original one. -/
theorem refutes_of_opposite {T E t p : ZFSet.{u}} (he : Code Q T E)
    (h : CaptureEvents.Forces Q (opposite Q T E) p t) : Refutes Q E p t := by
  intro q hq hl ha
  obtain ⟨r, hr, hrq, ho⟩ := h q hq hl
  exact (at_opposite.mp ho).2.2 _ hr (.refl hr) (he.down hrq ha)

end TopologyByExample.Forcing.CaptureIteration
