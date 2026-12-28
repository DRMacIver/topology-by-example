/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.SampleTests
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Uniform
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform sign tests on an alphabet with a countable cover property

The ordinary alphabet test applies to the indices of positive fibres of
the rational approximation relation. Any passing index gives all the
required signs on a positive set and spends at most half the requested
error. The remaining half pays for replacing the samples by the original
series.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Capture.Trace CaptureFrame CaptureTraces Language Walsh SignSample

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X D : ZFSet.{u}}
  {P : (ZFSet.{u} → Prop) → Prop} {n p : ℕ}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {x : ZFSet.{u} → ZFSet.{u} → Fin n → ℕ}
  {F : ZFSet.{u} → ZFSet.{u} → Fin p → Series ℕ}

private theorem half (r : ℕ) : threshold (r + r + 1) = threshold r / 2 := by
  simp only [threshold, Nat.cast_add, Nat.cast_one]
  field_simp
  ring

/-- A countable family of tests certifying positive intersections for all parameters. -/
theorem positive_arrays (h : Base V X S) (A : Frame V S X (tests V X S))
    (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
    (hp : Capture.Trace.Positive S (tests V X S) P D)
    (hc : CountableCover S (tests V X S) D P)
    (hr : Binary S (tests V X S) R) (hu : Readings (language A) x F)
    (r : ℕ) (b : Fin n → Bool) :
    ∃ E : ZFSet.{u} → Exam ℕ, (language A).Scalar (fun t _ ↦ E t) ∧
      ∀ t ∈ S, (∀ s k, P (avoid (R t) (x t) (F t) s k)) →
      (∀ z ∈ D, R t z → Function.Injective (x t z)) →
      ∀ (d : ℕ) (C : ℝ), (∀ z ∈ D, R t z → ∀ j, Weight (F t z j) d C) →
      ∀ y, MeetsExam (E t) y → P (Pass (R t) (x t) b (F t) (threshold r) y) := by
  let := numerical A hs
  obtain ⟨e, he, ha⟩ := SignSample.listing A n p
  have hx : (language A).Labels fun _ ↦ positions ∘ e :=
    (ha.pull Simple.id.fst).positions Simple.id.snd.fn
  have hf : (language A).Fields fun _ ↦ fields ∘ e :=
    (ha.pull Simple.id.fst).fields Simple.id.snd.fn
  have ht := hu.cell_test hr ha (Scalar.half_threshold r)
  have hv := prior_test (m := language A) hp ht
  obtain ⟨E, hE, hh⟩ := ordinary_arrays h A hs hcc hv hx hf (r + r + 1) b
  refine ⟨E, hE, fun t h₀ h₁ hi d C hw y hy ↦ ?_⟩
  have hfibre := screen hp hc he (threshold_pos r)
    (ht.app (.const h₀) (.var 0) (.var 1))
    (fun s k ↦ (hu.avoid_test hr s k).app (.const h₀) (.var 0)) hw h₁
  have hb {l} := regular (l := l) (e := e) (ε := threshold r) hp fun z hz hr ↦
    ⟨hi z hz hr, hw z hz hr⟩
  obtain ⟨l, -, hl⟩ := hh t h₀ hfibre (fun _ hl ↦ (hb hl).1) d C
    (fun _ hl ↦ (hb hl).2) y hy
  rw [half] at hl
  exact lift_pass hp hw hl

end TopologyByExample.Forcing.CaptureSmall
