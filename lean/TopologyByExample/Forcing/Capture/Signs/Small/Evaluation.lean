/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Series
public import TopologyByExample.Forcing.Capture.Signs.Small.Bundle

/-!
# Describing bounded series and their evaluations

A Walsh series is given by the lower cuts of its coefficients.
To test a weight bound use all finite partial sums. To evaluate it
on a sign pattern multiply each coefficient by a sign, then sum.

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

variable {κ : Type*} [Codec m κ]

/-- Arithmetic description of a series by its coefficients. -/
def Expansion (m : Language.{u}) {α κ : Type*} [Codec m α] [Codec m κ]
    (F : ZFSet.{u} → Oracle.{u} → α → Series κ) :=
  m.Scalar fun t f (p : α × Finset κ) ↦ F t f p.1 p.2

variable {F : ZFSet.{u} → Oracle.{u} → α → Series κ}
  {z : ZFSet.{u} → Oracle.{u} → α → κ → Bool}
  {d : ZFSet.{u} → Oracle.{u} → α → ℕ}
  {C : ZFSet.{u} → Oracle.{u} → α → ℝ}

theorem Expansion.comp {g : ZFSet.{u} → Oracle.{u} → β → α}
    (h : m.Expansion F) (hg : m.Fn g) : m.Expansion fun t f a ↦ F t f (g t f a) :=
  Scalar.comp₂ h (hg.pull Simple.id.fst) Simple.id.snd.fn

theorem Expansion.coeff {s : ZFSet.{u} → Oracle.{u} → α → Finset κ}
    (h : m.Expansion F) (hs : m.Fn s) : m.Scalar fun t f a ↦ F t f a (s t f a) :=
  Scalar.comp₂ h Fn.id hs

variable [Numerical m]

theorem Expansion.weight (h : m.Expansion F) (hd : m.Fn d) (hc : m.Scalar C) :
    m.Arith fun t f a ↦ Weight (F t f a) (d t f a) (C t f a) := by
  have h₁ : m.Arith fun t f a ↦ ∀ i : Finset κ, d t f a < i.card → F t f a i = 0 := by
    apply Arith.all
    exact (Arith.lt (hd.pull Simple.id.fst) Simple.id.snd.fn.card).imp
      (Scalar.eq h Scalar.zero)
  have h₂ : m.Arith fun t f a ↦
      ∀ s : Finset (Finset κ), ∑ i ∈ s, |F t f a i| ≤ C t f a := by
    apply Arith.all
    apply Scalar.le _ (hc.comp Simple.id.fst.fn)
    apply Scalar.sum Simple.id.snd.fn
    exact (Scalar.comp₂ h Simple.id.fst.fst.fn Simple.id.snd.fn).abs
  exact (h₁.and h₂).of_iff fun _ _ _ _ _ ↦
    ⟨fun ⟨hd, hc⟩ ↦ ⟨hd, hc⟩, fun h ↦ ⟨h.degree, h.cost⟩⟩

omit [Numerical m] in
theorem Fn.filter {p : ZFSet.{u} → Oracle.{u} → α → β → Prop}
    {s : ZFSet.{u} → Oracle.{u} → α → Finset β} [∀ t f a, DecidablePred (p t f a)]
    (hs : m.Fn s) (hp : m.Arith fun t f (a : α × β) ↦ p t f a.1 a.2) :
    m.Fn fun t f a ↦ (s t f a).filter (p t f a) := by
  have he : m.Arith fun t f (a : α × Finset β) ↦
      ∀ i, i ∈ a.2 ↔ i ∈ s t f a.1 ∧ p t f a.1 i := by
    apply Arith.all
    apply Arith.iff (Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn)
    exact (Arith.mem Simple.id.snd.fn (hs.pull Simple.id.fst.fst)).and
      (hp.pull (Simple.id.fst.fst.pair Simple.id.snd))
  exact he.of_iff fun _ _ _ _ _ ↦
    ⟨fun h ↦ Finset.ext fun i ↦ Finset.mem_filter.trans (h i).symm, fun he i ↦ by
      rw [← he, Finset.mem_filter]⟩

omit [Codec m κ] in
theorem char_code (z : κ → Bool) (s : Finset κ) :
    char s z = if Odd (s.filter (fun i ↦ z i = true)).card then -1 else 1 := by
  have he : char s z = (-1 : ℝ) ^ (s.filter (fun i ↦ z i = true)).card := by
    rw [← Finset.prod_const, Finset.prod_filter]
    rfl
  rw [he]
  rcases Nat.even_or_odd (s.filter (fun i ↦ z i = true)).card with h | h
  · rw [h.neg_one_pow, ite_eq_right (Nat.not_odd_iff_even.mpr h)]
  rw [h.neg_one_pow, ite_eq_left h]

theorem Expansion.eval (h : m.Expansion F)
    (hz : m.Arith fun t f (p : α × κ) ↦ z t f p.1 p.2 = true) :
    m.Scalar fun t f a ↦ value (F t f a) (z t f a) := by
  let s t f (a : α × Finset κ) := a.2.filter fun i ↦ z t f a.1 i = true
  have hs : m.Fn s := Fn.filter Simple.id.snd.fn
    (hz.pull (Simple.id.fst.fst.pair Simple.id.snd))
  have ht : m.Arith fun t f a ↦ Odd (s t f a).card := by
    simp only [Odd]
    aform [hs]
  unfold value
  apply Scalar.tsum
  refine (Scalar.ite ht (Scalar.neg h) h).of_eq fun t f a ↦ ?_
  rw [char_code]
  unfold s
  split <;> simp

end Language

end TopologyByExample.Forcing.CaptureSmall
