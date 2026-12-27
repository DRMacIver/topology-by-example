/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsBoundary

/-!
# Extending the domain of control to the empty set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Controlled

variable {D : Type} [Uncountable D] {k n r : ℕ} {f : Finset D → ℝ}

/-- Adjoin one level below the given band while keeping the same bound
on the number of new elements. -/
theorem down (hr : 0 < r) (hn : k + 1 + r ≤ n) (hf : Controlled (k + 1) n r f) :
    ∃ g : Finset D → ℝ, Controlled k n r g ∧ ∀ s, k < s.card → g s = f s := by
  classical
  choose c hc using fun s hs ↦ hf.common hr (by omega) s hs
  let g (s : Finset D) := if hs : s.card = k then c s hs else f s
  have he (s : Finset D) (hs : k < s.card) : g s = f s := by simp [g, hs.ne']
  refine ⟨g, ?_, he⟩
  intro s hs ht U hu
  rcases hs.eq_or_lt with h | h
  · have hgs : g s = c s h.symm := dite_eq_left h.symm
    obtain ⟨F, hF⟩ := hf.boundary hr hn s h.symm _ (hc s h.symm) U (hgs ▸ hu)
    refine ⟨F, fun t hst _ hl ha ↦ ?_⟩
    by_cases hts : t.card ≤ s.card
    · rw [← Finset.eq_of_subset_of_card_le hst hts]
      exact mem_of_mem_nhds hu
    have hkt : k < t.card := by omega
    rw [he t hkt]
    exact hF t hst hkt (by omega) ha
  obtain ⟨F, hF⟩ := hf s h ht U ((he s h) ▸ hu)
  refine ⟨F, fun t hst htn htr ha ↦ ?_⟩
  rw [he t (h.trans_le (Finset.card_le_card hst))]
  exact hF t hst htn htr ha

theorem extend (hr : 0 < r) (hn : k + r ≤ n) (hf : Controlled k n r f) :
    ∃ g : Finset D → ℝ, Controlled 0 n r g ∧ ∀ s, k ≤ s.card → g s = f s := by
  induction k generalizing f with
  | zero => exact ⟨f, hf, fun _ _ ↦ rfl⟩
  | succ k ih =>
    obtain ⟨g, hg, he⟩ := hf.down hr hn
    obtain ⟨p, hp, hp'⟩ := ih (by omega) hg
    exact ⟨p, hp, fun s hs ↦ (hp' s (Nat.le_of_succ_le hs)).trans (he s hs)⟩

end Controlled

end TopologyByExample.FiniteLevels
