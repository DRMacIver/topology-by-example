/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Series

/-!
# Reading numerical values stored in a function

A tagged array of finite values uses one entry per argument. A real
array uses one bit per argument and rational comparison. All functions,
including those that do not encode complete arrays, give values.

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

open Classical in
/-- Decode an entry at an argument, using the default value when it
does not represent an element of the indicated type. -/
def get (m : Language.{u}) {α β : Type*} [Codec m α] [Codec m β] [Inhabited β]
    (f : Oracle.{u}) (k : ℕ) (i : α) : β :=
  if h : ∃ b : β, f (m.write (k, i)) = m.write b then h.choose else default

theorem get_of_eq [Inhabited β] {f : Oracle.{u}} {k : ℕ} {i : α} {b : β}
    (h : f (m.write (k, i)) = m.write b) : m.get f k i = b := by
  unfold get
  have he := Exists.intro b h (p := fun b ↦ f (m.write (k, i)) = m.write b)
  rw [dite_eq_left he]
  exact m.inj (he.choose_spec.symm.trans h)

theorem Fn.get [Inhabited β] (m : Language.{u}) [Codec m α] [Codec m β] (k : ℕ) :
    m.Fn fun _ f (a : α) ↦ (m.get f k a : β) := by
  have he : m.Arith fun _ f (p : α × β) ↦
      f (m.write (k, p.1)) = m.write p.2 ∨
      (¬ ∃ b : β, f (m.write (k, p.1)) = m.write b) ∧ p.2 = default := by aform
  refine he.of_iff fun t _ f _ p ↦ ?_
  constructor
  · rintro (h | ⟨h, h'⟩)
    · exact get_of_eq h
    simpa only [Language.get, dite_eq_right h] using h'.symm
  intro h
  change m.get f k p.1 = p.2 at h
  by_cases hh : ∃ b : β, f (m.write (k, p.1)) = m.write b
  · obtain ⟨b, hb⟩ := hh
    exact .inl (by rw [← h, get_of_eq hb, hb])
  exact .inr ⟨hh, by simpa only [Language.get, dite_eq_right hh] using h.symm⟩

/-- Conditions preventing an empty or unbounded list of rationals. -/
def Bounded (P : Fraction → Prop) :=
  (∃ q, P q) ∧ ∃ r, ∀ q, P q → fraction q < fraction r

open Classical in
/-- Read a bounded nonempty list as its supremum. -/
def amount (P : Fraction → Prop) : ℝ :=
  if Bounded P then sSup (fraction '' {q | P q}) else 0

theorem amount_lt (P : Fraction → Prop) (q : Fraction) :
    fraction q < amount P ↔ (Bounded P ∧ ∃ r, P r ∧ fraction q < fraction r) ∨
      (¬ Bounded P ∧ fraction q < 0) := by
  by_cases h : Bounded P
  · simp only [amount, h, ite_true, true_and, not_true_eq_false, false_and, or_false]
    obtain ⟨⟨s, hs⟩, r, hr⟩ := h
    have hb : BddAbove (fraction '' {q | P q}) := by
      exact ⟨_, fun _ ⟨q, hq, he⟩ ↦ he ▸ (hr q hq).le⟩
    constructor
    · intro h
      by_contra! hh
      exact h.not_ge (csSup_le ⟨_, s, hs, rfl⟩ fun _ ⟨q, hq, he⟩ ↦ he ▸ hh q hq)
    exact fun ⟨s, hs, hh⟩ ↦ hh.trans_le (le_csSup hb ⟨_, hs, rfl⟩)
  simp [amount, h]

theorem amount_lower (r : ℝ) : amount (fun q ↦ fraction q < r) = r := by
  obtain ⟨s, _, hs⟩ := between.mp (sub_one_lt r)
  obtain ⟨t, ht, _⟩ := between.mp (lt_add_one r)
  have h : Bounded (fun q ↦ fraction q < r) :=
    ⟨⟨s, hs⟩, t, fun _ h ↦ h.trans ht⟩
  refine le_antisymm (le_of_not_gt fun h' ↦ ?_) (le_of_not_gt fun h' ↦ ?_)
  · obtain ⟨q, hq, hq'⟩ := between.mp h'
    obtain ⟨_, t, ht, ht'⟩ := ((amount_lt _ q).mp hq').resolve_right fun h' ↦ h'.1 h
    exact hq.not_ge (ht'.trans ht).le
  obtain ⟨q, hq, hq'⟩ := between.mp h'
  obtain ⟨u, hu, hu'⟩ := between.mp hq'
  exact hq.not_ge ((amount_lt _ _).mpr (.inl ⟨h, _, hu', hu⟩)).le

/-- The real stored at one argument in a designated section. -/
def realAt (m : Language.{u}) {α : Type*} [Codec m α] (f : Oracle.{u}) (k : ℕ) (a : α) :=
  amount fun q ↦ f (m.write (k, a, q)) = m.write (0 : ℕ)

theorem Scalar.realAt (m : Language.{u}) [Numerical m] [Codec m α] (k : ℕ) :
    m.Scalar fun _ f (a : α) ↦ m.realAt f k a := by
  have hb : m.Arith fun _ f (a : α) ↦ Bounded fun q ↦
      f (m.write (k, a, q)) = m.write (0 : ℕ) := by
    unfold Bounded
    aform [Arith.fraction_lt]
  unfold Scalar Language.realAt
  simp_rw [amount_lt]
  aform [Arith.fraction_lt, Scalar.cut, Scalar.zero]
  all_goals exact hb.pull Simple.id.fst

end Language

end TopologyByExample.Forcing.CaptureSmall
