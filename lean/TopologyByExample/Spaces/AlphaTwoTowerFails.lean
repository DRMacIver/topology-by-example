/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTowerTests
import all TopologyByExample.Theorems.FirstHitAlpha
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A sparse set of supports defeats disjoint-row amalgamation

In a row almost contained in a proposed amalgam all sufficiently late
first-hit functions must occur. Choose the thresholds so that the next
threshold exceeds that bound. A support missing infinitely many of the
intervening intervals witnesses failure of pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha.TowerGroup

open GammaPair OpenProblems.Solutions.OkunevProduct

variable {B : Set Bits}

/-- The support conditions on the subspace of Cantor space. -/
@[expose] def Sparse (B : Set Bits) : Prop :=
  (∀ s : Set ℕ, s.Finite → ∃ b : B, FirstHit.support (code B) b = s) ∧
    ∀ a : ℕ → ℕ, StrictMono a → ∃ x : B, (FirstHit.support (code B) x).Infinite ∧
      {i | ∀ k ∈ FirstHit.support (code B) x, ¬ (a i < k ∧ k < a (i + 1))}.Infinite

private theorem bound (hs : Sparse B) (A : Set (Hgrp B)) (n : ℕ) :
    ∃ b : ℕ, (row B n \ A).Finite → ∀ m > b, test B n m ∈ A := by
  by_cases h : (row B n \ A).Finite
  · have hi : Injective (test B n) := fun _ _ he ↦ target hs.1 he
    obtain ⟨b, hb⟩ := (h.preimage hi.injOn).bddAbove
    refine ⟨max n b, fun _ m hm ↦ ?_⟩
    by_contra hn
    exact (not_le_of_gt ((max_lt_iff.mp hm).2)) (hb (a := m)
      ⟨⟨m, (max_lt_iff.mp hm).1, rfl⟩, hn⟩)
  exact ⟨0, fun hh ↦ (h hh).elim⟩

/-- The Boolean first-hit tests give a countable family of disjoint
rows converging to zero with no disjoint-row amalgam. -/
theorem not_half (hs : Sparse B) : ¬Space .half (Hgrp B) := by
  intro h
  have hr (n : ℕ) : (row B n).Countable ∧ (row B n).Infinite ∧
      Converges 0 (row B n) :=
    ⟨(to_countable _).image _, infinite hs.1 n, converges B n⟩
  obtain ⟨A, -, -, -, hconv, hcap⟩ :=
    h.out 0 (row B) hr (fun _ ↦ disjoint hs.1)
  choose b hb using bound hs A
  change {n | (row B n \ A).Finite}.Infinite at hcap
  obtain ⟨a, ha, hthin⟩ := FirstHit.thin hcap b
  obtain ⟨x, hx, hi⟩ := hs.2 a ha
  choose m hm hhit using fun i ↦ FirstHit.next_hit (code B) hx (a i)
  let f i := test B (a i) (m i)
  have hf : Injective f := fun i j e ↦ ha.injective (distinguish hs.1 (hm i) (hm j) e)
  let U := {g : Hgrp B | g.val x = 0}
  have hu : U ∈ 𝓝 (0 : Hgrp B) :=
    ((isOpen_discrete {0}).preimage ((continuous_apply x).comp continuous_subtypeVal)).mem_nhds rfl
  refine (hi.image hf.injOn) ((hconv U hu).subset ?_)
  rintro _ ⟨i, hi, rfl⟩
  have he := (FirstHit.mem_event _).mp (hhit i)
  refine ⟨hb (a i) (hthin i).1 (m i) ((hthin i).2.trans_le ?_), ?_⟩
  · exact le_of_not_gt fun h ↦ hi _ he.1 ⟨hm i, h⟩
  exact fun h ↦ one_ne_zero ((hit (hhit i)).symm.trans h)

end TopologyByExample.Alpha.TowerGroup
