/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.PartAlgebra

/-!
# Generation of the configuration tests

Read a test separately on each chart and then use the countable
cover by restricted images. The generators suffice even before
assuming any projection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m f A B : ZFSet.{u}}

/-- A restriction to the part of a chart which lands in a given subset. -/
def Reaches (V : Set ZFSet.{u}) [TransitiveModel V] (X S A m f z : ZFSet.{u}) : Prop :=
  ∃ t ∈ tuples V X m, apply f t ∈ A ∧ Ready X S m f t ∧ apply f t = z

/-- Reaching the given subset from a fixed chart is an image of an inverse image. -/
theorem reaches_eq (V : Set ZFSet.{u}) [TransitiveModel V] (X S A m f : ZFSet.{u}) :
    ZFSet.sep (Reaches V X S A m f) S =
      part X S m f (pre (tuples V X m) f A) := by
  ext z
  rw [ZFSet.mem_sep, mem_part]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, ha, he⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, ha⟩, he⟩
  rintro ⟨t, ht, he⟩
  exact ⟨_, (ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2, he⟩

namespace Base

variable (h : Base V X S)
include h

/-- A whole test is recovered by taking a union over all charts. -/
theorem reached (ha : A ⊆ S) :
    A = ZFSet.sep (fun z ↦ ∃ m ∈ ZFSet.omega.{u},
      ∃ f ∈ charts V X S m, Reaches V X S A m f z) S := by
  ext z
  rw [ZFSet.mem_sep]
  constructor
  · intro hz
    obtain ⟨m, hm, f, hf, t, ht, hr, he⟩ := h.ready_cover (ha hz)
    exact ⟨ha hz, _, hm, _, hf, _, ht, he.symm ▸ hz, hr, he⟩
  rintro ⟨-, m, -, f, -, t, -, hz, -, he⟩
  exact he ▸ hz

/-- An internal σ-algebra containing all the generators contains every test. -/
theorem tests_le (hb : B ∈ V) (hc : SigmaClosed V S B) (hg : seeds V X S ⊆ B) :
    tests V X S ⊆ B := by
  intro A ha
  obtain ⟨ha, hs', hp⟩ := h.mem_tests.mp ha
  have hx := h.mem_X
  have hs := h.mem_S
  have hd : Definable3 V (Reaches V X S A) := by
    unfold Reaches
    zfdef [h.def_ready, def_tuples, tuples_mem, def_app, app_mem]
  have hd' : Definable2 V fun m z ↦ ∃ f ∈ charts V X S m, Reaches V X S A m f z := by
    zfdef [def_charts hx hs, charts_mem hx hs, hd]
  rw [h.reached hs']
  refine hc.indexed hs omega_mem isCountableIn_omega hd' fun m hm ↦ ?_
  have hv := trans (omega_mem (M := V)) hm
  have hdm : Definable2 V (Reaches V X S A m) := by zfdef [hd]
  refine hc.indexed hs (charts_mem hx hs _ hv) (h.charts_count hm) hdm fun f hf ↦ ?_
  rw [reaches_eq]
  exact h.part_in hm hf hb hc hg (hp _ hm _ hf)

/-- Every test belongs to the generated σ-algebra. -/
theorem tests_sub_generated : tests V X S ⊆ generated V S (seeds V X S) :=
  h.tests_le (generated_mem _ h.mem_S _ h.seeds_mem) (generated_closed h.mem_S _)
    fun _ ha ↦ generator h.mem_S (trans h.seeds_mem ha)
      ((mem_powersetIn h.mem_S).mp (ZFSet.mem_sep.mp ha).1).2 ha

/-- Under the projection hypothesis, the tests are exactly the generated σ-algebra. -/
theorem generated_eq (hsec : Sections V X) :
    tests V X S = generated V S (seeds V X S) :=
  ZFSet.ext fun _ ↦ ⟨fun ha ↦ h.tests_sub_generated ha, fun ha ↦
    ((mem_generated h.mem_S).mp ha).2.2 _ (tests_mem h.mem_X h.mem_S)
      h.closed (h.seeds_sub hsec)⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
