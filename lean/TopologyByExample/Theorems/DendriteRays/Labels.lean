/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Marked
public import Mathlib.Order.Sigma
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Encoding a bit by one or two simple arms

A nonempty side order is a disjoint sum of rational orders. There
are two summands exactly when the given proposition holds. Use such
a side only at zero in each copy of a dense rational interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

/-- One compulsory arm, indexed by false, and an optional second arm. -/
abbrev Fingers (b : Prop) := {i : Bool // i = true → b}

/-- The disjoint sum of rational orders indexed by the specified arms. -/
abbrev Threads (b : Prop) := Σ _ : Fingers b, ℚ

namespace Threads

variable {b : Prop}

/-- Every point has an earlier one in the same arm. -/
theorem below (b : Prop) : NoMinOrder (Threads b) := by
  constructor
  rintro ⟨i, x⟩
  obtain ⟨y, hy⟩ := exists_lt x
  exact ⟨⟨i, y⟩, Sigma.mk_lt_mk_iff.mpr hy⟩

/-- Different arms cannot have a common predecessor. -/
theorem apart {x y : Threads b} (h : x.1 ≠ y.1) : Apart x y := by
  intro z hx hy
  exact h ((Sigma.le_def.mp hx).choose.symm.trans (Sigma.le_def.mp hy).choose)

/-- Separation beneath a pair of positions can be witnessed within one arm. -/
theorem separated (b : Prop) : SeparatedBelow (Threads b) := by
  rintro ⟨i, x⟩ ⟨j, y⟩ h
  by_cases he : i = j
  · subst j
    have hl : ¬ x ≤ y := fun he ↦ h (Sigma.mk_le_mk_iff.mpr he)
    obtain ⟨z, hz, hz'⟩ := exists_between (lt_of_not_ge hl)
    exact ⟨⟨i, z⟩, Sigma.mk_lt_mk_iff.mpr hz', fun h ↦ hz.not_ge (Sigma.mk_le_mk_iff.mp h)⟩
  obtain ⟨z, hz⟩ := exists_lt x
  exact ⟨⟨i, z⟩, Sigma.mk_lt_mk_iff.mpr hz, fun g ↦ he (Sigma.le_def.mp g).choose⟩

end Threads

/-- One or two simple arms, encoding whether b holds. -/
def arms (b : Prop) : Tooth where
  carrier := Threads b
  below := Threads.below b
  separated := Threads.separated b

/-- There is at least one arm. -/
theorem arms_nonempty (b : Prop) : Nonempty (arms b) :=
  ⟨(⟨⟨false, by simp⟩, 0⟩ : Threads b)⟩

/-- There is no branching inside the individual arms. -/
theorem arms_simple (b : Prop) : Simple (arms b) := by
  change ∀ x y : Threads b, ¬ x ≤ y → ¬ y ≤ x → Apart x y
  rintro ⟨i, x⟩ ⟨j, y⟩ hx hy
  apply Threads.apart
  intro he
  change i = j at he
  subst j
  exact (le_total x y).elim (fun hd ↦ hx (Sigma.mk_le_mk_iff.mpr hd))
    (fun hd ↦ hy (Sigma.mk_le_mk_iff.mpr hd))

/-- The two-direction test reads back the bit. -/
theorem arms_two (b : Prop) : Two (arms b) ↔ b := by
  change (∃ x y : Threads b, Apart x y) ↔ b
  constructor
  · rintro ⟨⟨i, x⟩, ⟨j, y⟩, h⟩
    by_contra hn
    have he : ∀ k : Fingers b, k.val = false := by
      intro k
      cases h : k.val
      · rfl
      exact (hn (k.property h)).elim
    obtain rfl := show i = j from Subtype.ext ((he i).trans (he j).symm)
    exact h ⟨i, min x y⟩ (Sigma.mk_le_mk_iff.mpr (min_le_left _ _))
      (Sigma.mk_le_mk_iff.mpr (min_le_right _ _))
  intro hb
  exact ⟨⟨⟨false, by simp⟩, 0⟩, ⟨⟨true, fun _ ↦ hb⟩, 0⟩,
    Threads.apart (fun e ↦ Bool.false_ne_true (congrArg Subtype.val e))⟩

/-- Place a given side order only at zero on a rational spine. -/
def center (T : Tooth) (q : ℚ) : Tooth where
  carrier := { _p : T // q = 0 }
  below := by
    constructor
    intro x
    obtain ⟨y, hy⟩ := exists_lt x.val
    exact ⟨⟨y, x.property⟩, hy⟩
  separated := by
    intro x y h
    obtain ⟨z, hz, hn⟩ := T.separated (i := x.val) (j := y.val) h
    exact ⟨⟨z, x.property⟩, hz, hn⟩

namespace center

variable {T : Tooth} {q : ℚ}

/-- No other site has side positions. -/
theorem eq_zero (x : center T q) : q = 0 :=
  (show { _p : T // q = 0 } from x).property

/-- Retrieve a position of the original side. -/
def val (x : center T q) : T := (show { _p : T // q = 0 } from x).val

/-- The position at zero associated to an original one. -/
def mk (x : T) : center T 0 := (⟨x, rfl⟩ : { _p : T // (0 : ℚ) = 0 })

/-- The side at zero contains exactly the original order. -/
def equiv (T : Tooth) : T.carrier ≃o (center T 0).carrier where
  toFun := mk
  invFun := val
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

/-- Cutting a side down to an empty order away from zero preserves simplicity. -/
theorem simple (h : Simple T) (q : ℚ) : Simple (center T q) := by
  intro x y hx hy z ha hb
  exact h (val x) (val y) hx hy (val z) ha hb

/-- The two-direction test at zero. -/
theorem two (T : Tooth) : Two (center T 0) ↔ Two T :=
  ⟨fun ⟨x, y, h⟩ ↦ ⟨val x, val y, fun z ↦ h (mk z)⟩,
    fun ⟨x, y, h⟩ ↦ ⟨mk x, mk y, fun z ↦ h (val z)⟩⟩

end center

/-- The side orders coding a row of bits at the successive zeroes
of a lexicographically ordered family of rational intervals. -/
def code {W : Type} (b : W → Prop) (i : W ×ₗ ℚ) : Tooth :=
  center (arms (b (ofLex i).1)) (ofLex i).2

/-- Site marked by the bit at w. -/
def mark {W : Type} (w : W) : W ×ₗ ℚ := toLex (w, 0)

namespace code

variable {W : Type} (b : W → Prop)

/-- Every bit has a marked site. -/
theorem marked (w : W) : Nonempty (code b (mark w)) :=
  ⟨center.mk (arms_nonempty (b w)).some⟩

/-- Only those sites are marked. -/
theorem support {i : W ×ₗ ℚ} (h : Nonempty (code b i)) : i = mark (ofLex i).1 := by
  have he : (ofLex i).2 = 0 := center.eq_zero h.some
  apply ofLex.injective
  exact Prod.ext rfl he

/-- All the sides are simple. -/
theorem simple (i : W ×ₗ ℚ) : Simple (code b i) := center.simple (arms_simple _) _

/-- The bit at w is recovered by testing for two directions. -/
theorem two (w : W) : Two (code b (mark w)) ↔ b w :=
  (center.two _).trans (arms_two _)

end code

end TopologyByExample.DendriteRays
