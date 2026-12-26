/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Values

/-!
# Pure truth via one level of a tree

The inverse system of level ultrafilters tests any event decided on one
level by its set of successful nodes there. In particular the resulting
truth assignment commutes with complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureVertices CaptureEvents

namespace Tall

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {Ω π α β γ k l a b n B C D E F X Y U R S T p q r x y z f m t : ZFSet.{u}}

variable (H : Tall M.carrier Ω π)
include H

open Capture.Trace

/-- A recognized condition forces the event. -/
def Value (D E t : ZFSet.{u}) : Prop :=
  ∃ p ∈ H.poset.P, Marks Ω D p ∧ CaptureEvents.Forces H.poset E p t

variable (A : CaptureGuides.Family M.carrier S B Ω π inhabited D)
include A

/-- A recognized region meets a cone in any large set on any level. -/
theorem meets (hp : p ∈ H.poset.P) (hm : Marks Ω D p) (ha : α ∈ Ω)
    (hy : Y ∈ apply D α) :
    ∃ k ∈ Y, ∃ G, IsGeneric H.poset G ∧ p ∈ G ∧ cone Ω π α k ∈ G := by
  obtain ⟨β, hb, hh⟩ := hm
  obtain ⟨γ, hg, hag, hbg⟩ := H.levels.two ha hb
  obtain ⟨l, hl, hn, hy'⟩ := (A.ultra _ hg).both (marks_lift H.levels A hp hb hg hbg hh)
    (A.pull _ hg _ ha hag _ hy)
  obtain ⟨G, hG, hq⟩ := exists_generic M H.poset (mem_cones H.levels hg hl)
  have hcone := mem_cones H.levels ha (H.levels.letter hg ha hag hl)
  exact ⟨_, hy', G, hG, hG.upward hq hp (cone_le H.levels hp hn),
    hG.upward hq hcone (cone_le H.levels hcone (mem_cone.mpr ⟨hg, hl, hag, rfl⟩))⟩

/-- A large set of cones which force the event gives a recognized
condition forcing the event. -/
theorem value_of_large (ht : t ∈ M.carrier) (he : Code H.poset T E) (ha : α ∈ Ω)
    (hh : Large (apply D α) fun k ↦ CaptureEvents.Forces H.poset E (cone Ω π α k) t) :
    H.Value D E t := by
  obtain ⟨Y, hy, hf⟩ := hh
  obtain ⟨k, hk, hk'⟩ := (A.ultra _ ha).witness _ hy
  have hs := (A.ultra _ ha).nat hy
  have hp := generated H.levels ha (trans (A.value ha) hy) hk hk'
  refine ⟨_, hp, ⟨_, ha, _, hy, fun l hl ↦ mem_above.mpr ⟨ha, hs hl, fun _ h ↦ h,
    by rwa [H.levels.refl _ ha _ (hs hl)]⟩⟩, (forces_iff he ht).mpr ?_⟩
  intro G hg hg'
  obtain ⟨n, hn, hh⟩ := generic_cone H.levels hg ha
  obtain ⟨q, hq, hx, hy⟩ := hg.directed hh hg'
  obtain ⟨β, _, l, _, he', hf'⟩ := (compatible H.levels (hg.subset hh) hp).mp
    ⟨_, hg.subset hq, hx, hy⟩
  have hm := (mem_above.mp hf').2.2.2
  rw [(mem_cone.mp he').2.2.2] at hm
  exact (hf n hm).truth he.mem ht hg hh

/-- If a level determines the event, its positive answer is exactly
membership in the level ultrafilter. -/
theorem value_iff (ht : t ∈ M.carrier) (he : Code H.poset T E) (ha : α ∈ Ω)
    (hy : Y ∈ powersetIn M.carrier ZFSet.omega)
    (hv : ∀ k ∈ ZFSet.omega, ∀ G, IsGeneric H.poset G → cone Ω π α k ∈ G →
      (Happens E G t ↔ k ∈ Y)) :
    H.Value D E t ↔ Y ∈ apply D α := by
  constructor
  · rintro ⟨p, hp, hm, hf⟩
    refine ((A.ultra _ ha).ultra _ hy).resolve_right fun h ↦ ?_
    obtain ⟨k, hk, G, hg, hp', hk'⟩ := H.meets A hp hm ha h
    obtain ⟨hk, hn⟩ := ZFSet.mem_sdiff.mp hk
    exact hn ((hv _ hk _ hg hk').mp (hf.truth he.mem ht hg hp'))
  intro hh
  refine H.value_of_large A ht he ha ⟨_, hh, ?_⟩
  intro k hk
  exact (forces_iff he ht).mpr fun G hg hn ↦
    (hv _ ((A.ultra _ ha).nat hh hk) _ hg hn).mpr hk

/-- The guide cannot recognize conditions on opposite sides of a column. -/
theorem consistent (ht : T ∈ M.carrier) (he : Code H.poset T E) (ht' : t ∈ T)
    (hp : H.Value D E t) (hn : H.Value D (opposite H.poset T E) t) : False := by
  obtain ⟨p, hp, hm, hf⟩ := hp
  obtain ⟨q, hq, hm', hf'⟩ := hn
  have hr := (marks_inter H.levels A hp hq hm hm').1
  obtain ⟨G, hg, hh⟩ := exists_generic M H.poset hr
  have ha := hg.upward hh hp ((le_order H.levels).mpr
    ⟨hr, hp, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩)
  have hb := hg.upward hh hq ((le_order H.levels).mpr
    ⟨hr, hq, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩)
  exact (happens_opposite ht he hg ht').mp
    (hf'.truth (opposite_code H.poset ht he.mem).mem (trans ht ht') hg hb)
    (hf.truth he.mem (trans ht ht') hg ha)

/-- Each event or its opposite receives a positive answer. -/
theorem decides (ht : T ∈ M.carrier) (he : Code H.poset T E) (ht' : t ∈ T) :
    H.Value D E t ∨ H.Value D (opposite H.poset T E) t := by
  have htv := trans ht ht'
  have hE := he.mem
  obtain ⟨α, ha, hd⟩ := H.high (P := fun q ↦ CaptureEvents.Forces H.poset E q t ∨
      Refutes H.poset E q t) (by zfdef [def_forces H.poset, def_refutes H.poset]) (by
    intro p hp
    by_cases h : CaptureEvents.Forces H.poset E p t
    · exact ⟨_, hp, .refl hp, .inl h⟩
    obtain ⟨q, hq, hl, hh⟩ := refute_of_not h
    exact ⟨_, hq, hl, .inr hh⟩)
  let Y := ZFSet.sep (fun k ↦ ∃ q ∈ H.poset.P, ZFSet.pair α k ∈ q ∧
    CaptureEvents.Forces H.poset E q t) ZFSet.omega
  have ha' := trans H.levels.indices ha
  have hP := H.poset.P_mem
  have hy : Y ∈ M.carrier := sep_mem_of_definable
    (by zfdef [def_forces H.poset]) omega_mem
  rcases (A.ultra _ ha).ultra Y ((mem_powersetIn omega_mem).mpr
    ⟨hy, ZFSet.sep_subset⟩) with h | h
  · refine .inl (H.value_of_large A htv he ha ⟨_, h, ?_⟩)
    intro k hk
    obtain ⟨-, q, hq, hn, hh⟩ := ZFSet.mem_sep.mp hk
    exact hh.mono (cone_le H.levels hq hn)
  refine .inr (H.value_of_large A htv (opposite_code H.poset ht he.mem) ha ⟨_, h, ?_⟩)
  intro k hk
  obtain ⟨hk, hn⟩ := ZFSet.mem_sdiff.mp hk
  obtain ⟨q, hq, heq, hh⟩ := hd _ ha (fun _ h ↦ h) _ hk
  have hr := hh.resolve_left fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hk, _, hq, heq, h⟩)
  exact ((opposite_code H.poset ht he.mem).forces
    (at_opposite.mpr ⟨hq, ‹t ∈ T›, hr⟩)).mono (cone_le H.levels hq heq)

end Tall


end TopologyByExample.Forcing.CaptureBranch
