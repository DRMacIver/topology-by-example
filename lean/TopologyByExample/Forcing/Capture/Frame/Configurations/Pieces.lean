/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Comparison
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Occurs
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Sorted

/-!
# Injective restrictions of charts

Restrict a chart to the tuples which enumerate the support of their
image in increasing order. These Borel restrictions are injective and
their images still cover the configuration domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m f t u a : ZFSet.{u}}

/-- Distinctness of the entries is a Borel predicate. -/
theorem distinct_test (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ ZFSet.omega) :
    Test V X m (Distinct m) := by
  have hv := trans (omega_mem (M := V)) hm
  have hd : Definable2 V fun i t ↦
      ∀ j ∈ m, apply t i = apply t j → i = j := by zfdef [def_app, app_mem]
  refine Test.all hx hv hv (countable_index hm) hd fun i hi ↦ ?_
  have hi' := trans hv hi
  have hd' : Definable2 V fun j t ↦ apply t i = apply t j → i = j := by
    zfdef [def_app, app_mem]
  refine Test.all hx hv hv (countable_index hm) hd' fun j hj ↦ ?_
  obtain ⟨v, he⟩ := Variable.projection hx hm ⟨_, hi⟩
  obtain ⟨w, he'⟩ := Variable.projection hx hm ⟨_, hj⟩
  exact ((v.eq w hx hr hv).imp (Test.const hx hv (i = j)) hx hv).of_iff
    fun _ ht ↦ by rw [he _ ht, he' _ ht]; rfl

/-- Increasing enumeration is Borel. -/
theorem sorted_test (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ ZFSet.omega) :
    Test V X m (Sorted m) := by
  have hv := trans (omega_mem (M := V)) hm
  have hd : Definable2 V fun j t ↦
      ∀ i ∈ j, Before (apply t i) (apply t j) := by
    unfold Before
    zfdef [def_same, def_app, app_mem]
  refine (distinct_test hx hr hm).and (Test.all hx hv hv (countable_index hm) hd
    fun j hj ↦ ?_) hx hv
  have hj' := trans hv hj
  have hd' : Definable2 V fun i t ↦ Before (apply t i) (apply t j) := by
    unfold Before
    zfdef [def_same, def_app, app_mem]
  have hw := isOrdinal_omega.isTransitive.mem_trans hj hm
  refine Test.all hx hv hj' (countable_index hw) hd' fun i hi ↦ ?_
  have hi' := (isOrdinal_omega.mem hm).isTransitive.mem_trans hi hj
  obtain ⟨v, he⟩ := Variable.projection hx hm ⟨_, hi'⟩
  obtain ⟨w, he'⟩ := Variable.projection hx hm ⟨_, hj⟩
  exact (before_test hx hr hv v w).of_iff fun _ ht ↦ by rw [he _ ht, he' _ ht]; rfl

/-- Restrict to inputs listing the support of the output in increasing order. -/
def Ready (X S m f t : ZFSet.{u}) : Prop :=
  Sorted m t ∧ ∀ i ∈ m, apply f t ∈ S ∧ apply t i ∈ supp X (apply f t)

namespace Base

variable (h : Base V X S)
include h

/-- The restriction predicate is first-order. -/
theorem def_ready : Definable3 V (Ready X S) := by
  unfold Ready
  zfdef [def_sorted, h.def_occurs, def_app, app_mem]

/-- Each restriction has Borel domain. -/
theorem ready_test (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    Test V X m (Ready X S m f) := by
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem h.mem_X h.mem_S _ hv) hf
  have hd : Definable2 V fun i t ↦ apply f t ∈ S ∧ apply t i ∈ supp X (apply f t) := by
    zfdef [h.def_occurs, def_app, app_mem]
  refine (sorted_test h.mem_X h.reals hm).and (Test.all h.mem_X hv hv (countable_index hm)
    hd fun i hi ↦ ?_) h.mem_X hv
  obtain ⟨v, he⟩ := Variable.projection h.mem_X hm ⟨_, hi⟩
  obtain ⟨e, he'⟩ := h.expression hm hf
  obtain ⟨d, hd'⟩ := h.family hm e
  refine (h.family_occurs hv (.label v) d).of_iff fun t ht ↦ ?_
  change v.get t ∈ supp X (run d t) ↔ _
  rw [and_iff_right (h.value hv hf ht), he' _ ht, hd' _ ht, he _ ht]
  rfl

/-- The variables of a permitted tuple list the entire support. -/
theorem ready_lists (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (ht : t ∈ tuples V X m) (hr : Ready X S m f t) : Lists V X m t (supp X (apply f t)) := by
  refine ⟨ht, hr.1, fun _ ↦ ⟨h.chart_support hm hf ht, ?_⟩⟩
  rintro ⟨i, hi, rfl⟩
  exact (hr.2 _ hi).2

/-- Injectivity of the restricted chart. -/
theorem ready_inj (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (ht : t ∈ tuples V X m) (hu : u ∈ tuples V X m)
    (hr : Ready X S m f t) (hr' : Ready X S m f u) (he : apply f t = apply f u) :
    t = u :=
  Lists.unique h.mem_X hm (h.ready_lists hm hf ht hr) (he.symm ▸ h.ready_lists hm hf hu hr')

/-- The values of the restricted charts still exhaust the domain. -/
theorem ready_cover (ha : a ∈ S) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S m, ∃ t ∈ tuples V X m,
      Ready X S m f t ∧ apply f t = a := by
  obtain ⟨m, hm, t, ht⟩ := lists_exists h.mem_X h.reals (h.finite ha) (fun _ he ↦ h.atom ha he)
  obtain ⟨f, hf, he⟩ := h.chart_at hm ht.1 ha fun _ hh ↦ (ht.2.2 _).mp hh
  refine ⟨_, hm, _, hf, _, ht.1, ⟨ht.2.1, fun i hi ↦ ?_⟩, he⟩
  rw [he]
  exact ⟨ha, (ht.2.2 _).mpr ⟨_, hi, rfl⟩⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
