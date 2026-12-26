/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.SignedGuide
public import TopologyByExample.Forcing.Capture.Frame.Formula.Tokens

/-!
# Operations used in reading guide data

Both the domain of arrays and the domain of level-indexed arrays
are available as terms of uniform formulas. So is the restriction of
the guide to its actual levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

open Germ Program TreePoset Levels CaptureFormula

variable {Ω π A r s q w E Q c k Z Y δ J D : ZFSet.{u}}

variable {s t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem cross (hs : CaptureFormula.Term s) (ht : CaptureFormula.Term t) :
    CaptureFormula.Term fun V _ ρ ↦ ZFSet.prod (s V ρ) (t V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.prod (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ ZFSet.prod) (fun _ _ _ hx _ hy ↦ prod_mem hx hy) ?_
    have h : Uniform.{u} fun _ _ ρ ↦ ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair x y := by
      uform
    exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_prod.symm
  exact ⟨fun V _ ρ h ↦ prod_mem (hs.mem V ρ h) (ht.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = ZFSet.prod x z) h (.var 0) hs.shift ht.shift⟩

theorem arrays (hs : CaptureFormula.Term s) (ht : CaptureFormula.Term t) :
    CaptureFormula.Term fun V _ ρ ↦ Germ.arrays (s V ρ) (t V ρ) := by
  have hm (V : Set ZFSet.{u}) [TransitiveModel V] (x) (hx : x ∈ V) (y) (hy : y ∈ V) :
      Germ.arrays x y ∈ V := by
    have hp := prod_mem hx omega_mem
    exact sep_mem_of_definable (by zfdef) hy
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = Germ.arrays (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ Germ.arrays) hm ?_
    have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 2 ∧
        ZFSet.IsFunc (ZFSet.prod (ρ 1) ZFSet.omega) (ρ 1) (ρ 0) := by uform [cross]
    exact h.of_iff fun _ _ _ _ ↦ ZFSet.mem_sep.symm
  exact ⟨fun V _ ρ h ↦ hm V _ (hs.mem V ρ h) _ (ht.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = Germ.arrays x z) h (.var 0) hs.shift ht.shift⟩

theorem cut (hs : CaptureFormula.Term s) (ht : CaptureFormula.Term t) :
    CaptureFormula.Term fun V _ ρ ↦ restrict (s V ρ) (t V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = restrict (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ restrict) (fun _ _ _ hx _ hy ↦ restrict_mem hx hy) ?_
    have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ ρ 1 ∧
        ∃ x ∈ ρ 2, ∃ y ∈ V, ρ 0 = ZFSet.pair x y := by uform
    refine h.of_iff fun _ _ ρ hρ ↦ Iff.trans ?_ mem_restrict.symm
    exact and_congr_right fun hp ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
      ⟨fun ⟨y, _, he⟩ ↦ ⟨y, he⟩, fun ⟨y, he⟩ ↦
        ⟨y, trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, he ▸ hp⟩), he⟩⟩
  exact ⟨fun V _ ρ h ↦ restrict_mem (hs.mem V ρ h) (ht.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = restrict x z) h (.var 0) hs.shift ht.shift⟩

end Rule

end TopologyByExample.Forcing.CaptureSmall
