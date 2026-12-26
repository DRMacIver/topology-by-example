/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointMotive
public import TopologyByExample.Forcing.Capture.Signs.Small.NumericalTests

/-!
# Numerical requests on a configuration alphabet

Read the field on the pair of parameter and letter. The test for a
given threshold then has that threshold packed into its parameter,
so its filter limit is a test on the same parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language

variable {m : Language.{u}} {D : Device.{u}} {k e v Z : ZFSet.{u}}

/-- A joint arithmetic predicate with a natural threshold gives one binary test. -/
theorem joint_indexed {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : m.Arith fun w _ (n : ℕ) ↦ Q (unpack w).1 (unpack w).2 (zfNat n)) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ Q t z n := by
  obtain ⟨R, hr, he⟩ := Arith.bundle_pair (P := fun t z n ↦ Q t z (zfNat n)) h
  refine ⟨_, hr.test, fun t ht z hz n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact (row_code (Γ := R) m.alg.toDomain (m.alg.pair ht (m.alg.nat hn)) hz).trans (he _ ht n _ hz)

namespace Device

variable [Numerical m] (hd : D.Correct k)
include hd

theorem joint_sizes (he : e ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ D.bounded k e t z n := by
  apply joint_indexed (m := m)
  simp_rw [hd.bounded]
  exact (joint_series (α := ℕ) he).weight Fn.id (Scalar.of_nat Fn.id)

theorem joint_smalls (he : e ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ D.faint k e t z n := by
  apply joint_indexed (m := m)
  simp_rw [hd.faint]
  apply Arith.all
  exact (joint_series (α := ℕ) he).abs.le (scalar_threshold.comp Simple.id.fst.fn)

theorem joint_passes (he : e ∈ m.tests) (hv : Germ.Array m.space m.tests v)
    (hz : Z ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ z ∈ m.space, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) z ↔ D.pass k e t v Z z n := by
  apply joint_indexed (m := m)
  simp_rw [hd.pass]
  apply Scalar.lt _ scalar_threshold
  apply Scalar.abs
  apply Expansion.eval (joint_series (α := ℕ) he)
  exact (Arith.first (read_signs hv hz)).pull Simple.id.snd

end Device

end TopologyByExample.Forcing.CaptureSmall.Program
