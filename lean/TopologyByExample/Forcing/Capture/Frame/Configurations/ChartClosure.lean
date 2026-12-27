/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Charts
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Support
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Countability and induction for charts

The projection functions are indexed by the finite arity, and the
bundle operation has unique values. The general closure lemma therefore
gives both countability and induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m f i t E : ZFSet.{u}}

namespace Base

variable (h : Base V X S)
include h

/-- A chart is an internal function on the indicated power. -/
theorem chart_func (hm : m ∈ V) (hf : f ∈ charts V X S m) :
    ZFSet.IsFunc (tuples V X m) S f :=
  ((mem_funsIn (tuples_mem _ h.mem_X _ hm) h.mem_S).mp (ZFSet.mem_sep.mp hf).1).2

/-- The value of a chart belongs to the configuration domain. -/
theorem value (hm : m ∈ V) (hf : f ∈ charts V X S m) (ht : t ∈ tuples V X m) :
    apply f t ∈ S :=
  apply_mem_codomain (h.chart_func hm hf) ht

/-- Each slot is read by an internal map. -/
theorem slot_exists (hm : m ∈ ZFSet.omega) (hi : i ∈ m) :
    ∃ f ∈ tuples V S (tuples V X m), Slot (tuples V X m) i f := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ h.mem_X _ hv
  have hiv := trans hv hi
  have hd : Definable2 V fun t y ↦ y = apply t i := by zfdef
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable ht h.mem_S hd fun t ht ↦
    ⟨_, h.vertex (apply_mem_codomain ((mem_tuples h.mem_X hm).mp ht) hi), rfl⟩
  exact ⟨_, (mem_funsIn ht h.mem_S).mpr ⟨hf, hff⟩, he⟩

/-- The set of all projections is countable. -/
theorem slots_count (hm : m ∈ ZFSet.omega) :
    IsCountableIn V (slots m (tuples V X m) (tuples V S (tuples V X m))) := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ h.mem_X _ hv
  have hu := tuples_mem _ h.mem_S _ ht
  have hd : Definable2 V (Slot (tuples V X m)) := by unfold Slot; zfdef
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hv hu hd fun _ hi ↦ h.slot_exists hm hi
  have eq : slots m (tuples V X m) (tuples V S (tuples V X m)) = ran g := by
    ext f
    rw [slots, ZFSet.mem_sep, CohenSymmetry.range_iff hgf]
    constructor
    · rintro ⟨hf, i, hi, hs⟩
      exact ⟨_, hi, eq_of_apply_eq ((mem_funsIn ht h.mem_S).mp (apply_mem_codomain hgf hi)).2
        ((mem_funsIn ht h.mem_S).mp hf).2 (fun _ ht ↦ (he _ hi _ ht).trans (hs _ ht).symm)⟩
    rintro ⟨i, hi, rfl⟩
    exact ⟨apply_mem_codomain hgf hi, _, hi, he _ hi⟩
  rw [eq]
  exact isCountableIn_ran hv (countable_index hm) hg hgf

/-- Countability and induction for the chart collection. -/
theorem chart_build (hm : m ∈ ZFSet.omega) :
    Build (slots m (tuples V X m) (tuples V S (tuples V X m)))
      (tuples V S (tuples V X m)) (Bundle (tuples V X m)) (charts V X S m) ∧
      IsCountableIn V (charts V X S m) := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ h.mem_X _ hv
  have hu := tuples_mem _ h.mem_S _ ht
  have hd : Definable2 V (Bundle (tuples V X m)) := by zfdef [def_bundle]
  have hk : slots m (tuples V X m) (tuples V S (tuples V X m)) ∈ V := by
    unfold slots Slot
    exact sep_mem_of_definable (by zfdef) hu
  obtain ⟨A, ha, hb, hc⟩ := build hu hd (bundle_operation h.domain h.mem_S ht) hk ZFSet.sep_subset
  rw [charts_eq ha hb]
  exact ⟨hb, hc (h.slots_count hm)⟩

/-- Countably many charts of each arity. -/
theorem charts_count (hm : m ∈ ZFSet.omega) : IsCountableIn V (charts V X S m) :=
  (h.chart_build hm).2

/-- There is a projection chart for each variable. -/
theorem slot_chart (hm : m ∈ ZFSet.omega) (hi : i ∈ m) :
    ∃ f ∈ charts V X S m, Slot (tuples V X m) i f := by
  obtain ⟨f, hf, he⟩ := h.slot_exists hm hi
  exact ⟨_, (h.chart_build hm).1.closed.1 (ZFSet.mem_sep.mpr ⟨hf, _, hi, he⟩), he⟩

/-- Pointwise finite sets of charts are charts. -/
theorem bundle_chart (hm : m ∈ ZFSet.omega) (he : Small (charts V X S m) E) :
    ∃ f ∈ charts V X S m, Bundle (tuples V X m) E f := by
  have hc := (h.chart_build hm).1.closed
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  obtain ⟨f, hf, hb⟩ := (bundle_operation h.domain h.mem_S ht E
    ⟨he.1, fun _ hz ↦ hc.2.1 (he.2 hz)⟩).exists
  exact ⟨_, hc.2.2 _ he _ hf hb, hb⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
