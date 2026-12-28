/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.SampleArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Certificates.SampleCover
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Material

/-!
# Measurability of the sign samples

Use the pair of a parameter and a letter as the input to the numerical
language. Evaluating the arithmetic comparisons yields trace tests.
The uniform test for positivity then determines which samples to keep.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.SignSample

open Capture.Trace Language Walsh

/-- Numerical readings on pairs of parameters and letters. -/
structure Readings (m : Language.{u}) {n p : ℕ}
    (x : ZFSet.{u} → ZFSet.{u} → Fin n → ℕ)
    (F : ZFSet.{u} → ZFSet.{u} → Fin p → Series ℕ) : Prop where
  /-- The positions in the common basis are measurable. -/
  positions : m.Fn fun t _ ↦ x (unpack t).1 (unpack t).2
  /-- All coefficient cuts are measurable. -/
  fields : m.Expansion fun t _ ↦ F (unpack t).1 (unpack t).2

variable {m : Language.{u}} [Numerical m] {n p : ℕ} {ε : ℝ}
  {e : ZFSet.{u} → SignSample n p}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {x : ZFSet.{u} → ZFSet.{u} → Fin n → ℕ}
  {F : ZFSet.{u} → ZFSet.{u} → Fin p → Series ℕ}

theorem Readings.avoid_test (h : Readings m x F) (hr : Binary m.space m.tests R)
    (s : Finset ℕ) (k : ℕ) :
    Binary m.space m.tests fun t ↦ avoid (R t) (x t) (F t) s k := by
  have ha : m.Arith fun t _ (_ : ℕ) ↦ ∀ i, x (unpack t).1 (unpack t).2 i ∉ s :=
    Arith.all (Arith.mem (h.positions.pull Simple.id.snd) (Fn.const s)).not
  have hf : m.Arith fun t _ (_ : ℕ) ↦
      ∀ j a, |F (unpack t).1 (unpack t).2 j a| ≤ threshold k := by
    apply Arith.all
    apply Arith.all
    apply Scalar.le (Scalar.abs (Scalar.comp₂ h.fields Simple.id.fst.snd.fn Simple.id.snd.fn))
    exact (Scalar.of_fraction (Fn.const (1, 0, k))).of_eq fun _ _ _ ↦ by
      simp [threshold, fraction]
  obtain ⟨K, hK, hk⟩ := (ha.and hf).eval m.visible_zero
  refine Read.of_iff m.alg.toDomain (Read.and m.alg hr
    (hK.app (.pair (.var 0) (.var 1)) (.const (m.arg 0)))) fun ρ hρ ↦ ?_
  refine and_congr Iff.rfl ?_
  simpa only [unpack_pair] using hk _ (m.alg.pair (hρ 0) (hρ 1)) 0

theorem Readings.cell_test (h : Readings m x F) (hr : Binary m.space m.tests R)
    (he : m.Fn fun _ _ i ↦ e (zfNat i))
    (hε : m.Scalar fun _ _ (_ : ℕ) ↦ ε / 2) :
    Ternary m.space m.tests fun t ↦ cell e ε (R t) (x t) (F t) := by
  obtain ⟨K, hK, hk⟩ := (he.fits h.positions h.fields hε).eval m.visible_zero
  have ht : Ternary m.space m.tests fun t i z ↦ i ∈ ZFSet.omega ∧ R t z ∧
      K (ZFSet.pair t z) i := by
    have hω := m.naturals
    trace_def m.alg [hr, hK]
  refine Read.of_iff m.alg.toDomain ht fun ρ hρ ↦ and_congr_right fun hi ↦ ?_
  obtain ⟨i, he'⟩ := mem_omega_iff.mp hi
  refine and_congr Iff.rfl ?_
  rw [he']
  simpa only [unpack_pair] using! hk _ (m.alg.pair (hρ 0) (hρ 2)) i

omit [Numerical m] in
/-- Positive fibres of a listed family of tests are a test in the remaining variables. -/
theorem prior_test {D : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
    (h : Positive m.space m.tests P D)
    (ht : Ternary m.space m.tests fun t ↦ cell e ε (R t) (x t) (F t)) :
    Binary m.space m.tests fun t ↦ prior P e ε (R t) (x t) (F t) := by
  let G u := cell e ε (R (unpack u).1) (x (unpack u).1) (F (unpack u).1) (unpack u).2
  have hg : Binary m.space m.tests G := ht.app (.left (.var 0)) (.right (.var 0)) (.var 1)
  refine Read.of_iff m.alg.toDomain ((h.test hg).app (.pair (.var 0) (.var 1))) fun _ _ ↦ ?_
  simp only [G, prior, unpack_pair]

end TopologyByExample.Forcing.CaptureSmall.SignSample
