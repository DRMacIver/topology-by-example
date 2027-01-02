/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
import Mathlib.Data.List.Basic

/-!
# Finding a branch by following nonorthogonal subtrees

Label the finite sequences on a decreasing tree of ground sets. Suppose
that at each node orthogonality passes from all the children to their
union with the label of the node. Then any tree whose labels fail the
orthogonality test must have a branch.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set

namespace TopologyByExample.Alpha.Transversal.Separation.Direct.Hard

/-- The initial segment of a branch in reverse order, so extending it
amounts to placing a digit at the front. -/
@[expose] public def node (p : ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => p n :: node p n

/-- The number of digits read is the length of the corresponding node. -/
public theorem length_node (p : ℕ → ℕ) (n : ℕ) : (node p n).length = n := by
  induction n <;> simp_all [node]

private theorem descend {Q : List ℕ → Prop} (h₀ : Q [])
    (hs : ∀ s, Q s → ∃ m, Q (m :: s)) : ∃ p, ∀ n, Q (node p n) := by
  choose! next hnext using hs
  let s : ℕ → List ℕ := Nat.rec [] (fun _ t ↦ next t :: t)
  let p (n : ℕ) := next (s n)
  have he (n : ℕ) : node p n = s n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [node, ih]
  refine ⟨p, fun n ↦ he n ▸ ?_⟩
  induction n with
  | zero => exact h₀
  | succ n ih => exact hnext _ ih

/-- In a tree closed under taking parents, failure of orthogonality
of the labels gives a branch whenever all the local diagonal unions
preserve orthogonality. -/
public theorem branch_of_bad {X : Type} {I : Set (Set X)} {T : Set (List ℕ)}
    (ht : ∀ s m, m :: s ∈ T → s ∈ T) (d : List ℕ → X) (K : List ℕ → Set X)
    (hd : ∀ s, d s ∈ K s) (hk : ∀ s m, K (m :: s) ⊆ K s)
    (hu : ∀ s, ∀ B : ℕ → Set X, (∀ m, B m ∈ orth I) → (∀ m, B m ⊆ K (m :: s)) →
      insert (d s) (⋃ m, B m) ∈ orth I)
    (hb : d '' T ∉ orth I) : ∃ p, ∀ n, node p n ∈ T := by
  let B (s : List ℕ) := {x | ∃ w, w ++ s ∈ T ∧ d (w ++ s) = x}
  have hsub (s : List ℕ) : B s ⊆ K s := by
    rintro _ ⟨w, -, rfl⟩
    induction w using List.reverseRecOn generalizing s with
    | nil => exact hd s
    | append_singleton w m ih =>
      rw [List.append_assoc, List.singleton_append]
      exact hk s m (ih _)
  have hmem (s : List ℕ) (h : B s ∉ orth I) : s ∈ T := by
    obtain ⟨_, w, hw, rfl⟩ : (B s).Nonempty := by
      by_contra! he
      exact h (fun _ _ ↦ he ▸ finite_empty.inter_of_left _)
    induction w with
    | nil => exact hw
    | cons m w ih => exact ih (ht _ m hw)
  have h₀ : B [] ∉ orth I := by
    have he : B [] = d '' T := by ext x; simp [B, mem_image]
    rwa [he]
  have hs (s : List ℕ) (h : B s ∉ orth I) : ∃ m, B (m :: s) ∉ orth I := by
    by_contra! ha
    have hi : B s ⊆ insert (d s) (⋃ m, B (m :: s)) := by
      rintro _ ⟨w, hw, rfl⟩
      induction w using List.reverseRecOn with
      | nil => exact mem_insert _ _
      | append_singleton w m _ =>
        rw [List.append_assoc, List.singleton_append] at hw ⊢
        exact mem_insert_of_mem _ (mem_iUnion_of_mem m ⟨w, hw, rfl⟩)
    exact h fun A hA ↦ (hu s _ ha (fun _ ↦ hsub _) A hA).subset
      (inter_subset_inter hi Subset.rfl)
  obtain ⟨p, hp⟩ := descend h₀ hs
  exact ⟨p, fun n ↦ hmem _ (hp n)⟩

end TopologyByExample.Alpha.Transversal.Separation.Direct.Hard
