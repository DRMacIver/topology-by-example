/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Sampling
public import TopologyByExample.Theorems.PfaCharacter.Labels

/-!
# Deciding relations on lists of marked points

A relation is large at positive length when every smaller region has an option for the
first label leaving the remaining relation large. Countable sampling makes these options
available at all points of a common smaller region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

/-- Remainder of the list test after a prescribed first label. -/
def after (R : Set (List (Label X))) (y : Label X) : Set (List (Label X)) :=
  {l | y :: l ∈ R}

/-- Largeness of a relation on lists of a prescribed length in a region. -/
def Large (R : Set (List (Label X))) (n : ℕ) (B : Region X) : Prop :=
  match n with
  | 0 => [] ∈ R
  | n + 1 => ∀ E ≤ B, ∃ y : Label X, y.x ∈ E.val ∧
      ∃ Q ≤ E, Q ≤ y.future ∧ Large (after R y) n Q

/-- One first label with space for the remaining n terms. -/
def Available (R : Set (List (Label X))) (n : ℕ) (B : Region X) : Prop :=
  ∃ y : Label X, y.x ∈ B.val ∧ ∃ Q ≤ B, Q ≤ y.future ∧ Large (after R y) n Q

variable {R : Set (List (Label X))} {n : ℕ} {A B : Region X}

theorem Large.mono (h : Large R n A) (hle : B ≤ A) : Large R n B := by
  cases n with
  | zero => exact h
  | succ k => exact fun E he ↦ h E (he.trans hle)

theorem Available.mono (h : Available R n B) (hle : B ≤ A) : Available R n A := by
  obtain ⟨y, hy, Q, hq, hp⟩ := h
  exact ⟨y, (show B.val ⊆ A.val from hle) hy, Q, hq.trans hle, hp⟩

/-- One simultaneous choice for all subregions of B. -/
def Decided (R : Set (List (Label X))) (n : ℕ) (B : Region X) (S : Set (Label X)) : Prop :=
  Available R n B → Large R (n + 1) B ∧ B.val ⊆ closure (Label.x '' S) ∧
    ∀ y ∈ S, B ≤ y.future ∧ Large (after R y) n B

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

theorem decide (A : Region X) (R : Set (List (Label X))) (n : ℕ) :
    ∃ B ≤ A, ∃ S : Set (Label X), S.Countable ∧ Decided R n B S := by
  by_cases h : Large R (n + 1) A
  · obtain ⟨B, hb, S, hs, hc, hh⟩ := countable_sample A Label.x
      (fun y Q ↦ Q ≤ y.future ∧ Large (after R y) n Q)
      (fun _ _ _ hle hy ↦ ⟨hle.trans hy.1, hy.2.mono hle⟩) h
    exact ⟨B, hb, S, hs, fun _ ↦ ⟨h.mono hb, hc, hh⟩⟩
  have ht : ¬∀ B ≤ A, Available R n B := h
  push Not at ht
  obtain ⟨B, hb, hn⟩ := ht
  exact ⟨B, hb, ∅, countable_empty, fun ha ↦ (hn ha).elim⟩

end TopologyByExample.PfaCharacter
