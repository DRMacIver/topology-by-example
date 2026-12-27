/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Formula
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Seen

/-!
# Support by a condition from truth throughout its cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d A X y v z : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Iter

variable {G : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- If every generic containing a specified condition has a supported answer, the
condition itself supports that answer, with one common remaining pattern. -/
theorem supported_iff (I : C.Iter f i) (hp : p ∈ I.poset.P) (hs : C.Pattern i s)
    (hc : C.Sound f i) (ht : t ∈ M.carrier)
    (hE : Code I.augmented T E) : I.Supported s E p t ↔
      ∀ G, IsGeneric I.poset G → p ∈ G → I.Seen s E G t := by
  refine ⟨fun h _ _ hg ↦ ⟨p, hg, h⟩, fun h ↦ ?_⟩
  obtain ⟨A, D⟩ := I.decision hE.mem ht
  obtain ⟨y, hy, hys, hd⟩ := hs.spans D hc
  refine ⟨y, hy, hys, fun v hv hl ↦ ?_⟩
  obtain ⟨a, ha, r, hr, h₁, h₂⟩ := D.max.2 v hv
  obtain ⟨q, hq, w, -, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 ha)
  obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨h₁', hy'⟩ := prodPoset_le_iff.mp (h₁.trans hl)
  obtain ⟨h₂', hw'⟩ := prodPoset_le_iff.mp h₂
  have hw := (System.le_iff.mp (D.covers hy hd ha ⟨z, hz, hy', hw'⟩)).2.2
  obtain ⟨G, hG, hg⟩ := exists_generic M I.poset hx
  obtain ⟨u, hu, hu'⟩ := h _ hG (hG.upward hg hp h₁')
  exact ⟨_, h₁.mem_left, h₁, hE.down h₂ (D.positive hs.fn hu'
    (hG.toIsFilter.compat hu (hG.upward hg hq h₂')) ha (fun _ he ↦ hys (hw he)))⟩

/-- A generic implication of augmented events preserves support. -/
theorem Supported.imp (h : I.Supported s E p t) (ht : t ∈ M.carrier)
    (hE : Code I.augmented T E) (hF : Code I.augmented T F)
    (hi : ∀ G, IsGeneric I.augmented G → Happens E G t → Happens F G t) :
    I.Supported s F p t := by
  obtain ⟨b, hb, hbs, hf⟩ := h
  exact ⟨b, hb, hbs, (CaptureEvents.forces_iff hF ht).mpr
    fun G hG hp ↦ hi G hG (hf.truth hE.mem ht hG hp)⟩

/-- A generic implication of augmented events preserves matching truth. -/
theorem Witness.imp (h : J.Witness i G s E t) (ht : t ∈ M.carrier)
    (hE : Code J.augmented T E) (hF : Code J.augmented T F)
    (hi : ∀ K, IsGeneric J.augmented K → Happens E K t → Happens F K t) :
    J.Witness i G s F t := by
  obtain ⟨a, ha, hg, hm, hf⟩ := h
  exact ⟨a, ha, hg, hm, hf.imp ht hE hF hi⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
