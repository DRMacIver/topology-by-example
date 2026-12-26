/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection

/-!
# Descent of the two trace properties

When there are no new countable subsets, a set of section witnesses
comes from the smaller model, and an antichain in the smaller model
remains an antichain. Both properties thus pass down.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The section property descends to a model with the same countable subsets. -/
theorem sections_down (h : FixedCounts V W) (hx : X ∈ V) (hs : CaptureTraces.Sections W X) :
    CaptureTraces.Sections V X := by
  intro n hn A ha
  obtain ⟨Y, hy, hy', hc, hh⟩ := hs _ hn _
    (borel_ext h.sub hx (ZFSet.omega_succ hn) ha)
  have hyv := h.old _ hx _ hy hy' hc
  exact ⟨_, hyv, hy', h.down hyv hc, hh⟩

/-- The trace chain condition descends to a model with the same countable subsets. -/
theorem ccc_down (h : FixedCounts V W) (hx : X ∈ V) (hc : TraceCCC W X) : TraceCCC V X := by
  intro m hm C hC hs hp hd
  exact h.down hC (hc _ hm _ (h.sub hC) (fun _ h' ↦ borel_ext h.sub hx hm (hs h'))
    (fun _ hh ↦ (h.positive_iff hx hm).mpr (hp _ hh))
    (fun _ h₁ _ h₂ hne h' ↦ hd _ h₁ _ h₂ hne ((h.positive_iff hx hm).mp h')))

/-- The section property in the pattern extensions implies it in the common ground. -/
theorem Projection.ground_sections (h : Projection P Q X D)
    (hs : ∀ G, ∀ hG : IsGeneric Q G, CaptureTraces.Sections (M.extend _ hG).carrier X) :
    CaptureTraces.Sections M.carrier X := by
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  exact sections_down (h.fixed _ hG) h.mem (hs _ hG)

end TopologyByExample.Forcing.CaptureTransport
