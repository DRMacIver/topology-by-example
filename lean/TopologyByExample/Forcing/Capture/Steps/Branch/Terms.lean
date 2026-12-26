/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Absolute
public import TopologyByExample.Forcing.Capture.Steps.Wide.Tower
public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations

/-!
# Uniform terms used to describe tree slots

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

namespace Formula

open CaptureFormula
open TreePoset (Uniform)

variable {s t r : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Cartesian product of two terms. -/
theorem product (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ ZFSet.prod (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ ZFSet.prod) (fun _ _ _ hx _ hy ↦ prod_mem hx hy) ?_
    have hd : Uniform.{u} fun _ _ ρ ↦ ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair a b := by uform
    exact hd.of_iff fun _ _ _ _ ↦ ZFSet.mem_prod.symm
  exact ⟨fun V _ ρ h ↦ prod_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = ZFSet.prod x z) h (.var 0) ht.shift hs.shift⟩

/-- Singleton of a term. -/
theorem single (ht : Term t) : Term fun V _ ρ ↦ ({t V ρ} : ZFSet.{u}) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ({ρ 1} : ZFSet.{u}) := by
    exact by_members (f := fun _ _ x ↦ {x}) (fun _ _ _ h ↦ singleton_mem h)
      ((eq (.var 0) (.var 1)).of_iff fun _ _ _ _ ↦ ZFSet.mem_singleton.symm)
  exact ⟨fun V _ ρ h ↦ singleton_mem (ht.mem V ρ h),
    app₂ (R := fun _ _ y x ↦ y = ({x} : ZFSet.{u})) h (.var 0) ht.shift⟩

/-- Internal power set of a term. -/
theorem power (ht : Term t) : Term fun V _ ρ ↦ powersetIn V (t V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = powersetIn V (ρ 1) := by
    exact by_members (f := fun V _ ↦ powersetIn V) (fun _ _ _ h ↦ powersetIn_mem h)
      ((sub (.var 0) (.var 1)).of_iff fun _ _ _ h ↦
        ((mem_powersetIn (h 1)).trans (and_iff_right (h 0))).symm)
  exact ⟨fun V _ ρ h ↦ powersetIn_mem (ht.mem V ρ h),
    app₂ (R := fun V _ y x ↦ y = powersetIn V x) h (.var 0) ht.shift⟩

/-- Finite iteration of the power set operation. -/
theorem iterated (n : ℕ) (ht : Term t) : Term fun V _ ρ ↦ CaptureWide.tower V (t V ρ) n := by
  induction n with
  | zero => exact ht
  | succ n ih => exact power ih

/-- Restrict a graph to a specified domain. -/
theorem cut (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ restrict (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = restrict (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ restrict)
      (fun _ _ _ hx _ hy ↦ restrict_mem hx hy) ?_
    have hd : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ ρ 1 ∧ ∃ a ∈ ρ 2, ∃ b ∈ V,
        ρ 0 = ZFSet.pair a b := by uform
    refine hd.of_iff fun _ _ ρ h ↦ ?_
    rw [mem_restrict]
    refine and_congr_right fun hx ↦ ?_
    exact ⟨fun ⟨a, ha, b, _, he⟩ ↦ ⟨_, ha, _, he⟩, fun ⟨a, ha, b, he⟩ ↦
      ⟨_, ha, _, trans (ran_mem (h 1)) (mem_ran.mpr ⟨a, he ▸ hx⟩), he⟩⟩
  exact ⟨fun V _ ρ h ↦ restrict_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = restrict x z) h (.var 0) ht.shift hs.shift⟩

/-- The identity graph on the alphabet of numbers. -/
theorem identity : Term.{u} fun _ _ _ ↦ idFunc ZFSet.omega := by
  apply Term.const (fun _ _ ↦ idFunc_mem omega_mem)
  refine by_members (f := fun _ _ _ ↦ idFunc ZFSet.omega)
    (fun _ _ _ _ ↦ idFunc_mem omega_mem) ?_
  have hd : Uniform.{u} fun _ _ ρ ↦ ∃ a ∈ ZFSet.omega, ρ 0 = ZFSet.pair a a := by uform
  exact hd.of_iff fun _ _ _ _ ↦ ⟨fun ⟨a, ha, h⟩ ↦ h.symm ▸ pair_mem_idFunc.mpr ⟨ha, rfl⟩,
    fun h ↦ (ZFSet.mem_sep.mp h).2⟩

/-- The default system on the given height. -/
theorem default_system (ht : Term t) : Term fun V _ ρ ↦ flat (t V ρ) :=
  product (product ht ht) (single identity)

/-- The fixed square of number pairs. -/
theorem number_pairs : Term.{u} fun _ _ _ ↦ square := product .omega .omega

end Formula


end TopologyByExample.Forcing.CaptureBranch
