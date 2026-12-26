/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Lists
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Localization
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Pointwise lists on the configuration space

In the initial model we may keep countably many slaloms
of width one more than the coordinate. For any Borel request
over a countable alphabet, one such slalom answers the entire
request at a given parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

open CaptureTraces CreatureQSet

theorem stream_lists (h : Base V c.X S)
    {H : ZFSet.{u}} (hy : Y ∈ V) (hyc : IsCountableIn V Y)
    (hF : Streams V c.X S Y H F) :
    ∃ K ∈ V, IsCountableIn V K ∧ (∀ L ∈ K, Slim V Y Nat.succ L) ∧
      ∀ t ∈ S, ∃ L ∈ K, apply F t ⊆ L := by
  obtain ⟨_, hw⟩ := exists_width_of_primrec (V := V) .succ
  have hs := slaloms_mem hy hw
  have hx := h.mem_X
  have hf := hF.mem
  have hd : Definable3 V fun m f D ↦ ∀ t ∈ tuples V c.X m, ∃ L ∈ D,
      apply F (apply f t) ⊆ L := by zfdef [def_app, app_mem, def_tuples, tuples_mem]
  obtain ⟨K, hk, hks, hkc, hh⟩ := h.chart_choices (cntSubsetsIn_mem hs) hd fun m hm f hf ↦ by
    obtain ⟨g, hg, he⟩ := h.words hy hF hm hf
    obtain ⟨D, hd, hds, hdc, ht⟩ := all_lists c hm hy (.of_countable hy hyc) hw
      (fun k ↦ ⟨k, fun _ he ↦ he.step⟩) (fun _ ↦ Nat.succ_pos _) _ hg
    refine ⟨_, (mem_cntSubsetsIn hs).mpr ⟨hd, hds, hdc⟩, fun t ht' ↦ ?_⟩
    rw [← he t ht']
    exact ht t ht'
  refine ⟨_, sUnion_mem hk, isCountableIn_sUnion_of_isCountableIn hk hkc
    (fun _ he ↦ ((mem_cntSubsetsIn hs).mp (hks he)).2.2), ?_, fun z hz ↦ ?_⟩
  · intro L hl
    obtain ⟨D, hD, hd⟩ := ZFSet.mem_sUnion.mp hl
    exact (mem_slaloms hy).mp (((mem_cntSubsetsIn hs).mp (hks hD)).2.1 hd)
  obtain ⟨m, hm, f, hf, t, ht, rfl⟩ := h.cover hz
  obtain ⟨D, hd, he⟩ := hh _ hm _ hf
  obtain ⟨L, hl, hL⟩ := he _ ht
  exact ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hd, hl⟩, hL⟩

/-- A family of functions into a countable alphabet, Borel in a parameter. -/
structure Request (S B Y : ZFSet.{u})
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  test : Ternary S B G
  target : ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∀ y ∈ S, G t i y → y ∈ Y
  total : ∀ t ∈ S, ∀ i ∈ ZFSet.omega, ∃! y, y ∈ S ∧ G t i y

end Origin

end TopologyByExample.Forcing.CaptureSmall
