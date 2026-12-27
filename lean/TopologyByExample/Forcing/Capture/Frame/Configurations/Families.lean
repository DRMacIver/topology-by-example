/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Tests
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Variables

/-!
# Families of configurations

A finite expression in Borel variables factors through an ordinary chart
by listing the variables actually used. This gives a convenient calculus
for working with constants as well as projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

universe v

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S m t a A : ZFSet.{u}}

/-- A finite expression in Borel vertex-valued variables. -/
abbrev Family (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) :=
  Form (Variable V X m)

/-- Evaluate a family at a tuple. -/
def run (e : Family V X m) (t : ZFSet.{u}) : ZFSet.{u} :=
  e.eval (fun v ↦ v.get t)

/-- Turn a form with prescribed variables into a family. -/
theorem realize {α : Type v} (e : Form α) {g : ZFSet.{u} → α → ZFSet.{u}}
    (h : ∀ i, ∃ v : Variable V X m, ∀ t ∈ tuples V X m, v.get t = g t i) :
    ∃ d : Family V X m, ∀ t ∈ tuples V X m, run d t = e.eval (g t) := by
  choose k hk using h
  exact ⟨e.assign fun i _ ↦ k i, fun _ ht ↦ e.eval_assign _ (fun i _ ↦ hk i _ ht)⟩

namespace Base

variable (h : Base V X S)
include h

/-- Every family takes values in the domain. -/
theorem run_mem (e : Family V X m) (ht : t ∈ tuples V X m) : run e t ∈ S :=
  e.mem h.domain fun v _ ↦ h.vertex (v.vertex ht)

/-- The value of a node is finite. -/
theorem run_small {n : ℕ} (g : Fin n → Family V X m) (ht : t ∈ tuples V X m) :
    Small S (run (.node n g) t) :=
  Form.small_eval fun i ↦ h.run_mem (g i) ht

/-- Each chart has the same values as a family. -/
theorem family (hm : m ∈ ZFSet.omega) (e : Form m) :
    ∃ d : Family V X m, ∀ t ∈ tuples V X m, run d t = CaptureFrame.value e t :=
  realize e (g := entry m) (Variable.projection h.mem_X hm)

/-- Every fixed configuration can serve as a constant family. -/
theorem constant (hm : m ∈ V) (ha : a ∈ S) :
    ∃ d : Family V X m, ∀ t ∈ tuples V X m, run d t = a := by
  obtain ⟨e, rfl⟩ := h.present ha
  exact realize e (g := fun _ ↦ Subtype.val) (fun i ↦ Variable.const h.mem_X hm i.property)

/-- A family factors through a single chart. -/
theorem factor (hm : m ∈ V) (e : Family V X m) :
    ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ charts V X S n, ∃ f ∈ V,
      ZFSet.IsFunc (tuples V X m) (tuples V X n) f ∧ Readable V X n m f ∧
      ∀ t ∈ tuples V X m, apply p (apply f t) = run e t := by
  obtain ⟨n, g, -, he⟩ := enumerate e.finite
  have he' (v) (hv : v ∈ e.labels) : ∃ i, g i = v := by rwa [← he] at hv
  choose idx hidx using he'
  let k : ∀ v ∈ e.labels, zfNat.{u} n := fun v hv ↦ ⟨_, index_mem (idx v hv)⟩
  have hn := zfNat_mem_omega.{u} n
  obtain ⟨p, hp, hh⟩ := h.chart hn (e.assign k)
  obtain ⟨f, hf, hff, hr, h'⟩ := Variable.tuple h.mem_X hm g
  refine ⟨_, hn, _, hp, _, hf, hff, hr, fun t ht ↦ ?_⟩
  rw [hh _ (apply_mem_codomain hff ht)]
  refine e.eval_assign k (g := fun v ↦ v.get t) (h := entry _ (apply f t)) fun v hv ↦ ?_
  exact (h' _ ht (idx v hv)).trans (congrArg (fun v ↦ Variable.get v t) (hidx v hv))

/-- The graph of the evaluated family on its domain is internal. -/
theorem run_code (hm : m ∈ V) (e : Family V X m) :
    ∃ f ∈ V, ZFSet.IsFunc (tuples V X m) S f ∧ ∀ t ∈ tuples V X m, apply f t = run e t := by
  obtain ⟨n, hn, p, hp, f, hf, -, -, he⟩ := h.factor hm e
  have hpv := trans (charts_mem h.mem_X h.mem_S _ (trans omega_mem hn)) hp
  have hd : Definable2 V fun t y ↦ y = apply p (apply f t) := by zfdef [def_app, app_mem]
  obtain ⟨q, hq, hqf, hh⟩ := exists_selector_of_definable (tuples_mem _ h.mem_X _ hm) h.mem_S hd
    fun _ ht ↦ ⟨_, h.run_mem e ht, (he _ ht).symm⟩
  exact ⟨_, hq, hqf, fun _ ht ↦ (hh _ ht).trans (he _ ht)⟩

/-- Evaluate an arbitrary configuration test on a family. -/
theorem read_family {P : ZFSet.{u} → Prop} (hp : Check V X S P)
    (hm : m ∈ V) (e : Family V X m) : Test V X m fun t ↦ P (run e t) := by
  obtain ⟨n, hn, p, hh, f, hf, hff, hr, he⟩ := h.factor hm e
  exact ((h.read hp hn hh).pull h.mem_X (trans omega_mem hn) hm hf hff hr).of_iff
    fun _ ht ↦ by rw [he _ ht]

end Base

end TopologyByExample.Forcing.CaptureFrame
