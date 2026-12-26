/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Fractions
import Mathlib.Tactic.Linarith

/-!
# Real functions with arithmetic lower cuts

Describe real coefficients by their strict lower bounds. In particular
the operations needed for finite signed sums and comparisons preserve
these descriptions.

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

/-- A real function is specified by its rational lower cut. -/
def Scalar (m : Language.{u}) {α : Type*} [Codec m α]
    (g : ZFSet.{u} → Oracle.{u} → α → ℝ) :=
  m.Arith fun t f (p : α × Fraction) ↦ fraction p.2 < g t f p.1

variable {g h : ZFSet.{u} → Oracle.{u} → α → ℝ}
  {q : ZFSet.{u} → Oracle.{u} → α → Fraction}

theorem Scalar.comp {φ : ZFSet.{u} → Oracle.{u} → β → α} (hg : m.Scalar g) (hp : m.Fn φ) :
    m.Scalar fun t f b ↦ g t f (φ t f b) :=
  Arith.comp hg ((hp.pull Simple.id.fst).pair Simple.id.snd.fn)

theorem Scalar.cut (hg : m.Scalar g) (hq : m.Fn q) :
    m.Arith fun t f a ↦ fraction (q t f a) < g t f a :=
  Arith.comp hg (Fn.id.pair hq)

theorem Scalar.of_eq (hg : m.Scalar g) (he : ∀ t f a, g t f a = h t f a) : m.Scalar h :=
  (show g = h from funext fun t ↦ funext fun f ↦ funext (he t f)) ▸ hg

theorem Scalar.ite {P : ZFSet.{u} → Oracle.{u} → α → Prop}
    [∀ t f a, Decidable (P t f a)] (hp : m.Arith P) (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Scalar fun t f a ↦ if P t f a then g t f a else h t f a := by
  have hp' := hp.pull (β := α × Fraction) Simple.id.fst
  refine ((hp'.and hg).or (hp'.not.and hh)).of_iff fun t _ f _ p ↦ ?_
  beta_reduce
  split <;> tauto

variable [Numerical m]

theorem Scalar.of_fraction (hq : m.Fn q) : m.Scalar fun t f a ↦ fraction (q t f a) :=
  Arith.fraction_lt Simple.id.snd.fn (hq.pull Simple.id.fst)

theorem Scalar.of_nat {g : ZFSet.{u} → Oracle.{u} → α → ℕ} (hg : m.Fn g) :
    m.Scalar fun t f a ↦ (g t f a : ℝ) :=
  (of_fraction (hg.pair (Fn.const (0,0)))).of_eq fun _ _ _ ↦ fraction_nat _

theorem Scalar.zero : m.Scalar fun _ _ (_ : α) ↦ (0 : ℝ) :=
  (of_nat (Fn.const 0)).of_eq fun _ _ _ ↦ Nat.cast_zero

theorem Scalar.upper (hg : m.Scalar g) (hq : m.Fn q) :
    m.Arith fun t f a ↦ g t f a < fraction (q t f a) := by
  have h' : m.Arith fun t f a ↦ ∃ r, fraction r < fraction (q t f a) ∧
      ¬ fraction r < g t f a := by
    apply Arith.ex
    exact (Arith.fraction_lt Simple.id.snd.fn (hq.pull Simple.id.fst)).and
      (((hg.comp Simple.id.fst.fn).cut Simple.id.snd.fn).not)
  refine h'.of_iff fun t _ f _ a ↦ ?_
  constructor
  · exact fun ⟨r, hr, hh⟩ ↦ (le_of_not_gt hh).trans_lt hr
  intro h
  obtain ⟨r, hr, hr'⟩ := between.mp h
  exact ⟨_, hr', hr.not_gt⟩

theorem Scalar.lt (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Arith fun t f a ↦ g t f a < h t f a := by
  have h₁ : m.Arith fun t f a ↦ ∃ r, g t f a < fraction r ∧ fraction r < h t f a := by
    apply Arith.ex
    exact ((hg.comp Simple.id.fst.fn).upper Simple.id.snd.fn).and hh
  exact h₁.of_iff fun _ _ _ _ _ ↦ between.symm

theorem Scalar.le (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Arith fun t f a ↦ g t f a ≤ h t f a :=
  (hh.lt hg).not.of_iff fun _ _ _ _ _ ↦ not_lt

theorem Scalar.eq (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Arith fun t f a ↦ g t f a = h t f a :=
  ((hg.le hh).and (hh.le hg)).of_iff fun _ _ _ _ _ ↦ le_antisymm_iff.symm

theorem Scalar.neg (hg : m.Scalar g) : m.Scalar fun t f a ↦ -g t f a := by
  have hh : m.Fn fun _ _ (p : α × Fraction) ↦ difference (0,0,0) p.2 :=
    Fn.difference (Fn.const _) Simple.id.snd.fn
  refine ((hg.comp Simple.id.fst.fn).upper hh).of_iff fun t _ f _ a ↦ ?_
  rw [fraction_difference, fraction_nat, Nat.cast_zero, zero_sub]
  exact lt_neg

theorem Scalar.abs (hg : m.Scalar g) : m.Scalar fun t f a ↦ |g t f a| :=
  (Scalar.ite (Scalar.zero.le hg) hg hg.neg).of_eq fun _ _ _ ↦ by
    split
    · exact (abs_of_nonneg ‹_›).symm
    exact (abs_of_neg (lt_of_not_ge ‹_›)).symm

theorem Scalar.add (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Scalar fun t f a ↦ g t f a + h t f a := by
  have hp : m.Arith fun t f (a : α × Fraction) ↦ ∃ r, fraction r < h t f a.1 ∧
      fraction (difference a.2 r) < g t f a.1 := by
    apply Arith.ex
    exact ((hh.comp Simple.id.fst.fst.fn).cut Simple.id.snd.fn).and
      ((hg.comp Simple.id.fst.fst.fn).cut
        (Simple.id.fst.snd.fn.difference Simple.id.snd.fn))
  refine hp.of_iff fun t _ f _ a ↦ ?_
  beta_reduce
  simp only [fraction_difference]
  constructor
  · rintro ⟨r, hr, hr'⟩
    linarith
  intro hp
  obtain ⟨r, hr, hr'⟩ := between.mp (show fraction a.2 - g t f a.1 < h t f a.1 by linarith)
  exact ⟨_, hr', by linarith⟩

theorem Scalar.sub (hg : m.Scalar g) (hh : m.Scalar h) :
    m.Scalar fun t f a ↦ g t f a - h t f a :=
  (hg.add hh.neg).of_eq fun _ _ _ ↦ (sub_eq_add_neg ..).symm

end Language

end TopologyByExample.Forcing.CaptureSmall
