/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Material
public import TopologyByExample.Forcing.Capture.Signs.Small.LettersFilter
public import TopologyByExample.Forcing.Capture.Signs.Small.RatioLimit

/-!
# Arithmetic decisions by an ultrafilter

An ultrafilter on the model naturals decides every arithmetic
comparison. If it takes measurable tests to measurable tests, its
eventual answers are arithmetic in the remaining parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CaptureGuides

namespace Germ

variable {U : ZFSet.{u}}

/-- Number an internal letter. -/
def number : ZFSet.{u} → ℕ := Function.invFun zfNat

@[simp] theorem number_nat (n : ℕ) : number (zfNat.{u} n) = n :=
  Function.leftInverse_invFun zfNat_injective _

/-- Push the filter to the ordinary natural numbers. -/
def roll (hu : Ultra V U) : Filter ℕ := (letters hu).map number

instance (hu : Ultra V U) : (roll hu).NeBot := by unfold roll; infer_instance

theorem roll_iff (hu : Ultra V U) {p : ℕ → Prop} {q : ZFSet.{u} → Prop}
    (h : ∀ n, p n ↔ q (zfNat n)) :
    (∀ᶠ n in roll hu, p n) ↔ Large U q := by
  refine eventually_congr (f := letters hu) (p := fun l ↦ p (number l)) ?_
  filter_upwards [natural hu] with l hl
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  rw [number_nat, h]

end Germ

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Germ Walsh

variable {U t : ZFSet.{u}} {P : ZFSet.{u} → ℕ → α → Prop}

/-- An arithmetic predicate yields a binary test on a bundled argument and a letter. -/
theorem Arith.bundle (h : m.Arith fun t _ (p : ℕ × α) ↦ P t p.1 p.2) :
    ∃ Q, Binary m.space m.tests Q ∧ ∀ t ∈ m.space, ∀ a n,
      Q (ZFSet.pair t (m.write a)) (zfNat n) ↔ P t n a := by
  obtain ⟨R, hr, he⟩ := h.eval m.blank
  let Q x l := R (unpack x).1 (ZFSet.pair l (unpack x).2)
  have hq : Binary m.space m.tests Q := by unfold Q; trace_def m.alg [hr]
  refine ⟨Q, hq, fun t ht a n ↦ ?_⟩
  simp only [Q, unpack_pair]
  exact he _ ht (n,a)

theorem Arith.eventual (h : m.Arith fun t _ (p : ℕ × α) ↦ P t p.1 p.2)
    (hu : Ultra V U) (hm : Measurable m.space m.tests U) :
    m.Arith fun t _ a ↦ ∀ᶠ n in roll hu, P t n a := by
  obtain ⟨Q, hq, he⟩ := Arith.bundle (P := P) h
  refine Arith.start (R := fun t x ↦ Large U (Q (ZFSet.pair t x)))
    ((hm _ hq).app (.pair (.var 0) (.var 1))) fun t ht a ↦ ?_
  exact (roll_iff hu (fun n ↦ (he t ht a n).symm)).symm

end Language

end TopologyByExample.Forcing.CaptureSmall
