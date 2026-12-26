/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Scalar
import Mathlib.Tactic.Linarith

/-!
# Finite sums of functions with arithmetic cuts

A strict lower bound on a finite sum has a finite proof. At a nonempty
set remove a summand, recording a rational lower bound on the smaller
sum. The rational difference must be less than the deleted summand.
All the recorded inequalities can be checked at once.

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

/-- A list of inferences about partial sums. -/
def Derivation {ι : Type*} [DecidableEq ι] (f : ι → ℝ)
    (D : Finset (Finset ι × Fraction)) :=
  ∀ p ∈ D, (p.1 = ∅ ∧ fraction p.2 < 0) ∨
    ∃ i ∈ p.1, ∃ r, (p.1.erase i, r) ∈ D ∧ fraction (difference p.2 r) < f i

variable {ι : Type*} [DecidableEq ι] {f : ι → ℝ} {s : Finset ι} {q : Fraction}
  {D : Finset (Finset ι × Fraction)}

theorem Derivation.sound (hd : Derivation f D) (hp : (s, q) ∈ D) :
    fraction q < ∑ i ∈ s, f i := by
  induction s using Finset.strongInductionOn generalizing q
  rename_i s ih
  rcases hd _ hp with ⟨he, hq⟩ | ⟨i, hi, r, hr, hh⟩
  · change s = ∅ at he
    simpa [he] using (show fraction q < 0 from hq)
  have h := ih _ (Finset.erase_ssubset hi) hr
  change fraction (difference q r) < f i at hh
  rw [fraction_difference] at hh
  rw [← Finset.sum_erase_add _ _ hi]
  linarith

theorem derivation_iff : fraction q < ∑ i ∈ s, f i ↔
    ∃ D, (s, q) ∈ D ∧ Derivation f D := by
  refine ⟨fun h ↦ ?_, fun ⟨_, hp, hd⟩ ↦ hd.sound hp⟩
  induction s using Finset.induction_on generalizing q with
  | empty =>
    refine ⟨{(∅, q)}, Finset.mem_singleton_self _, ?_⟩
    intro p hp
    obtain rfl := Finset.mem_singleton.mp hp
    exact .inl ⟨rfl, by simpa using h⟩
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi] at h
    obtain ⟨r, hr, hr'⟩ := between.mp
      (show fraction q - f i < ∑ j ∈ s, f j by linarith)
    obtain ⟨D, hd, hd'⟩ := ih hr'
    refine ⟨insert (insert i s, q) D, Finset.mem_insert_self .., fun p hp ↦ ?_⟩
    rcases Finset.mem_insert.mp hp with rfl | hp
    · refine .inr ⟨i, Finset.mem_insert_self .., r, ?_, ?_⟩
      · exact Finset.mem_insert_of_mem (by simpa [hi] using hd)
      change fraction (difference q r) < f i
      rw [fraction_difference]
      linarith
    exact (hd' _ hp).imp_right fun ⟨j, hj, r, hr, he⟩ ↦
      ⟨_, hj, r, Finset.mem_insert_of_mem hr, he⟩

theorem Scalar.comp₂
    {g : ZFSet.{u} → Oracle.{u} → α → β → ℝ}
    {a : ZFSet.{u} → Oracle.{u} → γ → α} {b : ZFSet.{u} → Oracle.{u} → γ → β}
    (h : m.Scalar fun t f (p : α × β) ↦ g t f p.1 p.2) (ha : m.Fn a) (hb : m.Fn b) :
    m.Scalar fun t f c ↦ g t f (a t f c) (b t f c) := h.comp (ha.pair hb)

variable [Numerical m]

theorem Scalar.sum
    {g : ZFSet.{u} → Oracle.{u} → α → β → ℝ}
    {s : ZFSet.{u} → Oracle.{u} → α → Finset β}
    (hs : m.Fn s) (hg : m.Scalar fun t f (p : α × β) ↦ g t f p.1 p.2) :
    m.Scalar fun t f a ↦ ∑ i ∈ s t f a, g t f a i := by
  classical
  unfold Scalar
  simp_rw [derivation_iff]
  have hz : m.Arith fun _ _ q ↦ fraction q < 0 :=
    Scalar.zero.cut Fn.id
  unfold Derivation
  aform [hs, hz, Scalar.cut, Fn.erase, Fn.difference]
  refine Scalar.comp₂ hg ?_ ?_
  all_goals aform

end Language

end TopologyByExample.Forcing.CaptureSmall
