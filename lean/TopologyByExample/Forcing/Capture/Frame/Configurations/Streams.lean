/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Tests
public import TopologyByExample.Forcing.Capture.Frame.Traces.Words

/-!
# Reading a table along a chart

A total single-valued table gives an internal function on the configuration
domain, with measurable fibres for each coordinate. Restricting it to any
chart gives a Borel family of words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Table unpack unpack_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S H Y F m f : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- An internal family of words with measurable fibres on configurations. -/
structure Streams (V : Set ZFSet.{u}) [TransitiveModel V] (X S Y H F : ZFSet.{u}) : Prop where
  mem : F ∈ V
  func : ZFSet.IsFunc S (funsIn V ZFSet.omega Y) F
  allowed : ∀ z ∈ S, apply F z ⊆ H
  fibres : ∀ j ∈ ZFSet.omega.{u}, ∀ y ∈ Y,
    Check V X S (fun z ↦ apply (apply F z) j = y)

namespace Base

variable (h : Base V X S)
include h

/-- An internal code for the table on its arguments. -/
theorem table_code (ht : Table S (tests V X S) H G) :
    ∃ A ∈ V, ∀ z ∈ S, ∀ j ∈ ZFSet.omega.{u}, ∀ y ∈ S,
      ZFSet.pair z (ZFSet.pair j y) ∈ A ↔ G z j y := by
  refine ⟨_, h.test_mem ht.test.test, fun z hz j hj y hy ↦ ?_⟩
  rw [ZFSet.mem_sep, unpack_pair, unpack_pair]
  exact and_iff_right (h.domain.pair hz (h.domain.pair (h.domain.nat hj) hy))

/-- A total single-valued table is represented by an internal family of words. -/
theorem streams (hy : Y ∈ V) (hs : H ⊆ ZFSet.prod ZFSet.omega Y)
    (ht : Table S (tests V X S) H G)
    (hu : ∀ z ∈ S, ∀ i ∈ ZFSet.omega, ∃! x, x ∈ S ∧ G z i x) :
    ∃ F, Streams V X S Y H F ∧
      ∀ z ∈ S, ∀ i ∈ ZFSet.omega, ∀ x, x ∈ S ∧ G z i x ↔ apply (apply F z) i = x := by
  have hv := h.mem_S
  obtain ⟨A, ha, he⟩ := h.table_code ht
  let R z i y := y ∈ S ∧ ZFSet.pair z (ZFSet.pair i y) ∈ A
  have hd : Definable2 V fun z f ↦ ∀ i ∈ ZFSet.omega.{u}, R z i (apply f i) := by
    unfold R
    zfdef [def_app, app_mem]
  obtain ⟨F, hf, hff, h'⟩ := exists_selector_of_definable hv (funsIn_mem omega_mem hy) hd
    fun z hz ↦ by
      have hzv := trans hv hz
      have hd' : Definable2 V (R z) := by unfold R; zfdef
      obtain ⟨f, hf, hff, he'⟩ := exists_selector_of_definable omega_mem hy hd'
        fun j hj ↦ by
          obtain ⟨y, ⟨hy, h⟩, -⟩ := hu z hz j hj
          exact ⟨_, (ZFSet.pair_mem_prod.mp (hs (ht.allowed _ hz _ hj _ hy h))).2,
            hy, (he _ hz _ hj _ hy).mpr h⟩
      exact ⟨_, (mem_funsIn omega_mem hy).mpr ⟨hf, hff⟩, he'⟩
  have hh (z) (hz : z ∈ S) (i) (hi : i ∈ ZFSet.omega) :
      apply (apply F z) i ∈ S ∧ G z i (apply (apply F z) i) :=
    ⟨(h' _ hz _ hi).1, (he _ hz _ hi _ (h' _ hz _ hi).1).mp (h' _ hz _ hi).2⟩
  have hr (z) (hz : z ∈ S) (i) (hi : i ∈ ZFSet.omega) (x) :
      x ∈ S ∧ G z i x ↔ apply (apply F z) i = x :=
    ⟨fun h ↦ (hu _ hz _ hi).unique (hh _ hz _ hi) h, fun e ↦ e ▸ hh _ hz _ hi⟩
  refine ⟨_, ⟨hf, hff, fun z hz p hp ↦ ?_, fun j hj y _ ↦ ?_⟩, hr⟩
  · have hg := ((mem_funsIn omega_mem hy).mp (apply_mem_codomain hff hz)).2
    obtain ⟨j, hj, x, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hp)
    obtain ⟨hx, hG⟩ := (hr _ hz _ hj x).mpr (apply_eq_of_mem (isFunction_of_isFunc hg) hp)
    exact ht.allowed _ hz _ hj _ hx hG
  by_cases hy : y ∈ S
  · have hh : Check V X S (fun z ↦ G z j y) :=
      ht.test (fun | 0 => fun z ↦ z | 1 => fun _ ↦ j | _ => fun _ ↦ y)
        (fun i ↦ by
          rcases i with _ | _ | _
          · exact .var
          · exact .const (h.domain.nat hj)
          exact .const hy)
    exact hh.of_iff fun z hz ↦ (and_iff_right hy).symm.trans (hr _ hz _ hj _)
  have hem : Check V X S (fun _ ↦ False) := by
    unfold Check Capture.Trace.Test
    rw [show ZFSet.sep (fun _ ↦ False) S = ∅ from ZFSet.ext fun _ ↦ by simp]
    exact h.closed.empty
  exact hem.of_iff fun _ hz ↦ (iff_false_intro fun he ↦ hy ((hr _ hz _ hj _).mpr he).1).symm

/-- Restricting to one chart gives Borel words on the power. -/
theorem words (hy : Y ∈ V) (hF : Streams V X S Y H F)
    (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    ∃ g, Words V X m Y H g ∧ ∀ t ∈ tuples V X m, apply g t = apply F (apply f t) := by
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem h.mem_X h.mem_S _ hv) hf
  have hFv := hF.mem
  have hd : Definable2 V fun t u ↦ u = apply F (apply f t) := by zfdef [def_app, app_mem]
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable (tuples_mem _ h.mem_X _ hv)
    (funsIn_mem omega_mem hy) hd fun _ ht ↦
      ⟨_, apply_mem_codomain hF.func (h.value hv hf ht), rfl⟩
  refine ⟨_, ⟨hg, hgf, fun t ht ↦ ?_, fun j hj y hy ↦ ?_⟩, he⟩
  · rw [he _ ht]
    exact hF.allowed _ (h.value hv hf ht)
  exact (h.read (hF.fibres _ hj _ hy) hm hf).of_iff fun _ ht ↦ by rw [he _ ht]

end Base

end TopologyByExample.Forcing.CaptureFrame
