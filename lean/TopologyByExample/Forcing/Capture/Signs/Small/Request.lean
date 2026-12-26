/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.AvoidArrays
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reading a simultaneous sign request

For a finite assignment the required signs are just membership tests
and each of the small residuals is checked by a comparison with the
corresponding series.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Walsh

variable {κ : Type*} [Codec m κ] [DecidableEq κ]
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {x : ZFSet.{u} → ZFSet.{u} → β → κ}
  {F : ZFSet.{u} → ZFSet.{u} → γ → Series κ}

theorem arith_letter (hr : Binary m.space m.tests R) :
    m.Arith (fun t _ i ↦ R t (zfNat i)) :=
  Arith.start hr fun _ _ _ ↦ Iff.rfl

/-- The labels in a family of requests vary measurably. -/
def Labels (m : Language.{u}) {β κ : Type*} [Codec m β] [Codec m κ]
    (x : ZFSet.{u} → ZFSet.{u} → β → κ) :=
  m.Fn fun t _ (p : ℕ × β) ↦ x t (zfNat p.1) p.2

/-- The coefficients in a family of residuals vary measurably. -/
def Fields (m : Language.{u}) {γ κ : Type*} [Codec m γ] [Codec m κ]
    (F : ZFSet.{u} → ZFSet.{u} → γ → Series κ) :=
  m.Expansion fun t _ (p : ℕ × γ) ↦ F t (zfNat p.1) p.2

theorem sign_test [Finite β] (hx : m.Labels x) (e : β → Bool) :
    m.Arith fun t _ (a : Finset κ × ℕ) ↦
      ∀ i, finiteSigns a.1 (x t (zfNat a.2) i) = e i := by
  let := Fintype.ofFinite β
  let T := Finset.univ.filter fun i ↦ e i = true
  have ht : m.Arith fun t _ (a : Finset κ × ℕ) ↦
      ∀ i, x t (zfNat a.2) i ∈ a.1 ↔ i ∈ T := by
    apply Arith.all
    apply Arith.iff
    · exact Arith.mem (Fn.pull hx (Simple.id.fst.snd.pair Simple.id.snd)) Simple.id.fst.fst.fn
    exact Arith.mem Simple.id.snd.fn (Fn.const T)
  refine ht.of_iff fun t _ _ _ a ↦ forall_congr' fun i ↦ ?_
  cases he : e i <;> simp [T, he, finiteSigns]

variable [Numerical m]

theorem Scalar.half_threshold (n : ℕ) :
    m.Scalar fun _ _ (_ : α) ↦ threshold n / 2 := by
  refine (of_fraction (Fn.const (1, 0, n+n+1))).of_eq ?_
  intro _ _ _
  simp only [threshold, fraction, Nat.cast_one, Nat.cast_zero, sub_zero, Nat.cast_add]
  field_simp
  ring

theorem residue_test (hf : m.Fields F) (n : ℕ) :
    m.Arith fun t _ (a : Finset κ × ℕ) ↦ ∀ i,
      |value (F t (zfNat a.2) i) (finiteSigns a.1)| <
        threshold n / 2 := by
  apply Arith.all
  apply Scalar.lt _ (Scalar.half_threshold n)
  apply Scalar.abs
  apply Expansion.eval (Expansion.comp hf (Simple.id.fst.snd.pair Simple.id.snd).fn)
  exact (Arith.mem Simple.id.snd.fn Simple.id.fst.fst.fst.fn).of_iff
    fun _ _ _ _ _ ↦ by simp [finiteSigns]

theorem readable [Finite β] (hr : Binary m.space m.tests R)
    (hx : m.Labels x) (hf : m.Fields F) (e : β → Bool) (n : ℕ) :
    m.Readable fun t ↦ Request (R t) (x t) e (F t) (threshold n) :=
  Arith.and ((arith_letter hr).pull Simple.id.snd)
    ((sign_test hx e).and (residue_test hf n))

end Language

end TopologyByExample.Forcing.CaptureSmall
