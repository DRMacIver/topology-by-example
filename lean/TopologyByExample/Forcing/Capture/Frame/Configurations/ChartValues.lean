/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.ChartClosure

/-!
# Values and absoluteness of charts

Every expression with variables in a finite ordinal is represented by
a chart, and each chart has such an expression. In particular the chart
collections are absolute and their values exhaust the configuration domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X S m f t a : ZFSet.{u}}

/-- Read a variable from an input tuple. -/
def entry (m t : ZFSet.{u}) (i : m) : ZFSet.{u} := apply t i.val

/-- A form having only variables as labels. -/
def value (e : Form m) (t : ZFSet.{u}) : ZFSet.{u} := e.eval (entry m t)

namespace Base

variable (h : Base V X S)
include h

/-- Each expression in the variables gives a chart. -/
theorem chart (hm : m ∈ ZFSet.omega) (e : Form m) :
    ∃ f ∈ charts V X S m, ∀ t ∈ tuples V X m, apply f t = CaptureFrame.value e t := by
  induction e with
  | label i => exact h.slot_chart hm i.property
  | node n g ih =>
    choose F hF hE using ih
    have he : Small (charts V X S m) (ZFSet.range F) :=
      ⟨(Set.finite_range F).subset fun _ h ↦ ZFSet.mem_range.mp h, fun x hx ↦ by
        obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
        exact hF i⟩
    obtain ⟨f, hf, hb⟩ := h.bundle_chart hm he
    refine ⟨_, hf, fun t ht ↦ ?_⟩
    ext x
    rw [hb.mem ht, CaptureFrame.value, Form.mem_eval]
    constructor
    · rintro ⟨G, hg, rfl⟩
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hg
      exact ⟨i, (hE i _ ht).symm⟩
    rintro ⟨i, rfl⟩
    exact ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩, hE i _ ht⟩

/-- Each chart is given by a single expression. -/
theorem expression (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    ∃ e : Form m, ∀ t ∈ tuples V X m, apply f t = CaptureFrame.value e t := by
  refine (h.chart_build hm).1.ind
    (fun f ↦ ∃ e : Form m, ∀ t ∈ tuples V X m, apply f t = CaptureFrame.value e t) ?_ ?_ f hf
  · intro f hf
    obtain ⟨-, i, hi, he⟩ := ZFSet.mem_sep.mp hf
    exact ⟨.label ⟨i, hi⟩, he⟩
  intro E he ih f _ hb
  obtain ⟨n, F, -, hF, heq⟩ := enumerate_set he.1
  choose g hg using fun i ↦ ih _ (hF i)
  refine ⟨.node n g, fun t ht ↦ ?_⟩
  ext x
  rw [hb.mem ht, CaptureFrame.value, Form.mem_eval]
  constructor
  · rintro ⟨G, hG, rfl⟩
    rw [← heq] at hG
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hG
    exact ⟨i, (hg i _ ht).symm⟩
  rintro ⟨i, rfl⟩
  exact ⟨_, hF i, hg i _ ht⟩

/-- An absolute characterization of a chart. -/
theorem chart_iff (hm : m ∈ ZFSet.omega) : f ∈ charts V X S m ↔
    ZFSet.IsFunc (ZFSet.funs m X) S f ∧
      ∃ e : Form m, ∀ t ∈ ZFSet.funs m X, apply f t = CaptureFrame.value e t := by
  rw [← tuples_eq h.mem_X hm]
  refine ⟨fun hf ↦ ⟨h.chart_func (trans omega_mem hm) hf, h.expression hm hf⟩, ?_⟩
  rintro ⟨hf, e, he⟩
  obtain ⟨g, hg, he'⟩ := h.chart hm e
  exact eq_of_apply_eq (h.chart_func (trans omega_mem hm) hg) hf
    (fun _ ht ↦ (he' _ ht).trans (he _ ht).symm) ▸ hg

/-- Changing models does not change the chart collection. -/
theorem absolute (h' : Base W X S) (hm : m ∈ ZFSet.omega) :
    charts V X S m = charts W X S m :=
  ZFSet.ext fun _ ↦ (h.chart_iff hm).trans (h'.chart_iff hm).symm

/-- The variables of an input tuple evaluate to vertices. -/
theorem entry_mem (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V X m) (i : m) :
    entry m t i ∈ X :=
  apply_mem_codomain ((mem_tuples h.mem_X hm).mp ht) i.property

/-- Any tuple listing all vertices in the support of a configuration
admits a chart with that value at the tuple. -/
theorem chart_at (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V X m)
    (ha : a ∈ S) (he : ∀ x ∈ supp X a, ∃ i ∈ m, apply t i = x) :
    ∃ f ∈ charts V X S m, apply f t = a := by
  obtain ⟨e, rfl⟩ := h.present ha
  rw [h.supp_eval e (fun i ↦ i.property)] at he
  choose k hk h' using fun i hi ↦ he _ ⟨i, hi, rfl⟩
  let l : ∀ i ∈ e.labels, m := fun i hi ↦ ⟨k i hi, hk i hi⟩
  obtain ⟨f, hf, h⟩ := h.chart hm (e.assign l)
  exact ⟨_, hf, (h _ ht).trans (e.eval_assign l (h := entry m t) h')⟩

/-- The charts exhaust the domain. -/
theorem cover (ha : a ∈ S) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S m, ∃ t ∈ tuples V X m, apply f t = a := by
  obtain ⟨n, g, -, he⟩ := enumerate (h.finite ha)
  have hm := zfNat_mem_omega.{u} n
  have ht : zfFinSeq n g ∈ tuples V X (zfNat n) := (mem_tuples h.mem_X hm).mpr
    (tuple_func fun i ↦ h.atom ha (he ▸ Set.mem_range_self i))
  obtain ⟨f, hf, hh⟩ := h.chart_at hm ht ha fun x hx ↦ by
    rw [← he] at hx
    obtain ⟨i, rfl⟩ := hx
    exact ⟨_, index_mem i, tuple_apply _ _⟩
  exact ⟨_, hm, _, hf, _, ht, hh⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
