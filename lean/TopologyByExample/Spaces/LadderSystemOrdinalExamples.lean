/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemReflection
public import TopologyByExample.Spaces.LadderSystemPseudonormal
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Ladder spaces on the first two uncountable cardinals

On the first uncountable ordinal use every possible limit tip.
On the second, use a stationary set obtained by thinning a square
sequence. In both cases there are disjoint tails below each bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Cardinal Order DowkerAlephTwo SquareSequence

theorem cofinal_card {Γ : Type} [LinearOrder Γ] {S : Set Γ} {κ : Cardinal}
    (hs : IsStationary S) (hγ : #Γ = κ) (hc : Order.cof Γ = κ) : #S = κ :=
  le_antisymm ((mk_set_le _).trans_eq hγ) (hc.symm.trans_le (Order.cof_le hs.isCofinal))

/-- All countable limit tips. -/
abbrev FirstTips : Type := limits Omega1

/-- Cofinal sequences at all countable limit tips. -/
def firstLadders : Ladders (limits Omega1) := chooseLadders Subset.rfl

theorem first_size : #FirstTips = ℵ₁ :=
  cofinal_card first_limits_stationary mk_omega1
    ((Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord)

theorem first_size_plain : #FirstTips = ℵ₁ ∧ #(Omega1 × Unit) = ℵ₁ :=
  ⟨first_size, by rw [mk_prod, lift_id, lift_id, mk_omega1, mk_unit, mul_one]⟩

theorem first_size_ranked : #FirstTips = ℵ₁ ∧ #(Omega1 × ℕ) = ℵ₁ :=
  ⟨first_size, by rw [mk_prod, lift_id, lift_id, mk_omega1, mk_nat,
    mul_aleph0_eq (aleph0_le_aleph 1)]⟩

theorem first_unseparated {T : Type} (tag : ℕ → T) :
    ¬(firstLadders.system tag).Separated univ :=
  fun h ↦ first_not_pointCountable firstLadders tag
    ((firstLadders.system tag).pointCountable_iff.mpr
      ((firstLadders.system tag).metrizable_iff.mpr h))

theorem first_screens {T : Type} (tag : ℕ → T) :
    ∀ B : Set FirstTips, B.Countable → (firstLadders.system tag).Screens B := by
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  exact (firstLadders.system tag).pseudonormal_iff.mp
    ((firstLadders.separatesInitial_of_countable tag countable_Iio_omega1).pseudonormal
      (aleph0_lt_aleph_one.trans_eq hc.symm))

variable (h : SquareOmegaOne)

/-- The stationary set of tips furnished by a square sequence. -/
def chosenSet : Set Omega2 := (square_ladders h).choose

/-- The tips of the ranked example at the second uncountable cardinal. -/
abbrev SecondTips : Type := chosenSet h

/-- Choose cofinal sequences at the stationary set of tips. -/
def secondLadders : Ladders (chosenSet h) :=
  chooseLadders (square_ladders h).choose_spec.1

theorem second_initial : (secondLadders h).SeparatesInitial id :=
  (square_ladders h).choose_spec.2.2 _ ℕ id

theorem second_stationary : IsStationary (chosenSet h) :=
  (square_ladders h).choose_spec.2.1

theorem second_size : #(SecondTips h) = aleph 2 ∧ #(Omega2 × ℕ) = aleph 2 := by
  have he : succ (ℵ₁ : Cardinal) = aleph 2 := by
    rw [succ_aleph, one_add_one_eq_two]
  rw [← he]
  exact ⟨cofinal_card (second_stationary h) mk_omega2 cof_omega2,
    by rw [mk_prod, lift_id, lift_id, mk_omega2, mk_nat, mul_aleph0_eq
      (aleph0_lt_aleph_one.trans (lt_succ _)).le]⟩

theorem second_unseparated : ¬ ((secondLadders h).system id).Separated univ :=
  (secondLadders h).not_separated id aleph0_lt_cof_omega2 (second_stationary h)

theorem second_small : ((secondLadders h).system id).SmallCuts ℵ₁ :=
  (second_initial h).smallCuts (by rw [cof_omega2]; exact lt_succ _)

theorem second_screens :
    ∀ B : Set (SecondTips h), B.Countable → ((secondLadders h).system id).Screens B :=
  ((secondLadders h).system id).pseudonormal_iff.mp
    ((second_initial h).pseudonormal aleph0_lt_cof_omega2)

end TopologyByExample.LadderSystems
