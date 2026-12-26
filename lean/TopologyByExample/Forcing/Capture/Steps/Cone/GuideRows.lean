/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.Projection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideTable
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions

/-!
# The cone order as a family of guides

Directedness of a cone guide puts the intersection of any two of its
members back in the guide. Decisions use the Borel representative of
a coded event.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel


open CaptureTraces CaptureStart CaptureIteration

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X W U Ω n p q : ZFSet.{u}} {C : PositiveCone V X n}

theorem Guide.inter (h : C.Guide U) (hp : p ∈ U) (hq : q ∈ U) : p ∩ q ∈ U := by
  have hp' := h.filter.subset hp
  have hq' := h.filter.subset hq
  obtain ⟨r, hr, hrp, hrq⟩ := h.filter.directed hp hq
  have hs : r ⊆ p ∩ q := fun _ hz ↦ ZFSet.mem_inter.mpr
    ⟨C.sets.subset hrp hz, C.sets.subset hrq hz⟩
  have hb := borel_inter C.ground C.arity_mem (C.borel_of_mem hp') (C.borel_of_mem hq')
  have hr' := h.filter.subset hr
  have hi := C.mem_iff.mpr
    ⟨hb, positive_mono (C.pos hr') hs, fun _ hz ↦ C.sub hp' (ZFSet.mem_inter.mp hz).1⟩
  exact h.filter.upward hr hi ((C.le_iff hr' hi).mpr hs)

theorem Panel.cover (h : C.Panel M Ω W) : GuideCover C.poset Ω W where
  order := C.sets
  subset := fun d hd _ hp ↦ (h.guide d hd).filter.subset hp
  meet := fun d _ _ hd ↦ (h.guide d hd).inter
  cover := fun p ↦ h.covers p

theorem Guide.event_decisions {K : CTM.{u}} {C : PositiveCone K.carrier X n}
    (h : C.Guide U) (hc : TraceCCC K.carrier X) :
    GuideDecisions C.poset fun p ↦ p ∈ U := by
  intro T E t hT he ht
  obtain ⟨p, hp, hh⟩ := h.decide_code hc he (trans hT ht)
  exact ⟨p, h.filter.subset hp, hp, hh⟩

end TopologyByExample.Forcing.PositiveCone
