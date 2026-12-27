/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointEscape
public import TopologyByExample.Theorems.CompactPointMemory

/-!
# A common block of fillers after histories with the same code

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

namespace Strategy

variable {X : Type} [TopologicalSpace X] (s : Strategy X) {f : ℕ → X}

theorem fill (hf : Escapes f) (g : List X) (n : ℕ) :
    ∃ u : List ℕ, u.length = n ∧ ∃ K : Set X, IsCompact K ∧
      ∀ h, s.Same f h g → s.Legal h → s.Legal (h ++ u.map f) ∧
        s.spent (h ++ u.map f) ⊆ s.spent h ∪ K := by
  induction n generalizing g with
  | zero =>
    exact ⟨[], rfl, ∅, isCompact_empty, fun h _ hl ↦ by simp [hl]⟩
  | succ n ih =>
    obtain ⟨i, hi⟩ := hf.avoids (s.spent_compact g)
    obtain ⟨u, hu, K, hk, hd⟩ := ih (g ++ [f i])
    refine ⟨i :: u, by simp [hu], s.reply (g ++ [f i]) ∪ K, (s.compact _ _).union hk, ?_⟩
    intro h he hl
    have hi' : f i ∉ s.spent h := by
      change i ∉ f ⁻¹' s.spent h
      rw [he.banned]
      exact hi
    have ht := hd (h ++ [f i]) (he.append _) (s.legal_append hl hi')
    rw [s.spent_append h, he.reply_append, union_assoc] at ht
    simpa only [List.map_cons, List.append_assoc, List.singleton_append] using ht

/-- The responses after y and a full block of fillers are bounded
by a compact set depending only on y and a representative history. -/
theorem block (hf : Escapes f) (g : List X) (y : X) :
    ∃ K : Set X, IsCompact K ∧ ∀ h, s.Same f h g → s.Legal h → y ∉ s.spent h →
      ∃ l : List X, s.Ready f l ∧ s.Legal l ∧ h ++ [y] <+: l ∧
        s.spent l ⊆ s.spent h ∪ K := by
  obtain ⟨u, hu, K, hk, hd⟩ := s.fill hf (g ++ [y]) s.depth
  refine ⟨s.reply (g ++ [y]) ∪ K, (s.compact _ _).union hk, ?_⟩
  intro h he hl hy
  obtain ⟨hl', hs⟩ := hd (h ++ [y]) (he.append y) (s.legal_append hl hy)
  rw [s.spent_append h, he.reply_append, union_assoc] at hs
  exact ⟨_, s.ready_append f (h ++ [y]) u hu, hl', List.prefix_append _ _, hs⟩

end Strategy

end TopologyByExample.CompactPoint
