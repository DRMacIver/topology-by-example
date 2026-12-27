/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchGroup

/-!
# Finite supports in the branch group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP
open scoped symmDiff

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

theorem cut_mem (x : ℕ → I) (n : ℕ) : cut x n ∈ span (chains B) :=
  span_contains (Or.inl ⟨_, initial_seg x n⟩)

theorem one_node (x : ℕ → I) (n : ℕ) : {seg x n} ∈ span (chains B) := by
  cases n with
  | zero =>
    have he : cut x 0 = {seg x 0} := by
      ext t
      simp [cut, mem_image, eq_comm]
    exact he ▸ cut_mem x 0
  | succ n =>
    have he : cut x (n + 1) ∆ cut x n = {seg x (n + 1)} := by
      ext t
      rw [mem_symmDiff, mem_singleton_iff]
      constructor
      · rintro (⟨⟨i, hi, rfl⟩, hn⟩ | ⟨⟨i, hi, rfl⟩, hn⟩)
        · have hl : n < i := lt_of_not_ge fun h ↦ hn ⟨i, h, rfl⟩
          exact congrArg (seg x) (le_antisymm hi hl)
        exact (hn ⟨i, (show i ≤ n from hi).trans (Nat.le_succ _), rfl⟩).elim
      rintro rfl
      refine Or.inl ⟨⟨_, self_mem_Iic, rfl⟩, ?_⟩
      rintro ⟨i, hi, h⟩
      exact Nat.not_succ_le_self _ (seg_inj x h ▸ hi)
    exact he ▸ span_difference _ (cut_mem x (n + 1)) _ (cut_mem x n)

theorem singleton_mem (t : Node I) : {t} ∈ span (chains B) := by
  have he : seg (extend t) t.1 = t :=
    congrArg (Sigma.mk t.1) (funext fun i ↦ dite_eq_left i.isLt)
  exact he ▸ one_node (extend t) t.1

theorem finite_mem {F : Set (Node I)} (h : F.Finite) : F ∈ span (chains B) := by
  induction F, h using Set.Finite.induction_on with
  | empty => exact span_zero
  | @insert t F ht _ ih =>
    have he : {t} ∆ F = insert t F := by
      ext u
      rw [mem_symmDiff]
      simp only [mem_singleton_iff, mem_insert_iff]
      by_cases h : u = t
      · simp [h, ht]
      simp [h]
    exact he ▸ span_difference _ (singleton_mem t) _ ih

/-- A one-coordinate generator. -/
def atom (B : Set (ℕ → I)) (t : Node I) : Space B := ⟨{t}, singleton_mem t⟩

/-- An infinite-chain generator. -/
def branch (x : B) : Space B := ⟨path x, path_mem x.property⟩

end TopologyByExample.ThinBranch
