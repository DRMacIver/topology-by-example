/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Full
public import TopologyByExample.Forcing.Capture.Steps.Wide.Accurate
public import TopologyByExample.Forcing.Capture.Localize.Transport.Localization

/-!
# Transfer of trace properties and localization

The comparison of a prefix with the same prefix over a larger
preparation preserves the trace properties and localization. The
latter uses bounds and alphabets from an arbitrary common submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureStart CaptureTransport CaptureEvents CaptureWide

variable {N V W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V] [TransitiveModel W]
  {X Y H : ZFSet.{u}}

/-- A bounded alphabet from a smaller model is still bounded. -/
theorem Capture.Trace.Alphabet.mono (h : Capture.Trace.Alphabet V Y H) (hs : V ⊆ W) :
    Capture.Trace.Alphabet W Y H := by
  obtain ⟨_, ⟨⟨_, hb⟩, hsmall⟩, hsize⟩ := h.bound
  exact ⟨hs h.values, hs h.mem, h.sub, _, ⟨⟨_, hb.mono hs⟩, hsmall⟩, hsize⟩

/-- Localization is absolute when the bounds come from a common ground. -/
theorem CaptureStart.FixedCounts.localizes_iff (h : FixedCounts V W)
    (hn : N ⊆ V) (hx : X ∈ V) : Localizes N W X ↔ Localizes N V X := by
  refine ⟨localizes_down h hn hx, ?_⟩
  intro hl m hm w hw Y H ha F hf
  obtain ⟨L, hL, he⟩ := hl _ hm _ hw _ _ ha _ (h.words hx hm (ha.mono hn) hf)
  rw [tuples_ext h.sub hx hm]
  exact ⟨_, ⟨h.sub hL.mem, hL.sub, hL.bound⟩, he⟩

/-- A uniform support for the small sections is an old countable set. -/
theorem CaptureTransport.freshSections_down (h : FixedCounts V W) (hx : X ∈ V)
    (hs : FreshSections W X) : FreshSections V X := by
  intro n hn A ha
  obtain ⟨D, hd, hs, hc, hh⟩ := hs _ hn _ (borel_ext h.sub hx (ZFSet.omega_succ hn) ha)
  have hd' := h.old _ hx _ hd hs hc
  refine ⟨_, hd', hs, h.down hd' hc, ?_⟩
  unfold SupportsLast FreshAt LargeLast at hh
  rw [h.countable_subsets hx] at hh
  exact hh

/-- All three trace properties descend. -/
theorem CaptureTraces.Full.down (h : Full W X) (hf : FixedCounts V W) (hx : X ∈ V) :
    Full V X :=
  ⟨⟨ccc_down hf hx h.ccc, sections_down hf hx h.sections⟩, freshSections_down hf hx h.fresh⟩

/-- All three trace properties are absolute under an accurate extension. -/
theorem CaptureWide.Accurate.full_iff (h : Accurate V W) (hx : X ∈ V) :
    Full W X ↔ Full V X :=
  ⟨fun t ↦ t.down h.toFixedCounts hx,
    fun t ↦ t.fixed hx h.toFixedCounts (h.toFixedCounts.traceCCC hx t.ccc h.thin)⟩

end TopologyByExample.Forcing
