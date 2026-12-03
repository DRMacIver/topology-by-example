/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ClubGuessingStar
public import Mathlib.Topology.Bases

/-!
# The rigid ordinal neighbourhoods in Good's construction

At a limit ordinal, retain the ladder points on the preceding finite level.
Each retained point contributes one already constructed neighbourhood, trimmed
above the preceding ladder point. Tails of these pieces, together with the new
point, form its neighbourhood basis. The construction uses well-founded
recursion on the actual ordinal, so all the sets are explicitly constructed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (level : OmegaOne → ℕ)

/-- The first neighbourhood contained above a specified ordinal, if one exists. -/
def trimIndex (B : ℕ → Set OmegaOne) (b : OmegaOne) : ℕ := by
  classical
  exact if h : ∃ k, B k ⊆ Ioi b then Nat.find h else 0

/-- Trimming succeeds whenever the neighbourhood family refines the order topology. -/
theorem trimIndex_spec {B : ℕ → Set OmegaOne} {b : OmegaOne}
    (h : ∃ k, B k ⊆ Ioi b) : B (trimIndex B b) ⊆ Ioi b := by
  classical
  simpa only [trimIndex, dite_eq_left h] using Nat.find_spec h

/-- The recursion step: successive compact pieces occupy separate ordinal intervals. -/
def baseStep (a : OmegaOne) (old : ∀ b, b < a → ℕ → Set OmegaOne) (k : ℕ) :
    Set OmegaOne := by
  classical
  exact if ha : IsSuccLimit a then
    insert a (⋃ j ≥ k, ⋃ (_ : level ((G.ladder ⟨a, ha⟩).point (j + 1)) + 1 = level a),
      old _ ((G.ladder ⟨a, ha⟩).below (j + 1))
        (trimIndex (old _ ((G.ladder ⟨a, ha⟩).below (j + 1)))
          ((G.ladder ⟨a, ha⟩).point j)))
  else {a}

/-- The actual recursively constructed basic neighbourhoods. -/
def basic : OmegaOne → ℕ → Set OmegaOne :=
  wellFounded_lt.fix (baseStep G level)

/-- Unfolding one step of the ordinal recursion. -/
theorem basic_eq (a : OmegaOne) :
    basic G level a = baseStep G level a (fun b _ ↦ basic G level b) := by
  exact wellFounded_lt.fix_eq _ a

/-- The compact piece attached at one position of a limit ladder. -/
def piece (a : LimitStage) (j : ℕ) : Set OmegaOne :=
  basic G level ((G.ladder a).point (j + 1))
    (trimIndex (basic G level ((G.ladder a).point (j + 1))) ((G.ladder a).point j))

/-- The basic neighbourhood at a limit stage is a tail of the retained pieces. -/
theorem basic_limit (a : LimitStage) (k : ℕ) :
    basic G level a k = insert a.val (⋃ j ≥ k,
      ⋃ (_ : level ((G.ladder a).point (j + 1)) + 1 = level a), piece G level a j) := by
  classical
  rw [basic_eq]
  simp only [baseStep, dite_eq_left a.property, piece]

/-- Membership in a limit-stage basic set. -/
theorem mem_basic_limit_iff (a : LimitStage) (k : ℕ) (x : OmegaOne) :
    x ∈ basic G level a k ↔ x = a.val ∨ ∃ j, k ≤ j ∧
      level ((G.ladder a).point (j + 1)) + 1 = level a ∧ x ∈ piece G level a j := by
  rw [basic_limit]
  simp only [mem_insert_iff, mem_iUnion, exists_prop]

/-- Nonlimit ordinals are isolated by the construction. -/
theorem basic_nonlimit {a : OmegaOne} (ha : ¬IsSuccLimit a) (k : ℕ) :
    basic G level a k = {a} := by
  rw [basic_eq]
  simp only [baseStep, dite_eq_right ha]

/-- Every basic neighbourhood contains its centre. -/
theorem mem_basic (a : OmegaOne) (k : ℕ) : a ∈ basic G level a k := by
  by_cases ha : IsSuccLimit a
  · rw [basic_limit G level ⟨a, ha⟩]
    exact mem_insert _ _
  · rw [basic_nonlimit G level ha]
    exact mem_singleton a

/-- Increasing the tail index shrinks a basic neighbourhood. -/
theorem basic_antitone (a : OmegaOne) : Antitone (basic G level a) := by
  intro k m hkm
  by_cases ha : IsSuccLimit a
  · rw [basic_limit G level ⟨a, ha⟩, basic_limit G level ⟨a, ha⟩]
    refine insert_subset_insert ?_
    intro x hx
    simp only [mem_iUnion] at hx
    obtain ⟨j, hj, hlev, hx⟩ := hx
    exact mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hkm.trans hj,
      mem_iUnion.2 ⟨hlev, hx⟩⟩⟩
  · simp only [basic_nonlimit G level ha, subset_refl]

/-- Basic sets stay below their centre, never increase level, and shrink above
any earlier ordinal. -/
theorem basic_support_and_shrink (a : OmegaOne) :
    (∀ k x, x ∈ basic G level a k → x ≤ a ∧ level x ≤ level a) ∧
      ∀ b < a, ∃ k, basic G level a k ⊆ Ioi b := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    by_cases ha : IsSuccLimit a
    · let aa : LimitStage := ⟨a, ha⟩
      have hp (j : ℕ) : piece G level aa j ⊆ Ioi ((G.ladder aa).point j) := by
        exact trimIndex_spec ((ih _ ((G.ladder aa).below (j + 1))).2 _
          ((G.ladder aa).strictMono (Nat.lt_succ_self j)))
      constructor
      · intro k x hx
        rw [basic_limit G level aa] at hx
        rcases hx with rfl | hx
        · exact ⟨le_rfl, le_rfl⟩
        · simp only [mem_iUnion] at hx
          obtain ⟨j, _, hlev, hx⟩ := hx
          have hx' := (ih _ ((G.ladder aa).below (j + 1))).1 _ x hx
          exact ⟨hx'.1.trans ((G.ladder aa).below (j + 1)).le,
            hx'.2.trans (hlev ▸ Nat.le_succ _)⟩
      · intro b hb
        obtain ⟨k, hk⟩ := (G.ladder aa).cofinal b hb
        refine ⟨k, ?_⟩
        intro x hx
        rw [basic_limit G level aa] at hx
        rcases hx with rfl | hx
        · exact hb
        · simp only [mem_iUnion] at hx
          obtain ⟨j, hj, _, hx⟩ := hx
          exact hk.trans_le ((G.ladder aa).strictMono.monotone hj) |>.trans (hp j hx)
    · constructor
      · intro k x hx
        rw [basic_nonlimit G level ha] at hx
        rcases hx with rfl
        exact ⟨le_rfl, le_rfl⟩
      · intro b hb
        exact ⟨0, by simpa only [basic_nonlimit G level ha, singleton_subset_iff, mem_Ioi]⟩

/-- A basic set lies at or below its centre. -/
theorem basic_le {a x : OmegaOne} {k : ℕ} (hx : x ∈ basic G level a k) : x ≤ a :=
  ((basic_support_and_shrink G level a).1 k x hx).1

/-- The finite level does not increase inside a basic set. -/
theorem basic_level_le {a x : OmegaOne} {k : ℕ} (hx : x ∈ basic G level a k) :
    level x ≤ level a := ((basic_support_and_shrink G level a).1 k x hx).2

/-- Away from its centre, a basic neighbourhood strictly lowers the finite level. -/
theorem eq_or_level_lt_of_mem_basic {a x : OmegaOne} {k : ℕ}
    (hx : x ∈ basic G level a k) : x = a ∨ level x < level a := by
  by_cases ha : IsSuccLimit a
  · rcases (mem_basic_limit_iff G level ⟨a, ha⟩ k x).1 hx with h | ⟨j, _, hlev, hx⟩
    · exact Or.inl h
    · right
      have hh := basic_level_le G level hx
      exact hlev ▸ Nat.lt_succ_of_le hh
  · rw [basic_nonlimit G level ha] at hx
    exact Or.inl hx

/-- Basic neighbourhoods refine left-hand order intervals. -/
theorem basic_shrink {a b : OmegaOne} (hb : b < a) :
    ∃ k, basic G level a k ⊆ Ioi b := (basic_support_and_shrink G level a).2 b hb

/-- Every point of a basic set has a basic neighbourhood contained in it. -/
theorem basic_refine (a : OmegaOne) :
    ∀ k x, x ∈ basic G level a k → ∃ m, basic G level x m ⊆ basic G level a k := by
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    intro k x hx
    by_cases ha : IsSuccLimit a
    · rw [basic_limit G level ⟨a, ha⟩] at hx
      rcases hx with rfl | hx
      · exact ⟨k, Subset.rfl⟩
      · simp only [mem_iUnion] at hx
        obtain ⟨j, hj, hlev, hx⟩ := hx
        obtain ⟨m, hm⟩ := ih _ ((G.ladder ⟨a, ha⟩).below (j + 1)) _ x hx
        refine ⟨m, ?_⟩
        intro y hy
        rw [basic_limit G level ⟨a, ha⟩]
        exact Or.inr (mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hj,
          mem_iUnion.2 ⟨hlev, hm hy⟩⟩⟩)
    · rw [basic_nonlimit G level ha] at hx
      rcases hx with rfl
      exact ⟨k, Subset.rfl⟩

end TopologyByExample.GoodDowker
