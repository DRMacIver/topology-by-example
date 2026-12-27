/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsDecide

/-!
# Binary separation on a controlled set of levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Binary

variable {D : Type} {n r : ℕ} {f : Finset D → ℝ}

/-- A real function controlled on all sets of size at most n can be
replaced with a binary function, preserving both endpoint fibres. -/
theorem separator (hf : Controlled 0 n r f) :
    ∃ g : Finset D → Bool, Controlled 0 n r g ∧ ∀ x, x.card ≤ n → Compatible (f x) (g x) := by
  classical
  induction n with
  | zero =>
    obtain ⟨b, hb⟩ := available (f ∅)
    refine ⟨fun _ ↦ b, ?_, fun x hx ↦ ?_⟩
    · intro x _ _ U hu
      exact ⟨∅, fun _ _ _ _ _ ↦ mem_of_mem_nhds hu⟩
    rwa [Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hx)]
  | succ n ih =>
    have hf' : Controlled 0 n r f := by
      intro x h hx U hu
      obtain ⟨F, hF⟩ := hf x h (hx.trans (Nat.le_succ _)) _ hu
      exact ⟨F, fun y hy ht ↦ hF y hy (ht.trans (Nat.le_succ _))⟩
    obtain ⟨g, hg, he⟩ := ih hf'
    obtain ⟨q, hq, hq'⟩ := choose n f g
    refine ⟨q, ?_, fun x _ ↦ hq x⟩
    intro x _ hx U hu
    rcases Nat.eq_or_lt_of_le hx with h | h
    · refine ⟨∅, fun y hy ht _ _ ↦ ?_⟩
      rw [← Finset.eq_of_subset_of_card_le hy (ht.trans_eq h.symm)]
      exact mem_of_mem_nhds hu
    have hl : x.card ≤ n := Nat.le_of_lt_succ h
    have heq : q x = g x := hq' x x
      ⟨hl, Finset.Subset.refl _, fun z hz _ ↦ by rw [Finset.inter_eq_left.mpr hz]⟩ (he x hl)
    have hc : {v | Compatible v (g x)} ∈ 𝓝 (f x) :=
      isOpen_ne_fun continuous_id continuous_const |>.mem_nhds (he x hl)
    obtain ⟨F, hF⟩ := hf x (Nat.zero_le _) hx _ hc
    obtain ⟨G, hG⟩ := near hg x hl
    refine ⟨F ∪ G, fun y hy ht hr hd ↦ ?_⟩
    have hp : q y = g x := hq' x y
      (hG y hy hr (fun d hh ↦ hd d (Finset.mem_union_right _ hh)))
      (hF y hy ht hr (fun d hh ↦ hd d (Finset.mem_union_left _ hh)))
    rw [hp, ← heq]
    exact mem_of_mem_nhds hu

end Binary

end TopologyByExample.FiniteLevels
