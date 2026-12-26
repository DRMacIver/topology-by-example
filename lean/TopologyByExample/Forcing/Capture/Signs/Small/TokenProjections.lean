/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions

/-!
# Decoding tokens in uniform formulas

A token may store several parameters together. Both projections of
an ordered pair, with default value the empty set, are available as
terms of uniform formulas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open CaptureFrame TreePoset CaptureFormula

theorem components : Uniform.{u} fun _ _ ρ ↦ unpack (ρ 0) = (ρ 1, ρ 2) := by
  have hd : Uniform.{u} fun V _ ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2) ∨
      ((¬ ∃ a ∈ V, ∃ b ∈ V, ρ 0 = ZFSet.pair a b) ∧ ρ 1 = ∅ ∧ ρ 2 = ∅) := by uform
  refine hd.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro (h | ⟨hn, h₁, h₂⟩)
    · rw [h, unpack_pair]
    rw [h₁, h₂]
    exact (unpack_cases _).resolve_left fun he ↦ hn
      ⟨_, (unpack_mem (hρ 0)).1, _, (unpack_mem (hρ 0)).2, he⟩
  intro hu
  rcases unpack_cases (ρ 0) with he | he
  · rw [hu] at he
    exact .inl he
  by_cases hex : ∃ a ∈ V, ∃ b ∈ V, ρ 0 = ZFSet.pair a b
  · obtain ⟨a, -, b, -, h⟩ := hex
    rw [h, unpack_pair] at hu
    exact .inl (h.trans (congrArg (fun p ↦ ZFSet.pair p.1 p.2) hu))
  exact .inr ⟨hex, Prod.mk.inj (hu.symm.trans he)⟩

variable {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem left (ht : CaptureFormula.Term t) :
    CaptureFormula.Term fun V _ ρ ↦ (unpack (t V ρ)).1 := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ z ∈ V, unpack (ρ 1) = (ρ 0, z) := by
    exact CaptureFormula.ex (app₃ (R := fun _ _ x y z ↦ unpack x = (y,z))
      components (.var 2) (.var 1) (.var 0))
  have hh : Uniform.{u} fun _ _ ρ ↦ ρ 0 = (unpack (ρ 1)).1 :=
    h.of_iff fun _ _ ρ hρ ↦ ⟨fun ⟨_, _, e⟩ ↦ (congrArg Prod.fst e).symm,
      fun e ↦ ⟨_, (unpack_mem (hρ 1)).2, by rw [e]⟩⟩
  exact ⟨fun V _ ρ h ↦ (unpack_mem (ht.mem V ρ h)).1,
    app₂ (R := fun _ _ y x ↦ y = (unpack x).1) hh (.var 0) ht.shift⟩

theorem right (ht : CaptureFormula.Term t) :
    CaptureFormula.Term fun V _ ρ ↦ (unpack (t V ρ)).2 := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ z ∈ V, unpack (ρ 1) = (z, ρ 0) := by
    exact CaptureFormula.ex (app₃ (R := fun _ _ x y z ↦ unpack x = (y,z))
      components (.var 2) (.var 0) (.var 1))
  have hh : Uniform.{u} fun _ _ ρ ↦ ρ 0 = (unpack (ρ 1)).2 :=
    h.of_iff fun _ _ ρ hρ ↦ ⟨fun ⟨_, _, e⟩ ↦ (congrArg Prod.snd e).symm,
      fun e ↦ ⟨_, (unpack_mem (hρ 1)).1, by rw [e]⟩⟩
  exact ⟨fun V _ ρ h ↦ (unpack_mem (ht.mem V ρ h)).2,
    app₂ (R := fun _ _ y x ↦ y = (unpack x).2) hh (.var 0) ht.shift⟩

end Program

end TopologyByExample.Forcing.CaptureSmall
