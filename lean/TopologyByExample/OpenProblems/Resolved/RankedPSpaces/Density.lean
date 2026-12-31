/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Tree

/-!
# Every uncountable set contains nodes on both sides

Suppose no node is contained in the target set. Retain countably many
children of each node covering the target there modulo a countable exception.
Choose a target point outside all exceptions in this countable subtree. The
least index of the chosen point among its nodes decreases at the next level,
a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

variable {F : Node → Set Node} (hF : ∀ p, Splits p (F p))

include hF

theorem dense_nodes {A : Set I} (ha : ¬A.Countable) :
    ∃ n, ∃ p ∈ level F n, range p ⊆ A := by
  classical
  by_contra! hn
  have prune (p : Node) : ∃ S ⊆ F p, S.Countable ∧
      ∀ n, p ∈ level F n → ((A ∩ range p) \ ⋃ q ∈ S, range q).Countable := by
    by_cases hp : ∃ n, p ∈ level F n
    · obtain ⟨n, hp⟩ := hp
      rcases (hF p).decide A with ⟨q, hq, hs⟩ | ⟨S, hs, hc, he⟩
      · exact (hn (n + 1) q ⟨p, hp, hq⟩ hs).elim
      · exact ⟨S, hs, hc, fun _ _ ↦ he⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun n h ↦ (hp ⟨n, h⟩).elim⟩
  choose S hs hc he using prune
  have incl (n) : level S n ⊆ level F n := by
    induction n with
    | zero => exact Subset.rfl
    | succ n ih =>
      rintro _ ⟨p, hp, hq⟩
      exact ⟨p, ih hp, hs _ hq⟩
  have small (n) : (level S n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih =>
      have hh : (⋃ p ∈ level S n, S p).Countable := ih.biUnion fun p _ ↦ hc p
      refine hh.mono ?_
      rintro _ ⟨p, hp, hq⟩
      exact mem_iUnion₂.mpr ⟨p, hp, hq⟩
  let K := ⋃ n, level S n
  let E (p : Node) := (A ∩ range p) \ ⋃ q ∈ S p, range q
  have hK : K.Countable := countable_iUnion small
  have hE : (⋃ p ∈ K, E p).Countable := by
    refine hK.biUnion fun p hp ↦ ?_
    obtain ⟨n, hp⟩ := mem_iUnion.mp hp
    exact he p n (incl _ hp)
  obtain ⟨x, hx, hx'⟩ := not_subset.mp (show ¬A ⊆ ⋃ p ∈ K, E p from fun h ↦ ha (hE.mono h))
  let R : Set I := {i | ∃ p ∈ K, p i = x}
  have hr : x ∈ R := ⟨root, mem_iUnion.mpr ⟨0, rfl⟩, rfl⟩
  obtain ⟨i, ⟨p, hp, hi⟩, hmin⟩ := wellFounded_lt.has_min R ⟨x, hr⟩
  have hex : x ∈ ⋃ q ∈ S p, range q := by
    by_contra hh
    exact hx' (mem_iUnion₂.mpr ⟨p, hp, ⟨hx, ⟨i, hi⟩⟩, hh⟩)
  obtain ⟨q, hq, j, hj⟩ := mem_iUnion₂.mp hex
  obtain ⟨n, hn⟩ := mem_iUnion.mp hp
  have hq' : q ∈ K := mem_iUnion.mpr ⟨n + 1, p, hn, hq⟩
  exact hmin j ⟨q, hq', hj⟩ (((hF p).below q (hs _ hq)).drop (hj.trans hi.symm))

theorem dense_side {k : ℕ} (hk : k < 2) {A : Set I} (ha : ¬A.Countable) :
    ∃ p ∈ side F k, range p ⊆ A := by
  obtain ⟨n, p, hp, hs⟩ := dense_nodes hF ha
  by_cases hn : n % 2 = k
  · exact ⟨p, ⟨n, hp, hn⟩, hs⟩
  obtain ⟨q, hq⟩ := child hF p
  exact ⟨q, ⟨n + 1, ⟨p, hp, hq⟩, by omega⟩, ((hF p).below q hq).sub.trans hs⟩

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
