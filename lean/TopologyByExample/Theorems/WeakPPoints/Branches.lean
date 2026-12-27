/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Tower

/-!
# The tree of embedded copies

Copies associated with extensions of a word are nested inside that word's
copy. At stage β the required copies almost avoid all forbidden tails at that
stage. At any earlier stage α absent from the word, one of the tails at stage α
almost covers the copy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

namespace Tower

variable {κ : Cardinal.{0}} (T : Tower κ)
  {a b : Label κ} {u v : List (Label κ)}

private theorem nodes_lt (hκ : ℵ₀ ≤ κ) (h : a < b) :
    Below κ (range (T.node a) ∩ range (T.node b)) := by
  apply ((T.earlier a a le_rfl).union (T.later b a h) hκ).mono
  rintro x ⟨hx, hy⟩
  exact (em (x ∈ T.tail a)).elim (fun hz ↦ Or.inl ⟨hx, hz⟩) fun hz ↦ Or.inr ⟨hy, hz⟩

theorem nodes (hκ : ℵ₀ ≤ κ) (h : a ≠ b) :
    Below κ (range (T.node a) ∩ range (T.node b)) := by
  rcases h.lt_or_gt with h | h
  · exact T.nodes_lt hκ h
  · rw [inter_comm]
    exact T.nodes_lt hκ h

/-- The iterated embedding along a word of labels. -/
def path : List (Label κ) → Square κ ↪ Square κ
  | [] => Embedding.refl _
  | i :: w => (path w).trans (T.node i)

/-- The copy indexed by a word of labels. -/
def branch (u : List (Label κ)) := range (T.path u)

/-- The separating tail after a word and a cut. -/
def after (u : List (Label κ)) (a : Label κ) := T.path u '' T.tail a

theorem branch_size (hκ : ℵ₀ ≤ κ) (u : List (Label κ)) : #(T.branch u) = κ :=
  (mk_range_eq _ (T.path u).injective).trans (mk_square hκ)

theorem branch_cons (a : Label κ) (u : List (Label κ)) :
    T.branch (a :: u) = T.node a '' T.branch u := by
  exact range_comp (T.node a) (T.path u)

theorem branch_head (a : Label κ) (u : List (Label κ)) :
    T.branch (a :: u) ⊆ range (T.node a) :=
  (T.branch_cons a u).subset.trans (image_subset_range _ _)

theorem after_cons (a : Label κ) (u : List (Label κ)) (b : Label κ) :
    T.after (a :: u) b = T.node a '' T.after u b :=
  (image_image (T.node a) (T.path u) (T.tail b)).symm

theorem branch_prefix (u v : List (Label κ)) : T.branch (u ++ v) ⊆ T.branch u := by
  induction u with
  | nil => exact fun x _ ↦ ⟨x, rfl⟩
  | cons a u ih =>
    rw [List.cons_append, T.branch_cons, T.branch_cons]
    exact image_mono ih

theorem branch_after (hκ : ℵ₀ ≤ κ) (hu : ∀ i ∈ u, i < b) (hv : ∀ i ∈ v, i < b) :
    Below κ (T.branch (u ++ [b]) ∩ T.after v b) := by
  induction u generalizing v with
  | nil =>
    cases v with
    | nil =>
      apply (T.earlier b b le_rfl).mono
      exact inter_subset_inter (T.branch_head b []) (image_subset_iff.mpr (fun _ hx ↦ hx))
    | cons i v =>
      apply (T.nodes hκ (hv i List.mem_cons_self).ne').mono
      rw [T.after_cons]
      exact inter_subset_inter (T.branch_head b []) (image_subset_range _ _)
  | cons i u ih =>
    rw [List.cons_append]
    cases v with
    | nil =>
      apply (T.earlier i b (hu i List.mem_cons_self).le).mono
      exact inter_subset_inter (T.branch_head i _) (image_subset_iff.mpr (fun _ hx ↦ hx))
    | cons j v =>
      rw [T.after_cons]
      by_cases h : i = j
      · subst j
        rw [T.branch_cons, ← image_inter (T.node i).injective]
        exact (ih (fun _ hx ↦ hu _ (List.mem_cons_of_mem _ hx))
          fun _ hx ↦ hv _ (List.mem_cons_of_mem _ hx)).image _
      · exact (T.nodes hκ h).mono
          (inter_subset_inter (T.branch_head i _) (image_subset_range _ _))

theorem earlier_tail (h : a < b) (ha : a ∉ u) :
    ∃ v : List (Label κ), (∀ i ∈ v, i < a) ∧ Below κ (T.branch (u ++ [b]) \ T.after v a) := by
  induction u with
  | nil =>
    refine ⟨[], by simp, (T.later b a h).mono ?_⟩
    exact fun x hx ↦ ⟨T.branch_head b [] hx.1, fun ht ↦ hx.2 ⟨x, ht, rfl⟩⟩
  | cons i u ih =>
    rw [List.cons_append]
    rcases lt_or_gt_of_ne (show a ≠ i from fun e ↦ ha (List.mem_cons.mpr (.inl e))) with h | h
    · refine ⟨[], by simp, (T.later i a h).mono ?_⟩
      exact fun x hx ↦ ⟨T.branch_head i _ hx.1, fun ht ↦ hx.2 ⟨x, ht, rfl⟩⟩
    · obtain ⟨v, hv, ht⟩ := ih fun hx ↦ ha (List.mem_cons_of_mem _ hx)
      refine ⟨i :: v, ?_, ?_⟩
      · intro j hj
        exact (List.mem_cons.mp hj).elim (fun e ↦ e.symm ▸ h) (hv j)
      · rw [T.branch_cons, T.after_cons]
        exact (ht.image _).mono (subset_image_sdiff _ _ _)

end Tower

end TopologyByExample.WeakPPoints
