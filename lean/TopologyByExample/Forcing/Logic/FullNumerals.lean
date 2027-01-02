/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FullSets
public import TopologyByExample.Forcing.Logic.Notation

/-!
# Numerals in a full membership structure

Fullness provides the range of the external iteration, hence
the least inductive set. Accessibility is needed only for the
numerals, even in a universe containing non-well-founded sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


namespace Full

variable (V : MembershipModel.{u + 1}) [Full V]

/-- The von Neumann numeral for an external natural number. -/
def numeral : Nat → V.Domain := Nat.rec (empty V) (fun _ => succ V)

/-- The set of all numerals. -/
def omega : V.Domain := range V (fun i : ULift.{u} Nat => numeral V i.down)

theorem numeral_zero : V.IsZero (numeral V 0) := fun _ => not_mem_empty _

theorem numeral_next (n : Nat) : V.Next (numeral V n) (numeral V (n+1)) :=
  fun z => mem_succ _ z

variable {V}

theorem mem_omega {x : V.Domain} : x ∈ omega V ↔ ∃ i, numeral V i = x := by
  refine (mem_range (fun i : ULift.{u} Nat => numeral V i.down) _).trans ?_
  exact ⟨fun ⟨i, h⟩ => ⟨i.down, h⟩, fun ⟨i, h⟩ => ⟨⟨i⟩, h⟩⟩

theorem numeral_mem (n : Nat) : numeral V n ∈ omega V := mem_omega.mpr ⟨n, rfl⟩

theorem naturals (V : MembershipModel.{u + 1}) [Full V] : V.Naturals (omega V) where
  zero := ⟨_, numeral_mem 0, numeral_zero V⟩
  step _ hx := by
    obtain ⟨n, rfl⟩ := mem_omega.mp hx
    exact ⟨_, numeral_mem _, numeral_next V n⟩
  least _ ha _ hx := by
    obtain ⟨n, rfl⟩ := mem_omega.mp hx
    clear hx
    induction n with
    | zero => exact ha.mem_zero (numeral_zero V)
    | succ n ih => exact ha.mem_next ih (numeral_next V n)

theorem mem_numeral {x : V.Domain} {n : Nat} :
    x ∈ numeral V n ↔ ∃ i, i < n ∧ numeral V i = x := by
  induction n with
  | zero => exact ⟨fun h => (numeral_zero V _ h).elim, fun ⟨_, h, _⟩ => by omega⟩
  | succ n ih =>
    refine (numeral_next V n x).trans ?_
    change (x = numeral V n ∨ x ∈ numeral V n) ↔ _
    rw [ih]
    constructor
    · rintro (rfl | ⟨i, hi, rfl⟩)
      · exact ⟨n, by omega, rfl⟩
      exact ⟨i, by omega, rfl⟩
    rintro ⟨i, hi, rfl⟩
    by_cases e : i = n
    · exact .inl (e ▸ rfl)
    exact .inr ⟨i, by omega, rfl⟩

theorem numeral_acc (V : MembershipModel.{u + 1}) [Full V] (n : Nat) :
    Acc V.mem (numeral V n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    refine Acc.intro _ fun _ h => ?_
    obtain ⟨i, hi, rfl⟩ := mem_numeral.mp h
    exact ih i hi

theorem numeral_injective {i j : Nat} (he : numeral V i = numeral V j) : i = j := by
  have aux {x : V.Domain} (ha : Acc V.mem x) : x ∉ x := by
    induction ha with
    | intro x _ ih => exact fun e => ih x e e
  have h (n : Nat) := aux (numeral_acc V n)
  rcases Nat.lt_trichotomy i j with e | e | e
  · exact (h j (mem_numeral.mpr ⟨i, e, he⟩)).elim
  · exact e
  exact (h i (mem_numeral.mpr ⟨j, e, he.symm⟩)).elim

theorem numeral_lt {i j : Nat} : numeral V i ∈ numeral V j ↔ i < j := by
  rw [mem_numeral]
  exact ⟨fun ⟨_, hi, he⟩ => numeral_injective he ▸ hi, fun h => ⟨_, h, rfl⟩⟩

end Full

end TopologyByExample.Forcing.MembershipModel
