/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Frame.Formula.Classes
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep

/-!
# Uniform definition of the filter requirements

The two sets of width codes and the initial generators are parameters.
In an extension the algebra of tests is computed there, and the
quantifiers over arrays and slaloms run over that extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFormula

open TransitiveModel TreePoset



open PartitionForcing CreatureQSet Capture.Trace
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S B U A C K H E Y e f α β γ X D : ZFSet.{u}} {b c : ℕ → ℕ}

/-- The ultrafilter axioms are uniform. -/
theorem ultra : Uniform.{u} fun V _ ρ ↦ Narrow.IsUltra V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ZFSet.omega ∈ ρ 0 ∧ (∀ A ∈ ρ 0, A ⊆ ZFSet.omega) ∧
      (∀ A ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A) ∧
      (∀ A ∈ ρ 0, ∀ B ∈ ρ 0, ∃ C ∈ ρ 0, ∀ x ∈ V, x ∈ C ↔ x ∈ A ∧ x ∈ B) ∧
      ∀ A ∈ V, A ⊆ ZFSet.omega → A ∈ ρ 0 ∨
        ∃ C ∈ ρ 0, ∀ x ∈ V, x ∈ C ↔ x ∈ ZFSet.omega ∧ x ∉ A := by uform
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨ht, hs, hb, hi, hu⟩
    refine ⟨ht, fun _ ha ↦ (mem_powersetIn omega_mem).mpr ⟨trans (hρ 0) ha, hs _ ha⟩, hb,
      fun A ha B hb ↦ ?_, fun A ha ↦ ?_⟩
    · obtain ⟨C, hc, he⟩ := hi A ha B hb
      have h : C = A ∩ B := ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_inter.mpr
        ((he x (trans (trans (hρ 0) hc) hx)).mp hx), fun hx ↦
        (he x (trans (trans (hρ 0) ha) (ZFSet.mem_inter.mp hx).1)).mpr (ZFSet.mem_inter.mp hx)⟩
      exact h ▸ hc
    · obtain ⟨hv, hs⟩ := (mem_powersetIn omega_mem).mp ha
      rcases hu A hv hs with ha | ⟨C, hc, he⟩
      · exact .inl ha
      have h : C = ZFSet.omega \ A := ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sdiff.mpr
        ((he x (trans (trans (hρ 0) hc) hx)).mp hx), fun hx ↦
        (he x (trans omega_mem (ZFSet.mem_sdiff.mp hx).1)).mpr (ZFSet.mem_sdiff.mp hx)⟩
      exact .inr (h ▸ hc)
  · intro hu
    refine ⟨hu.top, fun A ha ↦ ((mem_powersetIn omega_mem).mp (hu.sub ha)).2, hu.unbounded,
      fun A ha B hb ↦ ⟨_, hu.inter _ ha _ hb, fun _ _ ↦ ZFSet.mem_inter⟩, fun A ha hs ↦ ?_⟩
    exact (hu.ultra _ ((mem_powersetIn omega_mem).mpr ⟨ha, hs⟩)).imp_right
      fun hh ↦ ⟨_, hh, fun _ _ ↦ ZFSet.mem_sdiff⟩

/-- Limits of binary tests, with input and output given by their graphs. -/
def Limits (S B U : ZFSet.{u}) : Prop :=
  ∀ E ∈ B, ∃ v ∈ B, ∀ z ∈ S, z ∈ v ↔ Large U (row E z)

/-- This graph formulation is uniform. -/
theorem limits : Uniform.{u} fun _ _ ρ ↦ Limits (ρ 0) (ρ 1) (ρ 2) := by
  unfold Limits Large row
  uform

/-- Reading arbitrary binary tests is equivalent to reading their codes. -/
theorem limits_of_sub (h : Algebra S B) (hu : ∀ A ∈ U, A ⊆ S) :
    Limits S B U ↔ Measurable S B U := by
  constructor
  · intro hl G hg
    obtain ⟨v, hv, he⟩ := hl _ hg.test
    refine Read.of_iff h.toDomain (Read.pred h hv (.var 0)) fun ρ hρ ↦ ?_
    rw [he _ (hρ 0)]
    have hh (A) (ha : A ∈ U) (l) (hl : l ∈ A) :
        row (code S G) (ρ 0) l ↔ G (ρ 0) l :=
      row_code h.toDomain (hρ 0) (hu _ ha hl)
    exact ⟨fun ⟨A, ha, ht⟩ ↦ ⟨A, ha, fun l hl ↦ (hh A ha l hl).mp (ht l hl)⟩,
      fun ⟨A, ha, ht⟩ ↦ ⟨A, ha, fun l hl ↦ (hh A ha l hl).mpr (ht l hl)⟩⟩
  · intro hm E he
    exact ⟨_, (hm _ (binary_row h he)).test, fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩

/-- Decode the limits of an ultrafilter on the natural numbers. -/
theorem limits_iff (h : Algebra S B) (hu : Narrow.IsUltra V U) :
    Limits S B U ↔ Measurable S B U :=
  limits_of_sub h fun _ ha _ hl ↦ h.nat (((mem_powersetIn omega_mem).mp (hu.sub ha)).2 hl)

/-- Bound and functionality of an array given the code of its alphabet sizes. -/
def ArrayOn (S β E : ZFSet.{u}) (D : ZFSet.{u} := ZFSet.omega) : Prop :=
  (∀ z ∈ S, ∀ l ∈ D, ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, row β j k →
    ∀ x ∈ ZFSet.omega, entry E z l j x → x ∈ k) ∧
  ∀ z ∈ S, ∀ l ∈ D, ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega,
    ∀ y ∈ ZFSet.omega, entry E z l j x → entry E z l j y → x = y

/-- The array constraints are uniform. -/
theorem array : Uniform.{u} fun _ _ ρ ↦ ArrayOn (ρ 0) (ρ 1) (ρ 2) := by
  unfold ArrayOn entry row
  uform

omit [TransitiveModel M] in
/-- Decode the array constraints. -/
theorem array_iff (hb : Width M b β) (he : E ∈ B) :
    ArrayOn S β E D ↔ Matrix S B b E D := by
  refine ⟨fun h ↦ ⟨he, fun _ hz _ hl j ↦ h.1 _ hz _ hl _ (zfNat_mem_omega j) _
    (zfNat_mem_omega _) (hb.val j), h.2⟩, fun h ↦ ⟨?_, h.unique⟩⟩
  intro z hz l hl j hj k _ hk
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain rfl := hb.eq hk
  exact h.bound z hz l hl j

/-- Size of a list according to a width code. -/
theorem sized : Uniform.{u} fun V _ ρ ↦ Sized V (ρ 0) (ρ 1) := by
  unfold Sized row
  uform [has_injection]

end TopologyByExample.Forcing.CaptureFormula
