/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import TopologyByExample.Theorems.GameDuality
import TopologyByExample.Theorems.GameProtection
import TopologyByExample.Theorems.GameReserve
public import TopologyByExample.Theorems.GameTopology
import TopologyByExample.Theorems.GameTree

/-!
# A countable Hausdorff space with a neutral point-picking game

Use the finite binary words. Start from a Hausdorff basis whose members
contain arbitrarily high whole levels. Add the complements of selected
branches as open sets. An uncountable selection defeats OPEN because a
single selected branch can meet every move of a given strategy.

To defeat POINT we arrange that every tree of dense response sets admits
a dense play. At each stage of a recursion of length continuum, fewer than
continuum many branches have been selected. This lets us find the play by
the finite exception argument in GameTree. Keeping countably many paths
out of the selection protects that play at all later stages.

## Main statement

* `TopologyByExample.BranchGame.exists_neutral_space`: in ZFC there is a nonempty Hausdorff space in
  which neither player has a winning strategy in the point-picking game.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal

namespace TopologyByExample.BranchGame

private theorem select_branches (U : ℕ → Set Word) :
    ∃ B : Set BranchGame.Path, #B = 𝔠 ∧ ∀ D : List Word → Set Word,
      (∀ s, Hit U B (D s)) → ∃ x : ℕ → Word,
        (∀ n, x n ∈ D (List.ofFn fun i : Fin n ↦ x i.val)) ∧ Hit U B (range x) := by
  apply reserve path_card strategies_card
  intro D R hr
  by_cases h : ∀ s, Hit U R (D s)
  · obtain ⟨x, hx, hd⟩ := select_play hr h
    obtain ⟨T, ht, hrt, hp⟩ := protect hd
    exact ⟨T, ht, hrt, fun B _ hb _ ↦ ⟨x, hx, hp B hb⟩⟩
  refine ⟨∅, countable_empty, disjoint_empty _, fun B hB _ hd ↦ ?_⟩
  exact (h fun s i F hf n ↦ hd s i F (hf.trans hB) n).elim

/-- In ZFC there is a nonempty Hausdorff space in which neither player has a winning strategy in
the point-picking game: OPEN cannot force the chosen points to be dense, and POINT cannot force them
not to be dense. -/
public theorem exists_neutral_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧
      (¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
        (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
        ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x)) ∧
      ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
        (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
        ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
          ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val))) := by
  obtain ⟨U, hu⟩ := topology
  obtain ⟨B, hb, hsel⟩ := select_branches U
  obtain ⟨t, ht, hd, ho⟩ := hu B (fun hc ↦ aleph0_lt_continuum.not_ge (hb ▸ hc.le_aleph0))
  have : Nonempty Word := ⟨initialWord (fun _ ↦ false) 0⟩
  refine ⟨Word, t, this, ht, no_open ho, no_point ?_⟩
  intro D hD
  obtain ⟨x, hx, hx'⟩ := hsel D fun s ↦ (hd _).mp (hD s)
  exact ⟨x, hx, (hd _).mpr hx'⟩

end TopologyByExample.BranchGame
