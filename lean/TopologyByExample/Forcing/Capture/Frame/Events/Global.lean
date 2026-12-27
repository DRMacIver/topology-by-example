/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Events.Represent

/-!
# A single representative in every generic extension

For each generic one of the generated codes agrees with the given
event. Choose representatives on a maximal antichain, and use a
countable mixture of them to obtain one representative everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}
variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Thin a dense family of local witnesses to countably many. -/
theorem pieces {R : ZFSet.{u} → Prop} (hc : HasCCC M.carrier P)
    (hd : Definable1 M.carrier R)
    (hdown : ∀ p q, P.Le q p → R p → R q)
    (h : ∀ G, IsGeneric P G → ∃ p ∈ G, R p) :
    ∃ D ∈ M.carrier, D ⊆ P.P ∧ IsCountableIn M.carrier D ∧
      (∀ p ∈ D, R p) ∧ ∀ G, IsGeneric P G → ∃ p ∈ D, p ∈ G := by
  have hv := sep_mem_of_definable hd P.P_mem
  obtain ⟨D, hd, hs, hh⟩ := exists_max_antichain_in_subset P hv ZFSet.sep_subset
  obtain ⟨hdv, ha⟩ := (mem_antichainsIn P).mp hd
  refine ⟨_, hdv, ha.1, hc _ hdv ha, fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).2, fun G hg ↦ ?_⟩
  have he : Definable1 M.carrier fun q ↦ ∃ p ∈ D, P.Le q p := by zfdef [definable_le P]
  obtain ⟨q, hq, ⟨p, hp, hqp⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem he
    fun u hu _ ↦ by
      obtain ⟨H, hH, hu'⟩ := exists_generic M P hu
      obtain ⟨v, hv, hr⟩ := h H hH
      obtain ⟨w, hw, hwu, hwv⟩ := hH.directed hu' hv
      obtain ⟨d, hd, r, hr, hrw, hrd⟩ := hh w
        (ZFSet.mem_sep.mpr ⟨hH.subset hw, hdown _ _ hwv hr⟩)
      exact ⟨_, hr, hrw.trans hwu, _, hd, hrd⟩
  exact ⟨_, hp, hg.upward hq (ha.1 hp) hqp⟩

/-- Forcing equality below the top is equivalent to equality in all extensions. -/
theorem same_iff (ht : T ∈ M.carrier) (he : Code P T E) (hf : Code P T F) :
    Same P T E F P.one ↔ ∀ G, IsGeneric P G → eval T E G = eval T F G := by
  refine ⟨fun h _ hg ↦ h.eq ht he hf hg hg.one_mem, fun h ↦ ?_⟩
  constructor
  · intro q _ _ t h' ha
    refine (forces_iff hf (trans ht h')).mpr fun G hg hq ↦ hf.eval_iff.mp ?_
    rw [← h _ hg]
    exact he.eval_iff.mpr ⟨_, hq, ha⟩
  · intro q _ _ t h' ha
    refine (forces_iff he (trans ht h')).mpr fun G hg hq ↦ he.eval_iff.mp ?_
    rw [h _ hg]
    exact hf.eval_iff.mpr ⟨_, hq, ha⟩

/-- A code whose interpretation is always in the generated σ-algebra. -/
structure Named (P : ForcingPoset M.carrier) (T K E : ZFSet.{u}) : Prop extends Code P T E where
  /-- This assertion is about every generic. -/
  test : ∀ G, ∀ hg : IsGeneric P G,
    eval T E G ∈ generated (M.extend P hg).carrier T K

/-- Generated codes are names for tests. -/
theorem Family.named (h : Family P T K B) (hb : Basis M.carrier T K)
    (he : E ∈ B) : Named P T K E :=
  ⟨h.code hb he, fun _ hg ↦ h.test hb hg he⟩

/-- Choose a generated code agreeing simultaneously for all generic filters. -/
theorem Named.represent (he : Named P T K E) (hc : HasCCC M.carrier P)
    (hb : Basis M.carrier T K) (h : Family P T K B) :
    ∃ F ∈ B, Same P T E F P.one := by
  have hB := h.mem
  have hE := he.mem
  have hd : Definable1 M.carrier fun p ↦ ∃ F ∈ B, Same P T E F p := by
    zfdef [def_same P hb.domain]
  obtain ⟨D, hd, hs, hcnt, ha, hm⟩ := pieces hc hd
    (fun _ _ h ⟨F, hf, hh⟩ ↦ ⟨_, hf, Same.mono hh h⟩) fun G hg ↦ by
      obtain ⟨F, hf, heq⟩ := h.represent hb hc hg (he.test _ hg)
      obtain ⟨p, hp, hh⟩ := same_of_eq hb.domain he.toCode (h.code hb hf) hg heq.symm
      exact ⟨_, hp, _, hf, hh⟩
  have hd' : Definable2 M.carrier fun p F ↦ Same P T E F p := by zfdef [def_same P hb.domain]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hd hB hd' ha
  have hcone : ∀ p ∈ M.carrier, cone P p ∈ M.carrier :=
    fun _ hp ↦ sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem
  have hd'' : Definable2 M.carrier fun F p ↦ F = mask (cone P p) T (apply f p) := by
    zfdef [def_mask hb.domain, def_cone P, hcone, def_app, app_mem]
  obtain ⟨F, hF, hF'⟩ := h.indexed hb hd hcnt hd'' fun _ hp ↦
    h.masking hb (region_cone (hs hp)) (apply_mem_codomain hff hp)
  refine ⟨_, hF, (same_iff hb.domain he.toCode (h.code hb hF)).mpr fun G hg ↦ ?_⟩
  have eq (p) (hp : p ∈ D) (hpg : p ∈ G) (t) :
      Happens E G t ↔ Happens (apply f p) G t := by
    have hc := h.code hb (apply_mem_codomain hff hp)
    rw [← he.toCode.eval_iff, ← hc.eval_iff, (hh _ hp).eq hb.domain he.toCode hc hg hpg]
  ext t
  rw [he.toCode.eval_iff, (h.code hb hF).eval_iff, hF']
  constructor
  · intro he
    obtain ⟨p, hp, hpg⟩ := hm _ hg
    refine ⟨_, hp, (happens_mask hg.toIsFilter (region_cone (hs hp))
      (h.code hb (apply_mem_codomain hff hp))).mpr ⟨?_, (eq p hp hpg t).mp he⟩⟩
    exact ⟨_, hpg, ZFSet.mem_sep.mpr ⟨hs hp, .refl (hs hp)⟩⟩
  · rintro ⟨p, hp, hm⟩
    obtain ⟨⟨q, hq, hqp⟩, hh⟩ := (happens_mask hg.toIsFilter (region_cone (hs hp))
      (h.code hb (apply_mem_codomain hff hp))).mp hm
    exact (eq p hp (hg.upward hq (hs hp) (ZFSet.mem_sep.mp hqp).2) t).mpr hh

end TopologyByExample.Forcing.CaptureEvents
