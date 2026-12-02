/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSIsolationCells

/-!
# The recursively defined compact neighbourhood sets

Each ordinal retains itself and the portions of its earlier meeting points'
neighbourhoods inside their disjoint ambient cells. Well-founded recursion
defines these sets without any topological existence assumption. Their finite
prefix restrictions satisfy the neighbourhood refinement condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TodorcevicStrongS

/-- The actual ordinal recursion defining the compact neighbourhood at each point. -/
def recursiveSet (u g : OmegaOne → ℕ → ℕ) : OmegaOne → Set OmegaOne :=
  wellFounded_lt.fix fun b rec ↦
    {x | x = b ∨ ∃ c, ∃ hc : c ∈ meetingSet u g b,
      x ∈ rec c hc.1 ∧ u x ∈ ambientCell u g b c}

/-- The defining equation of the recursive neighbourhood sets. -/
theorem mem_recursiveSet (u g : OmegaOne → ℕ → ℕ) (b x : OmegaOne) :
    x ∈ recursiveSet u g b ↔ x = b ∨ ∃ c ∈ meetingSet u g b,
      x ∈ recursiveSet u g c ∧ u x ∈ ambientCell u g b c := by
  rw [recursiveSet, WellFounded.fix_eq]
  simp only [mem_ofPred_eq, exists_prop]

/-- Every point belongs to its recursively defined neighbourhood. -/
theorem self_mem_recursiveSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    b ∈ recursiveSet u g b := (mem_recursiveSet u g b b).2 (Or.inl rfl)

/-- Recursive neighbourhoods stay below their target ordinal. -/
theorem recursiveSet_subset_Iic (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    recursiveSet u g b ⊆ Iic b := by
  induction b using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h b ih =>
    intro x hx
    change x ≤ b
    rcases (mem_recursiveSet u g b x).1 hx with rfl | ⟨c, hc, hxc, _⟩
    · exact le_rfl
    · exact (ih c hc.1 hxc).trans hc.1.le

/-- Every recursively defined neighbourhood is countable. -/
theorem countable_recursiveSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    (recursiveSet u g b).Countable :=
  (OmegaOne.countable_Iic b).mono (recursiveSet_subset_Iic u g b)

/-- Every selected earlier meeting point belongs to the target's recursive neighbourhood. -/
theorem meetingSet_subset_recursiveSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    meetingSet u g b ⊆ recursiveSet u g b := by
  intro c hc
  exact (mem_recursiveSet u g b c).2 (Or.inr
    ⟨c, hc, self_mem_recursiveSet u g c, self_mem_ambientCell u g b c⟩)

/-- The recursive neighbourhood restricted by a finite ambient prefix. -/
def basicSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) (n : ℕ) : Set OmegaOne :=
  recursiveSet u g b ∩ u ⁻¹' PiNat.cylinder (u b) n

/-- A point belongs to every one of its own basic sets. -/
theorem self_mem_basicSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) (n : ℕ) :
    b ∈ basicSet u g b n :=
  ⟨self_mem_recursiveSet u g b, PiNat.self_mem_cylinder _ _⟩

/-- Increasing the prefix length shrinks the basic set. -/
theorem basicSet_antitone (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    Antitone (basicSet u g b) := by
  intro m n hmn x hx
  exact ⟨hx.1, fun k hk ↦ hx.2 k (hk.trans_le hmn)⟩

/-- Every point in a recursive neighbourhood has a basic set contained in it. -/
theorem exists_basicSet_subset_recursiveSet (u g : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    ∀ x ∈ recursiveSet u g b, ∃ n, basicSet u g x n ⊆ recursiveSet u g b := by
  induction b using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h b ih =>
    intro x hx
    rcases (mem_recursiveSet u g b x).1 hx with rfl | ⟨c, hc, hxc, hxcell⟩
    · exact ⟨0, inter_subset_left⟩
    · obtain ⟨m, hm⟩ := ih c hc.1 x hxc
      refine ⟨max m (isolationDepth u g b c), ?_⟩
      intro y hy
      apply (mem_recursiveSet u g b y).2
      refine Or.inr ⟨c, hc, hm (basicSet_antitone u g x (le_max_left _ _) hy), ?_⟩
      intro k hk
      exact (hy.2 k (hk.trans_le (le_max_right _ _))).trans (hxcell k hk)

/-- Every basic set containing a point contains one of that point's own basic sets. -/
theorem basicSet_refinement (u g : OmegaOne → ℕ → ℕ) {b x : OmegaOne} {n : ℕ}
    (hx : x ∈ basicSet u g b n) : ∃ m, basicSet u g x m ⊆ basicSet u g b n := by
  obtain ⟨m, hm⟩ := exists_basicSet_subset_recursiveSet u g b x hx.1
  refine ⟨max m n, ?_⟩
  intro y hy
  refine ⟨hm (basicSet_antitone u g x (le_max_left _ _) hy), ?_⟩
  intro k hk
  exact (hy.2 k (hk.trans_le (le_max_right _ _))).trans (hx.2 k hk)

end TopologyByExample.TodorcevicStrongS
