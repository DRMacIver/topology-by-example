/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Streams
public import TopologyByExample.Forcing.Capture.Frame.Traces.Ground
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Localization on configurations

Choose a small slalom for the restriction of the table to each chart.
Countably many such choices suffice and can be merged within the original
budget. Every configuration is the value of one of the charts.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open PartitionForcing (Width Slim slice)
open Filter (atTop)
open Capture.Trace (Budget Alphabet)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X S Y H F I : ZFSet.{u}} {r c : ℕ → ℕ}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The slalom eventually captures the streams at every value of a chart. -/
def TracksChart (V : Set ZFSet.{u}) [TransitiveModel V] (X F m f L : ZFSet.{u}) : Prop :=
  ∀ t ∈ tuples V X m, ∀ᶠ n in atTop, apply (apply F (apply f t)) (zfNat n) ∈ slice L n

/-- The slalom property on one chart is first-order. -/
theorem def_tracksChart (hx : X ∈ V) (hf : F ∈ V) :
    Definable3 V (TracksChart V X F) := by
  have hd : Definable3 V fun m f L ↦ ∀ t ∈ tuples V X m, ∃ i ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, i ⊆ j → ZFSet.pair j (apply (apply F (apply f t)) j) ∈ L := by
    zfdef [def_tuples, tuples_mem]
  refine hd.of_iff fun _ _ ↦ ⟨fun h t ht ↦ ?_, fun h t ht ↦ ?_⟩
  · obtain ⟨i, hi, h⟩ := h _ ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
    exact Filter.eventually_atTop.2 ⟨k, fun n hn ↦ h _ (zfNat_mem_omega n)
      (zfNat_subset_iff.mpr hn)⟩
  obtain ⟨k, h⟩ := Filter.eventually_atTop.1 (h _ ht)
  refine ⟨_, zfNat_mem_omega k, fun j hj hle ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  exact h _ (zfNat_subset_iff.mp hle)

namespace Base

variable (h : Base V X S)
include h

/-- Choose a countable set meeting a definable requirement for each chart. -/
theorem chart_choices (hi : I ∈ V) (hd : Definable3 V R)
    (hr : ∀ m ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S m, ∃ y ∈ I, R m f y) :
    ∃ K ∈ V, K ⊆ I ∧ IsCountableIn V K ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S m, ∃ y ∈ K, R m f y := by
  have hx := h.mem_X
  have hs := h.mem_S
  let Q (m D : ZFSet.{u}) := ∀ f ∈ charts V X S m, ∃ y ∈ D, R m f y
  have hq : Definable2 V Q := by
    unfold Q
    zfdef [hd, def_charts hx hs, charts_mem hx hs]
  obtain ⟨K, hk, hs', hc, hh⟩ := witness_union omega_mem isCountableIn_omega hi hq fun m hm ↦ by
    have hv := trans (omega_mem (M := V)) hm
    have hf := charts_mem hx hs _ hv
    have hr' : Definable2 V (R m) := by zfdef [hd]
    obtain ⟨g, hg, hgf, hh⟩ := exists_selector_of_definable hf hi hr' (hr m hm)
    refine ⟨_, ran_mem hg, ?_, isCountableIn_ran hf (h.charts_count hm) hg hgf,
      fun _ he ↦ ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf he⟩, hh _ he⟩⟩
    intro y hy
    obtain ⟨_, he⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hgf.1 he)).2
  refine ⟨_, hk, hs', hc, fun m hm f hf ↦ ?_⟩
  obtain ⟨D, -, hs, hd⟩ := hh _ hm
  obtain ⟨y, hy, hr⟩ := hd _ hf
  exact ⟨_, hs hy, hr⟩

/-- Localization for the internal family of streams. -/
theorem track (hmv : M ⊆ V) (hl : Localizes M V X)
    (hc : Budget M c) (hH : Alphabet M Y H) (hF : Streams V X S Y H F) :
    ∃ L, Slim V Y c L ∧ Tracks S F L := by
  obtain ⟨r, hr, hp⟩ := hc.root
  obtain ⟨ρ, hρ⟩ := hr.code
  have hw := hρ.mono hmv
  have hy := hmv hH.values
  obtain ⟨K, hk, hs, hcnt, hh⟩ := h.chart_choices (slaloms_mem hy hw)
      (def_tracksChart h.mem_X hF.mem) fun m hm f hf ↦ by
    obtain ⟨g, hg, he⟩ := h.words hy hF hm hf
    obtain ⟨L, hL, ht⟩ := hl _ hm _ hr _ _ hH _ hg
    refine ⟨_, (mem_slaloms hy).mpr hL, fun _ hu ↦ ?_⟩
    rw [← he _ hu]
    exact ht _ hu
  obtain ⟨L, hL, h'⟩ := merge hy hk hcnt hs hw hr.grows hr.one hp
  refine ⟨_, hL, fun z hz ↦ ?_⟩
  obtain ⟨m, hm, f, hf, t, ht, rfl⟩ := h.cover hz
  obtain ⟨D, hd, he⟩ := hh _ hm _ hf
  exact ((he t ht).and (h' D hd)).mono fun _ h ↦ h.2 h.1

/-- Localization on finite powers suffices for the full configuration domain. -/
theorem localizes (hmv : M ⊆ V) (hl : Localizes M V X) :
    Capture.Trace.Localizes M V S (tests V X S) := by
  intro c hc Y H hH G ht hu
  obtain ⟨F, hF, he⟩ := h.streams (hmv hH.values) hH.sub ht hu
  obtain ⟨L, hL, h⟩ := h.track hmv hl hc hH hF
  refine ⟨_, hL, fun _ hz ↦ (h _ hz).mono fun n hn y hy ↦ ?_⟩
  exact (he _ hz _ (zfNat_mem_omega n) _).mp hy ▸ hn

end Base

end TopologyByExample.Forcing.CaptureFrame
