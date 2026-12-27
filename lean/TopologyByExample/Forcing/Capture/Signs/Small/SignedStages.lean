/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Initial
public import TopologyByExample.Forcing.Capture.Signs.Small.CertifiedGuide
public import TopologyByExample.Forcing.Capture.Signs.Small.Node
public import TopologyByExample.Forcing.Capture.Signs.Small.Requests

/-!
# Signed guides for the three kinds of stages

A tree guide chooses a prescribed node. At the stem of a fan we can
impose the speed or the column requirements. The sign conditions use
the same program and labels in all three cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

open Rule CaptureTraces

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {b J T R : ZFSet.{u}} {J₀ : Size.{u}} {Mask : Columns.{u}}

variable (h : Base V X S) (F : Frame V S X (tests V X S))
  (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
  (hmv : M ⊆ V) (hl : Localizes M V S (tests V X S)) (hq : q ∈ V) (hn : N.Correct q)
  (hJ : J ∈ V) (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)

include h F hs hcc hmv hl hq hn hJ hw hw'

theorem tree_at (ht : CaptureGuides.Levels V Ω π) (hα : α ∈ Ω) (hk : k ∈ ZFSet.omega) :
    ∃ R ∈ V, Family V S (tests V X S) Ω π inhabited (restrict R Ω) ∧
      HasLists M V S (tests V X S) Ω (restrict R Ω) ∧ ({k} : ZFSet.{u}) ∈ apply R α ∧
      Signed N S (tests V X S) (aleph1In V) Ω π w q J R := by
  obtain ⟨I, hi⟩ := presents_inhabited V
  let K := tree F hs ht hi
  obtain ⟨R, hr, hh, hL, hc, hs⟩ := certified K hmv (ordinary_lists hmv F hl)
    (K.node_mem hα hk) hq hn hJ hw hw' (ordinary_reserve V) (select_ordinary h F hs hcc)
  refine ⟨R, hr, hh, hL, ?_, hs⟩
  rw [← signed_level hs hα]
  exact hh.selects F.alg.toDomain hα hk hc

theorem prediction (hc : Capture.Recoding V X C) (he : e ∈ V)
    (hi : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e) (hf : f ∈ omegaFunsIn V) :
    ∃ R ∈ V, NodeFilter M V S (tests V X S) (apply R ∅) ∧
      Predicting (apply R ∅) e f (ran C) ∧
      Signed N S (tests V X S) (aleph1In V) {∅} flat w q J R := by
  obtain ⟨I, hi'⟩ := presents_inhabited V
  let K := fan F hs (positive_inhabited F) hi'
  have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨R, hr, hh, hL, h₀, hs⟩ := certified K hmv (ordinary_lists hmv F hl)
    (K.seed_mem hz (ask_scheme F hs hc he hi hf)) hq hn hJ hw hw' (ordinary_reserve V)
    (select_ordinary h F hs hcc)
  have hu := hh.guide F.alg.toDomain hz h₀ (ask_escapes F.alg.toDomain)
  refine ⟨R, hr, ?_, ?_, hs⟩ <;> rw [← signed_level hs hz]
  · exact ⟨hu.mem, hu.ultra, hu.limits, hL _ hz⟩
  exact hu.predicting F hc he hf

theorem columns (hd : Data V L x Y) :
    ∃ R ∈ V, NodeFilter M V S (tests V X S) (apply R ∅) ∧
      CaptureSmall.Codes V L x Y (apply R ∅) ∧
      Signed N S (tests V X S) (aleph1In V) {∅} flat w q J R := by
  obtain ⟨I, hi⟩ := hd.presents hs.domain F.alg.toDomain
  let K := fan F hs (hd.positive hmv F hs hl) hi
  have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨R, hr, hh, hL, h₀, hs⟩ := certified K hmv (hd.addsLists hmv F hs hl)
    (K.seed_mem hz (hd.scheme F hs)) hq hn hJ hw hw' (coding_reserve hd hs.domain F.alg.toDomain)
    (select_coding h F hs hcc hd hmv hl)
  have hu := hh.guide F.alg.toDomain hz h₀ (escapes L F.alg.toDomain)
  refine ⟨R, hr, ?_, ?_, hs⟩ <;> rw [← signed_level hs hz]
  · exact ⟨hu.mem, hu.ultra, hu.limits, hL _ hz⟩
  exact ⟨fun _ hn ↦ hu.initial _ (F.alg.nat hn), fun _ hα ↦ hd.guide_right hα hu⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
