/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointBasic

/-!
# Infinite plays as unions of increasing histories

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} {p : ℕ → X}

@[simp] theorem initial_length (p : ℕ → X) (n : ℕ) : (initial p n).length = n := by
  simp [initial]

@[simp] theorem initial_get (p : ℕ → X) (n i : ℕ) (hi : i < (initial p n).length) :
    (initial p n)[i] = p i := by simp [initial]

theorem initial_eq {h : List X} (he : ∀ i (hi : i < h.length), h[i] = p i)
    {n : ℕ} (hn : n ≤ h.length) : initial p n = h.take n := by
  apply List.ext_getElem
  · simp [min_eq_left hn]
  intro i hi hj
  rw [initial_get, List.getElem_take, he]

theorem prefix_limit (H : ℕ → List X) (hp : ∀ n, H n <+: H (n + 1))
    (hl : ∀ n, n ≤ (H n).length) :
    ∃ p : ℕ → X, ∀ n i (hi : i < (H n).length), (H n)[i] = p i := by
  refine ⟨fun i ↦ (H (i + 1))[i]'(hl _), ?_⟩
  have hmono (i j : ℕ) (h : i ≤ j) : H i <+: H j := by
    induction j, h using Nat.le_induction with
    | base => exact List.prefix_refl _
    | succ j _ ih => exact ih.trans (hp j)
  intro n i hi
  exact ((hmono n _ (le_max_left n (i + 1))).getElem hi).trans
    ((hmono (i + 1) _ (le_max_right n (i + 1))).getElem (hl _)).symm

namespace Strategy

variable [TopologicalSpace X] {s : Strategy X}

theorem initial_reply (s : Strategy X) (p : ℕ → X) (i : ℕ) :
    s.reply (initial p i) = s.response i ((initial p i).drop (i - s.depth)) := by
  simp [reply, recent]

theorem union_play (H : ℕ → List X) (hp : ∀ n, H n <+: H (n + 1))
    (hl : ∀ n, n ≤ (H n).length) (hlegal : ∀ n, s.Legal (H n)) :
    ∃ p : ℕ → X, s.Plays p ∧ ∀ n i (hi : i < (H n).length), (H n)[i] = p i := by
  obtain ⟨p, he⟩ := prefix_limit H hp hl
  refine ⟨p, ?_, he⟩
  intro n i hi hx
  have hn : n < (H (n + 1)).length := hl _
  apply hlegal (n + 1) n hn
  rw [he]
  refine mem_iUnion₂.mpr ⟨i, by simp [hi, hn.le], ?_⟩
  rw [List.take_take, min_eq_left hi, ← initial_eq (he _) (hi.trans hn.le), initial_reply]
  exact hx

end Strategy

end TopologyByExample.CompactPoint
