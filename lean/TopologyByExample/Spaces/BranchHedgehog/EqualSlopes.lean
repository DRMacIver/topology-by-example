/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.SmallHeights
public import TopologyByExample.Spaces.BranchHedgehog.BinaryExits

/-!
# A Cantor family of branches with the same height readings

The codes of nonbinary words are never read along binary
branches. Use some of these positions for the digits of a
Cantor parameter and another for a fixed marker. Leave all
other digits zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Binary

/-- A position reserved by a word which is never a binary prefix. -/
def reserved (k : ℕ) := number [3, k]

theorem reserved_injective : Injective reserved := by
  intro a b h
  simpa using congrArg List.getLast? (number_injective h)

/-- The reserved position whose digit is always one. -/
def marker := reserved 0

/-- Put the digit one in front of a binary sequence. -/
def marked (r : Code) : Code
  | 0 => true
  | k + 1 => r k

/-- Write a marked binary sequence at the reserved positions, with zeros elsewhere. -/
def encode (r : Code) : Code := extend reserved (marked r) (fun _ ↦ false)

theorem at_reserved (r : Code) (k : ℕ) : encode r (reserved k) = marked r k :=
  reserved_injective.extend_apply _ _ _

theorem encoded_injective : Injective encode := by
  intro r s he
  funext k
  exact (at_reserved r (k+1)).symm.trans
    ((congrFun he (reserved (k+1))).trans (at_reserved s (k+1)))

theorem encoded_continuous : Continuous encode := by
  apply continuous_pi
  intro n
  by_cases hn : n ∈ range reserved
  · obtain ⟨k, rfl⟩ := hn
    cases k with
    | zero => exact continuous_const.congr fun r ↦ (at_reserved r 0).symm
    | succ k => exact (continuous_apply k).congr fun r ↦ (at_reserved r (k + 1)).symm
  refine (continuous_const (y := false)).congr fun r ↦ ?_
  exact (extend_apply' (marked r) (fun _ ↦ false) n hn).symm

/-- The binary branch encoding a point of the Cantor space. -/
def parameter (r : Code) : Branch := digits (encode r)

/-- The branch all of whose digits are zero. -/
def zeroBranch : Branch := fun _ ↦ 0

theorem marker_bit (r) : parameter r marker = 1 := by
  simp [parameter, digits, marker, at_reserved, marked]

theorem not_reserved (r : Code) (n : ℕ) :
    number (cut (digits r) n) ∉ range reserved := by
  rintro ⟨k, he⟩
  have he' : [3, k] = cut (digits r) n := number_injective he
  have hn : 2 = n := by simpa using congrArg List.length he'
  subst n
  cases h : r 0 <;> simp [cut, digits, h] at he'

theorem full_parameter (r) : Full (parameter r) := by
  intro n t
  rw [watch_arm, along_on _ (mem_range_self _)]
  have he : reading (parameter r) (cut (parameter r) n) = 0 := by
    unfold reading
    change (encode r _).toNat = 0
    have h : number (cut (parameter r) n) ∉ range reserved := not_reserved (encode r) n
    rw [encode, extend_apply' _ _ _ h]
    rfl
  simp [he, slope, max_eq_right t.property.1]

theorem full_zero : Full zeroBranch := by
  intro n t
  rw [watch_arm, along_on _ (mem_range_self _)]
  simp [reading, zeroBranch, slope, max_eq_right t.property.1]

end Binary

end TopologyByExample.BranchHedgehog
