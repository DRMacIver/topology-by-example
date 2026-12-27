/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Tests
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Variables
public import TopologyByExample.Forcing.Capture.Frame.Traces.Sections

/-!
# Countable witnesses with a new last vertex

Restrict a test along a chart to the tuples whose last entry differs
from every preceding one. The section property now gives witnesses in
a countable set of constants, with no diagonal alternative. There are
only countably many charts to treat.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S A n f t u D E : ZFSet.{u}}

/-- Freshness of the last entry of a tuple. -/
def Fresh (n t : ZFSet.{u}) : Prop := ∀ i ∈ n, apply t n ≠ apply t i

/-- The freshness condition is first-order. -/
theorem def_fresh : Definable2 V Fresh := by
  unfold Fresh
  zfdef [def_app, app_mem]

/-- First-order formation of the successor index. -/
theorem def_more : Definable2 V fun m n ↦ m = more n := by
  unfold more
  zfdef

/-- The successor belongs to the model. -/
theorem more_mem : ∀ n ∈ V, more n ∈ V := fun _ hn ↦ insert_mem hn hn

/-- A supply of fresh witnesses in a chart for `A`. -/
def Witnesses (V : Set ZFSet.{u}) [TransitiveModel V] (X A n f D : ZFSet.{u}) : Prop :=
  ∀ t ∈ tuples V X (more n), Fresh n t → apply f t ∈ A →
    ∃ u ∈ tuples V X (more n), Same n t u ∧ apply u n ∈ D ∧ Fresh n u ∧ apply f u ∈ A

/-- A larger set of constants still supplies witnesses. -/
theorem Witnesses.mono (h : Witnesses V X A n f D) (hs : D ⊆ E) :
    Witnesses V X A n f E := by
  intro t ht hf ha
  obtain ⟨u, hu, he, hd, h⟩ := h _ ht hf ha
  exact ⟨_, hu, he, hs hd, h⟩

/-- The witness property is first-order. -/
theorem def_witnesses (hx : X ∈ V) (ha : A ∈ V) :
    Definable3 V (Witnesses V X A) := by
  unfold Witnesses
  zfdef [def_more, more_mem, def_fresh, def_same, def_tuples, tuples_mem, def_app, app_mem]

namespace Base

variable (h : Base V X S)
include h

/-- Freshness is Borel. -/
theorem fresh_test (hn : n ∈ ZFSet.omega) : Test V X (more n) (Fresh n) := by
  have hv := trans (omega_mem (M := V)) hn
  have hw := insert_mem hv hv
  have hm := ZFSet.omega_succ hn
  have hd : Definable2 V fun i t ↦ apply t n ≠ apply t i := by zfdef [def_app, app_mem]
  refine Test.all h.mem_X hw hv (countable_index hn) hd fun i hi ↦ ?_
  obtain ⟨v, he⟩ := Variable.projection h.mem_X hm ⟨n, ZFSet.mem_insert _ _⟩
  obtain ⟨w, he'⟩ := Variable.projection h.mem_X hm ⟨i, old_index n hi⟩
  exact ((v.eq w h.mem_X h.reals hw).not h.mem_X hw).of_iff fun _ ht ↦ by
    rw [he _ ht, he' _ ht]; rfl

/-- Find countably many fresh witnesses for one chart. -/
theorem witnesses (hsec : Sections V X) (ha : A ∈ tests V X S) (hn : n ∈ ZFSet.omega)
    (hf : f ∈ charts V X S (more n)) :
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ Witnesses V X A n f D := by
  have hv := trans (omega_mem (M := V)) hn
  have hp := (h.mem_tests.mp ha).2.2 _ (ZFSet.omega_succ hn) _ hf
  have ht := (h.fresh_test hn).and hp h.mem_X (insert_mem hv hv)
  obtain ⟨D, hd, hs, hc, hh⟩ := hsec _ hn _ ht
  refine ⟨_, hd, hs, hc, fun t ht h₁ h₂ ↦ ?_⟩
  obtain ⟨u, hu, he, he'⟩ := hh _ (ZFSet.mem_sep.mpr ⟨ht, h₁, h₂⟩)
  obtain ⟨hu, h₃, h₄⟩ := ZFSet.mem_sep.mp hu
  refine ⟨_, hu, he, he'.resolve_right ?_, h₃, h₄⟩
  rintro ⟨i, hi, h⟩
  exact h₃ _ hi (h.trans (he _ hi))

/-- A common collection of fresh witnesses for all charts of all arities. -/
theorem all_witnesses (hsec : Sections V X) (ha : A ∈ tests V X S) :
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S (more n), Witnesses V X A n f D := by
  have hx := h.mem_X
  have hs := h.mem_S
  have hw := def_witnesses hx (h.test_mem ha)
  let R n D := ∀ f ∈ charts V X S (more n), Witnesses V X A n f D
  have hr : Definable2 V R := by
    unfold R
    zfdef [hw, def_more, more_mem, def_charts hx hs, charts_mem hx hs]
  obtain ⟨D, hd, hs', hc, hh⟩ := witness_union omega_mem isCountableIn_omega hx hr fun n hn ↦ by
    have hv := trans (omega_mem (M := V)) hn
    have hm := ZFSet.omega_succ hn
    have hw' : Definable2 V (Witnesses V X A n) := by zfdef [hw]
    obtain ⟨E, he, hs', hc, hE⟩ := witness_union (charts_mem hx hs _ (insert_mem hv hv))
      (h.charts_count hm) hx hw' fun _ hf ↦ h.witnesses hsec ha hn hf
    refine ⟨_, he, hs', hc, fun _ hf ↦ ?_⟩
    obtain ⟨_, -, hs, h⟩ := hE _ hf
    exact h.mono hs
  refine ⟨_, hd, hs', hc, fun _ hn _ hf ↦ ?_⟩
  obtain ⟨_, -, hs, h⟩ := hh _ hn
  exact (h _ hf).mono hs

end Base

end TopologyByExample.Forcing.CaptureFrame
