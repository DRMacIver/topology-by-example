/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Unpack

/-!
# Interpretation of configuration expressions

The basic operations on configurations are definable and preserve membership
in the model. On a chart we reduce a test of an expression to tests of
finite expressions in Borel variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Expr unpack unpack_pair unpack_cases)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m f x : ZFSet.{u}} {F G : ZFSet.{u} → ZFSet.{u}}

/-- A definable operation preserving membership in the model. -/
structure Internal (V : Set ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u}) : Prop where
  mem : ∀ x ∈ V, F x ∈ V
  defn : Definable2 V fun y x ↦ y = F x

/-- Both projections of a set in the model belong to the model. -/
theorem unpack_mem (hx : x ∈ V) : (unpack x).1 ∈ V ∧ (unpack x).2 ∈ V := by
  rcases unpack_cases x with he | he
  · have hm : ZFSet.pair (unpack x).1 (unpack x).2 ∈ V := he ▸ hx
    have hv := trans hm (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨trans hv (ZFSet.mem_pair.mpr (.inl rfl)), trans hv (ZFSet.mem_pair.mpr (.inr rfl))⟩
  rw [he]
  exact ⟨empty_mem V, empty_mem V⟩

/-- Decoding the two projections is first-order. -/
theorem def_unpack : Definable3 V fun x y z ↦ unpack x = (y, z) := by
  have hd : Definable3 V fun x y z ↦ x = ZFSet.pair y z ∨
      ((¬ ∃ a ∈ V, ∃ b ∈ V, x = ZFSet.pair a b) ∧ y = ∅ ∧ z = ∅) := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ?_
  change (_ ∨ _) ↔ unpack (ρ 0) = (ρ 1, ρ 2)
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

/-- First projection. -/
theorem internal_left : Internal V fun x ↦ (unpack x).1 := by
  have h : Definable2 V fun y x ↦ ∃ z ∈ V, unpack x = (y, z) := by zfdef [def_unpack]
  refine ⟨fun _ hx ↦ (unpack_mem hx).1, h.of_iff fun ρ hρ ↦ ?_⟩
  exact ⟨fun ⟨_, _, e⟩ ↦ (congrArg Prod.fst e).symm,
    fun e ↦ ⟨_, (unpack_mem (hρ 1)).2, by rw [e]⟩⟩

/-- Second projection. -/
theorem internal_right : Internal V fun x ↦ (unpack x).2 := by
  have h : Definable2 V fun z x ↦ ∃ y ∈ V, unpack x = (y, z) := by zfdef [def_unpack]
  refine ⟨fun _ hx ↦ (unpack_mem hx).2, h.of_iff fun ρ hρ ↦ ?_⟩
  exact ⟨fun ⟨_, _, e⟩ ↦ (congrArg Prod.snd e).symm,
    fun e ↦ ⟨_, (unpack_mem (hρ 1)).1, by rw [e]⟩⟩

/-- Composition of internal operations. -/
theorem Internal.comp (h : Internal V F) (h' : Internal V G) : Internal V fun z ↦ F (G z) := by
  refine ⟨fun _ hz ↦ h.mem _ (h'.mem _ hz), ?_⟩
  zfdef [h.defn, h.mem, h'.defn, h'.mem]

/-- Configuration expressions are internal operations. -/
theorem expr_internal (hs : S ∈ V) (hf : Expr S F) : Internal V F := by
  induction hf with
  | var => exact ⟨fun _ h ↦ h, by zfdef⟩
  | const hx =>
    have hv := trans hs hx
    exact ⟨fun _ _ ↦ hv, by zfdef⟩
  | pair _ _ hf hg =>
    refine ⟨fun _ h ↦ pair_mem (hf.mem _ h) (hg.mem _ h), ?_⟩
    zfdef [hf.defn, hf.mem, hg.defn, hg.mem]
  | left _ h => exact internal_left.comp h
  | right _ h => exact internal_right.comp h

/-- Elimination principle for the values of configuration expressions. -/
def Reducible (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u})
    (u : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop,
    (∀ e : Family V X m, Test V X m fun t ↦ Q t (run e t)) → Test V X m fun t ↦ Q t (u t)

/-- Reduce an expression on a chart to finite expressions. -/
theorem Base.reduce (h : Base V X S) (hm : m ∈ ZFSet.omega)
    (hf : f ∈ charts V X S m) (hF : Expr S F) :
    Reducible V X m fun t ↦ F (apply f t) := by
  have hv := trans (omega_mem (M := V)) hm
  induction hF with
  | var =>
    obtain ⟨e, he⟩ := h.expression hm hf
    obtain ⟨d, hd⟩ := h.family hm e
    exact fun Q hq ↦ (hq d).of_iff fun _ ht ↦ by simp only [he _ ht, hd _ ht]
  | const hx =>
    obtain ⟨d, hd⟩ := h.constant hv hx
    exact fun Q hq ↦ (hq d).of_iff fun _ ht ↦ by rw [hd _ ht]
  | @pair F G _ _ ih ih' =>
    intro Q hq
    refine ih (fun t x ↦ Q t (ZFSet.pair x (G (apply f t)))) fun a ↦
      ih' (fun t y ↦ Q t (ZFSet.pair (run a t) y)) fun b ↦ ?_
    exact (hq (a.pair b)).of_iff fun _ _ ↦ by rw [run, Form.eval_pair]; rfl
  | left _ ih =>
    intro Q hq
    exact ih (fun t x ↦ Q t (unpack x).1) fun a ↦ h.unpack_test hv a
      (Q := fun t x _ ↦ Q t x) fun b _ ↦ hq b
  | right _ ih =>
    intro Q hq
    exact ih (fun t x ↦ Q t (unpack x).2) fun a ↦ h.unpack_test hv a
      (Q := fun t _ y ↦ Q t y) fun _ b ↦ hq b

end TopologyByExample.Forcing.CaptureFrame
