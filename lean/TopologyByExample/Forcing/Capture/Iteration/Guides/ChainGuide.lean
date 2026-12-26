/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.ChainSchedule
public import TopologyByExample.Forcing.Capture.Frame.Base.SelectLists

/-!
# Guides with a record of the decisions

The schedule includes a single task for all parameters of each test.
Consequently the stages record when every test is settled. They also
record the response to each feasible additional request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace.Chain

open TransitiveModel
open CaptureGuides (total)

variable {V M : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel M]
  {S X B I Y C e f U : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ : ZFSet.{u} → ZFSet.{u} → Prop} {Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Use one dense task per test, with simultaneous decisions at all parameters. -/
theorem all_dense (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (he : e ∈ B) : Dense S B P (fun g ↦ Answers S B S e g Y) Y := by
  intro g _ hg
  obtain ⟨b, v, hb, hh, hv, hd⟩ := decide_all F hs hP hi hg (binary_row F.alg he)
  obtain ⟨hc, hr, _⟩ := hb.code F.alg hP
  refine ⟨_, hb.test.test, hc, hr.trans hh, _, hv.test, fun z hz ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := (hr.trans hd) z hz
  exact ⟨x, hx, fun l hl hh ↦ (he l hl hh).trans
    (ZFSet.mem_sep.trans (and_iff_right hz)).symm⟩

/-- A stage with a single answer scheme for this whole test. -/
def Settled (S B Y C e : ZFSet.{u}) : Prop := ∃ g ∈ C, Answers S B S e g Y

/-- A construction of a guide with the stages realizing its requested tasks. -/
structure Record (V : Set ZFSet.{u}) [TransitiveModel V] (S B : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Y C : ZFSet.{u})
    (Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (U f : ZFSet.{u}) : Prop
    extends Stages V S B P Y C Act f where
  /-- Every row of every accepted scheme is large. -/
  contains : ∀ δ ∈ aleph1In V, apply f δ ⊆ realized S B U
  /-- Each test has been settled by some stage. -/
  settled : ∀ e ∈ B, ∃ δ ∈ aleph1In V, Settled S B Y (apply f δ) e

/-- Meet the list and decision tasks while recording all stages. -/
theorem run (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hl : AddsLists M V S B P Y) (hΓ : Scheme S B P Γ)
    (hd : Definable3 V Act) :
    ∃ U, TestGuide V S B Y P Γ U ∧ Lists M V S B U Y ∧
      ∃ f, Record V S B P Y {code S Γ} Act U f := by
  have hS := hs.domain
  have hB := hs.tests
  have hY := trans hB hP.letters
  have ht : Tasks V B (fun e g ↦ Answers S B S e g Y) :=
    ⟨hB, ⟨_, F.empty_test⟩, hs.size, by unfold Answers Requires row; zfdef⟩
  have ht' := list_tasksOn F hs hY
  obtain ⟨hg, hr, _⟩ := hΓ.code F.alg hP
  obtain ⟨f, hf, hh⟩ := schedule F hs hP hi (singleton_state hs hΓ.test.test hg) hd
    (ht.combine ht')
  have h := hf.chain hs
  obtain ⟨hdec, hlist⟩ := ht.split ht' hh
  have hset (e) (he : e ∈ B) := hdec _ he (all_dense F hs hP hi he)
  have ha : Deciding F (total f) Y := by
    intro e he m
    obtain ⟨g, hg, v, hv, hh⟩ := hset e he
    exact ⟨g, hg, v, hv, fun _ hz ↦ hh _ (ZFSet.mem_sep.mp hz).1⟩
  have hb : code S Γ ∈ total f :=
    let hz := omega_subset_aleph1In (M := V) ZFSet.omega_zero
    hf.subset hz (hf.initial _ hz (ZFSet.mem_singleton.mpr rfl))
  have hu := h.toTestGuide (Γ := Γ) F hs hP (sUnion_mem (ran_mem hf.mem)) ha
    fun u hu ↦ ⟨_, hb, hr u hu⟩
  have hsub : total f ⊆ realized S B (selections S B (total f) Y) :=
    fun g hg ↦ ZFSet.mem_sep.mpr ⟨h.sub hg, fun u hu ↦
      (h.large_selections F.alg hP.letters).mpr ⟨g, hg, u, hu, fun _ _ ↦ id⟩⟩
  refine ⟨_, hu, lists_of_meets hmv F hs hP hi hl hu.sub ?_, f, hf,
    fun _ hδ _ hg ↦ hsub (hf.subset hδ hg), ?_⟩
  · intro j hj hd
    obtain ⟨g, hg, hh⟩ := hlist j hj hd
    exact ⟨g, hsub hg, hh⟩
  intro e he
  obtain ⟨g, hg, ha⟩ := hset e he
  obtain ⟨δ, hδ, hg⟩ := hf.total_iff.mp hg
  exact ⟨δ, hδ, g, hg, ha⟩

end TopologyByExample.Forcing.Capture.Trace.Chain
