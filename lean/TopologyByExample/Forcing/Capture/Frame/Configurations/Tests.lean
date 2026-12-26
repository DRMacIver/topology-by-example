/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.ChartValues

/-!
# The σ-algebra of tests on configurations

A set of configurations is a test when its inverse image under each
chart is Borel. The quantification over charts and Borel sets takes
place in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S A C m f : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop}

/-- All tests obtained by requiring a Borel inverse image in every chart. -/
def tests (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S m,
    ∃ D ∈ borel V X m, ∀ t ∈ tuples V X m, t ∈ D ↔ apply f t ∈ A) (powersetIn V S)

/-- The tests form a set in the model. -/
theorem tests_mem (hx : X ∈ V) (hs : S ∈ V) : tests V X S ∈ V := by
  unfold tests
  exact sep_mem_of_definable (by
    zfdef [def_charts hx hs, charts_mem hx hs, def_tuples, tuples_mem, def_borel,
      borel_mem, def_app, app_mem]) (powersetIn_mem hs)

/-- A shorthand for configuration predicates in this σ-algebra. -/
abbrev Check (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop := Capture.Trace.Test S (tests V X S) P

namespace Base

variable (h : Base V X S)
include h

/-- First-order membership in the test family, stated with inverse images. -/
theorem mem_tests : A ∈ tests V X S ↔ A ∈ V ∧ A ⊆ S ∧
    ∀ m ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S m, Test V X m (fun t ↦ apply f t ∈ A) := by
  rw [tests, ZFSet.mem_sep, mem_powersetIn h.mem_S, and_assoc]
  refine and_congr Iff.rfl (and_congr Iff.rfl ⟨fun hr m hm f hf ↦ ?_, fun ht m hm f hf ↦ ?_⟩)
  · obtain ⟨D, hd, he⟩ := hr m hm f hf
    exact (Test.of_borel h.mem_X (trans omega_mem hm) hd).of_iff he
  exact ⟨_, ht m hm f hf, fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩

/-- Configuration tests are internal. -/
theorem test_mem (ha : A ∈ tests V X S) : A ∈ V := (h.mem_tests.mp ha).1

/-- Configuration tests are subsets of the domain. -/
theorem test_sub (ha : A ∈ tests V X S) : A ⊆ S := (h.mem_tests.mp ha).2.1

/-- Restrict a configuration predicate to a chart. -/
theorem read (hp : Check V X S P) (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m) :
    Test V X m (fun t ↦ P (apply f t)) :=
  ((h.mem_tests.mp hp).2.2 _ hm _ hf).of_iff fun _ ht ↦
    ZFSet.mem_sep.trans (and_iff_right (h.value (trans omega_mem hm) hf ht))

/-- Evaluate a configuration test at an expression. -/
theorem read_form (hp : Check V X S P) (hm : m ∈ ZFSet.omega) (e : Form m) :
    Test V X m (fun t ↦ P (CaptureFrame.value e t)) := by
  obtain ⟨f, hf, he⟩ := h.chart hm e
  exact (h.read hp hm hf).of_iff fun _ ht ↦ by rw [he _ ht]

/-- It suffices to check each chart of a definable predicate. -/
theorem check (hd : Definable1 V P) (hp : ∀ m ∈ ZFSet.omega.{u}, ∀ f ∈ charts V X S m,
    Test V X m (fun t ↦ P (apply f t))) : Check V X S P :=
  h.mem_tests.mpr ⟨sep_mem_of_definable hd h.mem_S, ZFSet.sep_subset, fun _ hm _ hf ↦
    (hp _ hm _ hf).of_iff fun _ ht ↦
      (ZFSet.mem_sep.trans (and_iff_right (h.value (trans omega_mem hm) hf ht))).symm⟩

/-- It suffices to check every expression in the variables. -/
theorem check_forms (hd : Definable1 V P) (hp : ∀ m ∈ ZFSet.omega.{u}, ∀ e : Form m,
    Test V X m (fun t ↦ P (CaptureFrame.value e t))) : Check V X S P := by
  refine h.check hd fun m hm f hf ↦ ?_
  obtain ⟨e, he⟩ := h.expression hm hf
  exact (hp m hm e).of_iff fun _ ht ↦ by rw [he _ ht]

/-- The configuration tests form an internal σ-algebra. -/
theorem closed : SigmaClosed V S (tests V X S) := by
  refine ⟨fun _ ha ↦ h.test_sub ha, fun A ha ↦ ?_, fun C hc hs hcc ↦ ?_⟩
  · refine h.mem_tests.mpr ⟨neg_mem _ h.mem_S _ (h.test_mem ha), ZFSet.sep_subset,
      fun m hm f hf ↦ ?_⟩
    have hv := trans (omega_mem (M := V)) hm
    exact (((h.mem_tests.mp ha).2.2 _ hm _ hf).not h.mem_X hv).of_iff fun _ ht ↦
      (mem_neg.trans (and_iff_right (h.value hv hf ht))).symm
  refine h.mem_tests.mpr ⟨sUnion_mem hc, fun _ he ↦ ?_, fun m hm f hf ↦ ?_⟩
  · obtain ⟨A, ha, he⟩ := ZFSet.mem_sUnion.mp he
    exact h.test_sub (hs ha) he
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem h.mem_X h.mem_S _ hv) hf
  have hd : Definable2 V fun A t ↦ apply f t ∈ A := by zfdef [def_app, app_mem]
  exact (Test.ex h.mem_X hv hc hcc hd fun _ ha ↦ (h.mem_tests.mp (hs ha)).2.2 _ hm _ hf).of_iff
    fun _ _ ↦ ZFSet.mem_sUnion.symm

/-- Negation of a test. -/
theorem not (hp : Check V X S P) : Check V X S (fun z ↦ ¬ P z) :=
  Capture.Trace.Test.of_iff (h.closed.compl _ hp) fun _ hz ↦ by
    simp only [ZFSet.mem_sep, hz, true_and]

/-- Conjunction of tests. -/
theorem and (hp : Check V X S P) (hq : Check V X S Q) :
    Check V X S (fun z ↦ P z ∧ Q z) := by
  have h' := h.closed.union (tests_mem h.mem_X h.mem_S) (h.not hp) (h.not hq)
  have hc : Check V X S (fun z ↦ ¬ P z ∨ ¬ Q z) := by
    have e : ZFSet.sep (fun z ↦ ¬ P z ∨ ¬ Q z) S =
        ZFSet.sep (fun z ↦ ¬ P z) S ∪ ZFSet.sep (fun z ↦ ¬ Q z) S := by
      ext z
      rw [ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sep, ZFSet.mem_sep, and_or_left]
    unfold Check Capture.Trace.Test
    rwa [e]
  exact (h.not hc).of_iff fun _ _ ↦ by simp only [not_or, not_not]

end Base

end TopologyByExample.Forcing.CaptureFrame
