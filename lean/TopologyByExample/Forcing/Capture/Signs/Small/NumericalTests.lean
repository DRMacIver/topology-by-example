/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Device

/-!
# Measurability of the numerical requests

A single binary trace with a paired parameter tests all the bounds
simultaneously. This permits deciding all thresholds before any of
the corresponding sign requests are installed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open Language

/-- Give a single test on the configuration, threshold and letter. -/
theorem indexed {m : Language.{u}}
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : m.Arith fun t _ (p : ℕ × ℕ) ↦ Q t (zfNat p.1) (zfNat p.2)) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ Q t l n := by
  obtain ⟨R, hr, he⟩ := h.eval m.blank
  let H (p l : ZFSet.{u}) := R (unpack p).1 (ZFSet.pair l (unpack p).2)
  have a := m.alg
  have hh : Binary m.space m.tests H := by unfold H; trace_def a [hr]
  refine ⟨_, hh.test, fun t ht l hl n hn ↦ ?_⟩
  refine (row_code (Γ := H) a.toDomain (a.pair ht (a.nat hn)) (a.nat hl)).trans ?_
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  simp only [H, unpack_pair]
  exact he _ ht (l, n)

namespace Device

variable {D : Device.{u}} {k e v Z : ZFSet.{u}} {m : Language.{u}} [Numerical m]
  (hd : D.Correct k)
include hd

theorem sizes (he : e ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ D.bounded k e t l n := by
  apply indexed (m := m)
  simp_rw [hd.bounded]
  exact ((read_series (α := ℕ) he).comp Simple.id.fst.fn).weight Simple.id.snd.fn
    (Scalar.of_nat Simple.id.snd.fn)

theorem smalls (he : e ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ D.faint k e t l n := by
  apply indexed (m := m)
  simp_rw [hd.faint]
  apply Arith.all
  exact (Scalar.comp (read_series (α := ℕ) he) (Simple.id.fst.fst.pair Simple.id.snd).fn).abs.le
    (scalar_threshold.comp Simple.id.fst.snd.fn)

theorem passes (he : e ∈ m.tests) (hv : Germ.Array m.space m.tests v) (hz : Z ∈ m.tests) :
    ∃ g ∈ m.tests, ∀ t ∈ m.space, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ D.pass k e t v Z l n := by
  apply indexed (m := m)
  simp_rw [hd.pass]
  apply Scalar.lt _ (scalar_threshold.comp Simple.id.snd.fn)
  apply Scalar.abs
  apply Expansion.eval ((read_series (α := ℕ) he).comp Simple.id.fst.fn)
  exact (read_signs hv hz).pull Simple.id.snd

end Device

end Program

end TopologyByExample.Forcing.CaptureSmall
