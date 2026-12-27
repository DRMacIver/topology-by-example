/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Order

/-!
# Measurable comparison of vertices

Testing a relation between two coordinates requires only a countable
disjunction over their possible values. Lexicographic comparison is
therefore Borel along Borel variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m j : ZFSet.{u}}

/-- Comparison with a fixed relation at one coordinate. -/
theorem relation_test (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ V)
    (v w : Variable V X m) (hj : j ∈ ZFSet.omega)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R) :
    Test V X m fun t ↦ R (apply (v.get t) j) (apply (w.get t) j) := by
  have hv := v.mem
  have hw := w.mem
  have hjv := trans (omega_mem (M := V)) hj
  let U x y t := R x y ∧ apply (v.get t) j = x ∧ apply (w.get t) j = y
  have hu : Definable2 V fun x t ↦ ∃ y ∈ ZFSet.omega.{u}, U x y t := by
    unfold U Variable.get
    zfdef [hd, def_app, app_mem]
  refine (Test.ex hx hm omega_mem isCountableIn_omega hu fun x hx' ↦ ?_).of_iff fun t ht ↦ ?_
  · have hv := trans (omega_mem (M := V)) hx'
    have hu' : Definable2 V (U x) := by
      unfold U Variable.get
      zfdef [hd, def_app, app_mem]
    exact Test.ex hx hm omega_mem isCountableIn_omega hu' fun _ hy ↦
      (Test.const hx hm (R _ _)).and ((v.coord _ hj _ hx').and (w.coord _ hj _ hy) hx hm) hx hm
  constructor
  · rintro ⟨x, -, y, -, he, rfl, rfl⟩
    exact he
  intro he
  exact ⟨_, apply_mem_codomain (mem_omegaFunsIn.mp (hr (v.vertex ht))).2 hj, _,
    apply_mem_codomain (mem_omegaFunsIn.mp (hr (w.vertex ht))).2 hj, he, rfl, rfl⟩

/-- Borel variables admit a Borel lexicographic comparison. -/
theorem before_test (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V) (hm : m ∈ V)
    (v w : Variable V X m) : Test V X m fun t ↦ Before (v.get t) (w.get t) := by
  have hv := v.mem
  have hw := w.mem
  have hd : Definable2 V fun j t ↦ Same j (v.get t) (w.get t) ∧
      apply (v.get t) j ∈ apply (w.get t) j := by
    unfold Variable.get
    zfdef [def_same, def_app, app_mem]
  have hd' : Definable2 V fun i t ↦ apply (v.get t) i = apply (w.get t) i := by
    unfold Variable.get
    zfdef [def_app, app_mem]
  unfold Before
  refine (v.eq w hx hr hm).or (Test.ex hx hm omega_mem isCountableIn_omega hd
    fun j hj ↦ ?_) hx hm
  have h₁ : Test V X m fun t ↦ Same j (v.get t) (w.get t) :=
    Test.all hx hm (trans omega_mem hj) (countable_index hj) hd' fun _ hi ↦
      relation_test hx hr hm v w (isOrdinal_omega.isTransitive.mem_trans hi hj)
        (R := Eq) (by zfdef)
  exact h₁.and (relation_test hx hr hm v w hj (R := fun x y ↦ x ∈ y) (by zfdef)) hx hm

/-- Testing comparison on two families. -/
theorem Base.le_test (h : Base V X S) (hm : m ∈ V) (a b : Family V X m) :
    Test V X m fun t ↦ Le X (run a t) (run b t) := by
  cases a with
  | node _ g =>
    exact (Test.const h.mem_X hm False).of_iff fun _ ht ↦
      (iff_false_intro fun he ↦ h.infinite he.1 (h.run_small g ht).1).symm
  | label v =>
    cases b with
    | node _ g =>
      exact (Test.const h.mem_X hm False).of_iff fun _ ht ↦
        (iff_false_intro fun he ↦ h.infinite he.2.1 (h.run_small g ht).1).symm
    | label w =>
      exact (before_test h.mem_X h.reals hm v w).of_iff fun _ ht ↦
        ⟨fun he ↦ ⟨v.vertex ht, w.vertex ht, he⟩, fun he ↦ he.2.2⟩

/-- Comparison is a binary test on configurations. -/
theorem Base.comp (h : Base V X S) : Capture.Trace.Binary S (tests V X S) (Le X) := by
  have hx := h.mem_X
  exact h.binary (by unfold Le Before; zfdef [def_same, def_app, app_mem])
    fun _ hm ↦ h.le_test (trans omega_mem hm)

end TopologyByExample.Forcing.CaptureFrame
