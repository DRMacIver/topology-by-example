/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Meet

/-!
# A coherent family recognizes regions

A region is recognized when its section on one level is large. Sections
on all higher levels are then large as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

open Capture.Trace

/-- The guide recognizes a region on some level. -/
def Marks (Ω D R : ZFSet.{u}) : Prop :=
  ∃ α ∈ Ω, Large (apply D α) fun l ↦ ZFSet.pair α l ∈ R

/-- Recognizing a region is first-order. -/
theorem marks_def (ho : Ω ∈ V) (hd : D ∈ V) : Definable1 V (Marks Ω D) := by
  unfold Marks Large
  zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]

/-- A region containing a recognized region is itself recognized. -/
theorem marks_mono (hp : Marks Ω D p) (hs : p ⊆ q) : Marks Ω D q := by
  obtain ⟨α, ha, A, hA, h⟩ := hp
  exact ⟨_, ha, _, hA, fun l hl ↦ hs (h l hl)⟩

variable (L : Levels V Ω π) (H : Family V S B Ω π inhabited D)

include L H

/-- A guide always recognizes the top condition. -/
theorem marks_top : Marks Ω D (order L).one :=
  ⟨_, L.zero, _, (H.ultra _ L.zero).top, fun _ hl ↦ node_iff.mpr ⟨L.zero, hl⟩⟩

/-- Recognition at any level propagates to higher levels. -/
theorem marks_lift (hr : R ∈ (order L).P) (ha : α ∈ Ω) (hb : β ∈ Ω) (hab : α ⊆ β)
    (hh : Large (apply D α) fun k ↦ ZFSet.pair α k ∈ R) :
    Large (apply D β) fun l ↦ ZFSet.pair β l ∈ R := by
  refine (H.ultra _ hb).mono (H.lift hb ha hab hh) ?_
  intro l hl hn
  exact cone_sub L hr hn (mem_cone.mpr ⟨hb, hl, hab, rfl⟩)

/-- Once the region is determined by the indicated level, its section
there is large if it is large anywhere. -/
theorem marks_level (hr : R ∈ (order L).P) (ha : α ∈ Ω) (hf : From Ω π R α)
    (hb : β ∈ Ω) (hab : α ⊆ β) (hm : Marks Ω D R) :
    Large (apply D β) fun l ↦ ZFSet.pair β l ∈ R := by
  obtain ⟨δ, hd, hh⟩ := hm
  obtain ⟨γ, hg, hbg, hdg⟩ := L.two hb hd
  have hh' := marks_lift L H hr hd hg hdg hh
  have hs : sectionAt R β ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr
      ⟨section_mem ((mem_order L).mp hr).1 (trans L.indices hb), fun _ he ↦ (mem_section.mp he).1⟩
  refine ⟨_, (H.lift_iff hg hb hbg hs).mp ?_, fun _ he ↦ (mem_section.mp he).2⟩
  exact (H.ultra _ hg).mono hh' fun _ hl he ↦ mem_section.mpr
    ⟨L.letter hg hb hbg hl, (later L ha hf hb hab hg hbg hl).mp he⟩

/-- A guide recognizing two conditions recognizes their intersection. -/
theorem marks_inter (hp : p ∈ (order L).P) (hq : q ∈ (order L).P)
    (mp : Marks Ω D p) (mq : Marks Ω D q) :
    p ∩ q ∈ (order L).P ∧ Marks Ω D (p ∩ q) := by
  obtain ⟨α, ha, ma⟩ := mp
  obtain ⟨β, hb, mb⟩ := mq
  obtain ⟨γ, hg, hag, hbg⟩ := L.two ha hb
  obtain ⟨a, ha, ea⟩ := marks_lift L H hp ha hg hag ma
  obtain ⟨b, hb, eb⟩ := marks_lift L H hq hb hg hbg mb
  have hi := (H.ultra _ hg).inter _ ha _ hb
  obtain ⟨l, -, he⟩ := (H.ultra _ hg).witness _ hi
  exact ⟨inter_mem L hp hq (ea _ (ZFSet.mem_inter.mp he).1) (eb _ (ZFSet.mem_inter.mp he).2),
    _, hg, _, hi, fun _ hz ↦ ZFSet.mem_inter.mpr
      ⟨ea _ (ZFSet.mem_inter.mp hz).1, eb _ (ZFSet.mem_inter.mp hz).2⟩⟩

omit H in
/-- Selecting a node ensures recognition of its entire cone. -/
theorem marks_cone (ha : α ∈ Ω) (hk : k ∈ ZFSet.omega) (h : ({k} : ZFSet.{u}) ∈ apply D α) :
    Marks Ω D (cone Ω π α k) := by
  refine ⟨_, ha, _, h, ?_⟩
  intro l hl
  rw [ZFSet.mem_singleton.mp hl]
  exact root L ha hk


end TopologyByExample.Forcing.CaptureBranch
