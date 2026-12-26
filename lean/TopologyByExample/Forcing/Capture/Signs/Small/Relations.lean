/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointTables

/-!
# Comparison tables for the natural alphabet

The tables of an ultrafilter on the model naturals are obtained by
specializing comparison of germs to its filter of letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B U E P f g : ZFSet.{u}}

/-- The arrays of variables on the natural alphabet. -/
def arrays (S B : ZFSet.{u}) := arraysOn S B ZFSet.omega

theorem mem_arrays : f ∈ arrays S B ↔ Array S B f :=
  ZFSet.mem_sep.trans ⟨fun ⟨hf, hi⟩ ↦ ⟨hf, hi⟩, fun h ↦ ⟨h.mem, h.func⟩⟩

theorem arrays_mem (hs : Stored V S B) : arrays S B ∈ V :=
  arraysOn_mem hs omega_mem

/-- Germ comparison is a measurable test. -/
theorem equal_test (h : Algebra S B) (hu : CaptureGuides.Ultra V U)
    (hm : Measurable S B U) (hf : Array S B f) (hg : Array S B g) :
    Binary S B (Equal U f g) :=
  (naturalFilter hu).equal h hm (mem_arrays.mpr hf) (mem_arrays.mpr hg)

/-- Testing a proposed constant is measurable. -/
theorem principal_test (h : Algebra S B) (hu : CaptureGuides.Ultra V U)
    (hm : Measurable S B U) (hf : Array S B f) : Binary S B (Principal U f) :=
  (naturalFilter hu).principal h hm (mem_arrays.mpr hf)

/-- The comparison tables for a countable alphabet. -/
abbrev Tables (V : Set ZFSet.{u}) (S B U E P : ZFSet.{u}) :=
  TablesOn V S B ZFSet.omega U E P

/-- A measurable ultrafilter gives comparison tables. -/
theorem tables (hs : Stored V S B) (a : Algebra S B)
    (hu : U ∈ V) (hu' : CaptureGuides.Ultra V U) (hm : Measurable S B U) :
    ∃ E P, Tables V S B U E P :=
  (naturalFilter hu').tables hs a omega_mem hu hm

/-- Equality and principal tests from a model ultrafilter obey the class laws. -/
theorem Tables.classes (h : Tables V S B U E P) (hs : Stored V S B)
    (hu : CaptureGuides.Ultra V U) : Classes V S B (arrays S B) E P :=
  TablesOn.classes h (naturalFilter hu) hs omega_mem

end TopologyByExample.Forcing.CaptureSmall.Germ
