/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Seen

/-!
# Reading projected events without mutual genericity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f p q a b u w s t T E A y : ZFSet.{u}}

open CaptureEvents CapturePatterns

namespace Iter

variable {G : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- Along any fixed pattern a supported event in a prefix generic has a direct witness. -/
theorem Seen.direct (h : I.Seen s E G t) (hG : IsGeneric I.poset G) (hs : C.Pattern i s)
    (hc : C.Sound f i) (ht : t ∈ V) (he : E ∈ V) :
    ∃ p ∈ G, ∃ w ∈ (C.sys.tail I.mem).P, w ⊆ s ∧ At E (ZFSet.pair p w) t := by
  obtain ⟨A, D⟩ := I.decision he ht
  obtain ⟨y, hy, hys, hd⟩ := hs.spans D hc
  obtain ⟨p, hp, w, ha, hw⟩ := D.hit_span hy hd hG
  obtain ⟨q, hq, hf⟩ := h
  have hws : w ⊆ s := fun _ hz ↦ hys (hw hz)
  exact ⟨p, hp, w, (ZFSet.pair_mem_prod.mp (D.max.1.1 ha)).2, hws,
    D.positive hs.fn hf (hG.toIsFilter.compat hq hp) ha hws⟩

/-- Truncating a witness gives support for the projected event at the shorter cut. -/
theorem supported_rho (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j)
    (hs : IsFunction s) (hT : T ∈ V) (ht : t ∈ T) (hE : E ∈ V)
    (hp : p ∈ J.poset.P) (hm : Matches i j s p C.indices) (hf : J.Supported s E p t) :
    I.Supported s (C.rho f i j T E) (restrict p i) t := by
  obtain ⟨b, hb, hbs, hf⟩ := hf
  have hb' := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub h (fun _ h ↦ h : C.κ ⊆ C.κ)) hb
  have hm' := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) J.sub) ((J.mem_iff.mp hp).suffix J.mem I.mem)
  let w := b ∪ restrict (guide p C.indices) (j \ i)
  have hw : w ∈ (C.sys.tail I.mem).P := System.mem_poset.mpr
    ⟨C.sys.union (System.mem_poset.mp hb').1 (System.mem_poset.mp hm').1
      (fun k m n h₁ h₂ ↦ hs.2 k m n (hbs h₁) (hm h₂)), by
        intro k hk
        obtain ⟨a, ha⟩ := mem_dom.mp hk
        exact (ZFSet.mem_union.mp ha).elim
          (fun h ↦ (System.mem_poset.mp hb').2 (mem_dom.mpr ⟨_, h⟩))
          fun h ↦ (System.mem_poset.mp hm').2 (mem_dom.mpr ⟨_, h⟩)⟩
  have hu := I.mem_iff.mpr ((J.mem_iff.mp hp).cut I.mem)
  exact ⟨w, hw, fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hbs h) fun h ↦ hm h,
    (I.rho_code J hT hE).forces
      ((I.at_rho J (ZFSet.pair_mem_prod.mpr ⟨hu, hw⟩) ht).mpr
        ⟨_, hp, _, hb, hf, .refl hu, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩)⟩

/-- Even without a joint generic the projected truth is exactly matching truth. -/
theorem seen_rho (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j) (hG : IsGeneric I.poset G)
    (hs : C.Pattern i s) (hc : C.Sound f i)
    (hT : T ∈ V) (ht : t ∈ T) (hE : E ∈ V) :
    I.Seen s (C.rho f i j T E) G t ↔ J.Witness i G s E t := by
  constructor
  · intro hw
    obtain ⟨u, hu, w, hw, hws, ha⟩ := hw.direct hG hs hc (trans hT ht) (I.rho_code J hT hE).mem
    obtain ⟨a, ha, b, hb, hf, hl, hbs, hm⟩ :=
      (I.at_rho J (ZFSet.pair_mem_prod.mpr ⟨hG.subset hu, hw⟩) ht).mp ha
    exact ⟨a, ha, hG.upward hu hl.mem_right hl, Matches.mono hm hws,
      b, hb, fun _ hz ↦ hws (hbs hz), hf⟩
  rintro ⟨p, hp, hg, hm, hf⟩
  exact ⟨_, hg, I.supported_rho J h hs.fn hT ht hE hp hm hf⟩

/-- Projecting twice is at least as permissive as a single projection. -/
theorem witness_iterate (_I : C.Iter f i) (J : C.Iter f j) (K : C.Iter f k)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hs : IsFunction s)
    (hT : T ∈ V) (ht : t ∈ T) (hE : E ∈ V) (h : K.Witness i G s E t) :
    J.Witness i G s (C.rho f j k T E) t := by
  obtain ⟨a, ha, hg, hm, hf⟩ := h
  exact ⟨_, J.mem_iff.mpr
    ((K.mem_iff.mp ha).cut J.mem), by rw [restrict_restrict_of_subset hij]; exact hg,
    hm.cut hjk, J.supported_rho K hjk hs hT ht hE ha (hm.tail hij) hf⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
