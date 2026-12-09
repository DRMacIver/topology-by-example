/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Rank

/-!
# Miller subtrees from self-supporting sets

A Miller tree is *valued in `S`* if all immediate successors of its splitting nodes lie in `S`.
A nonempty self-supporting set of splitting nodes for `S` (see `Rank.lean`) yields a Miller subtree
valued in `S`: starting from a node of the set, choose for each chosen node infinitely many
successors in `S`, each followed by a node of the set, and take all initial segments of the nodes
so reached. Conversely a Miller tree valued in `S` is good for `S` and not good for the complement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- All immediate successors of splitting nodes of `q` lie in `S`. -/
def Valued (q : Set (List ℕ)) (S : Set ℕ) : Prop :=
  ∀ s ∈ Split q, ∀ k, s ++ [k] ∈ q → k ∈ S

/-! ### The skeleton of a self-supporting set -/

section Skeleton

variable {W : Set (List ℕ)} {e : List ℕ → ℕ → ℕ} {t : List ℕ → ℕ → List ℕ} {w₀ : List ℕ}

/-- The node reached from `w₀` by following the choices `t` along the indices `u`. -/
def skel (t : List ℕ → ℕ → List ℕ) (w₀ : List ℕ) (u : List ℕ) : List ℕ := u.foldl t w₀

theorem skel_nil : skel t w₀ [] = w₀ := rfl

theorem skel_concat (u : List ℕ) (i : ℕ) : skel t w₀ (u ++ [i]) = t (skel t w₀ u) i := by
  simp [skel, List.foldl_append]

private theorem prefix_eq_of_length {l₁ l₂ l : List ℕ} (h1 : l₁ <+: l) (h2 : l₂ <+: l)
    (h : l₁.length = l₂.length) : l₁ = l₂ :=
  (List.prefix_of_prefix_length_le h1 h2 h.le).eq_of_length h

private theorem concat_eq_of_prefix {x l : List ℕ} {a b : ℕ} (ha : x ++ [a] <+: l)
    (hb : x ++ [b] <+: l) : a = b :=
  (append_singleton_inj (prefix_eq_of_length ha hb (by simp))).2

private theorem exists_concat_prefix {x y : List ℕ} (h : x <+: y) (hne : x ≠ y) :
    ∃ c, x ++ [c] <+: y := by
  obtain ⟨r, rfl⟩ := h
  cases r with
  | nil => simp at hne
  | cons c r => exact ⟨c, r, by simp⟩

variable (hw₀ : w₀ ∈ W) (hP : ∀ s ∈ W, ∀ i, t s i ∈ W ∧ s ++ [e s i] <+: t s i)
  (he : ∀ s ∈ W, Function.Injective (e s))
include hw₀ hP

theorem skel_mem (u : List ℕ) : skel t w₀ u ∈ W := by
  induction u using List.reverseRecOn with
  | nil => exact hw₀
  | append_singleton u i ih =>
    rw [skel_concat]
    exact (hP _ ih i).1

theorem skel_step (u : List ℕ) (i : ℕ) :
    skel t w₀ u ++ [e (skel t w₀ u) i] <+: skel t w₀ (u ++ [i]) := by
  rw [skel_concat]
  exact (hP _ (skel_mem hw₀ hP u) i).2

theorem skel_prefix_step (u : List ℕ) (i : ℕ) : skel t w₀ u <+: skel t w₀ (u ++ [i]) :=
  (List.prefix_append _ _).trans (skel_step hw₀ hP u i)

theorem skel_length_lt (u : List ℕ) (i : ℕ) :
    (skel t w₀ u).length < (skel t w₀ (u ++ [i])).length := by
  have := (skel_step hw₀ hP u i).length_le
  simp only [List.length_append, List.length_singleton] at this
  omega

theorem skel_mono {u v : List ℕ} (h : u <+: v) : skel t w₀ u <+: skel t w₀ v := by
  obtain ⟨r, rfl⟩ := h
  induction r using List.reverseRecOn with
  | nil => simp
  | append_singleton r i ih =>
    rw [← List.append_assoc]
    exact ih.trans (skel_prefix_step hw₀ hP _ i)

/-- An initial segment `x ++ [a]` of a skeleton node is an initial segment of the stem `w₀`, or
lies between two consecutive skeleton nodes `skel u` and `skel (u ++ [i])`. -/
theorem skel_segment {x : List ℕ} {a : ℕ} {v : List ℕ} (h : x ++ [a] <+: skel t w₀ v) :
    x ++ [a] <+: w₀ ∨
      ∃ u i, u ++ [i] <+: v ∧ skel t w₀ u <+: x ∧ x ++ [a] <+: skel t w₀ (u ++ [i]) := by
  induction v using List.reverseRecOn with
  | nil => exact Or.inl h
  | append_singleton v i ih =>
    have hv := skel_prefix_step hw₀ hP v i
    by_cases hlen : (x ++ [a]).length ≤ (skel t w₀ v).length
    · rcases ih (List.prefix_of_prefix_length_le h hv hlen) with h' | ⟨u, j, h1, h2, h3⟩
      · exact Or.inl h'
      · exact Or.inr ⟨u, j, h1.trans (List.prefix_append _ _), h2, h3⟩
    · refine Or.inr ⟨v, i, List.prefix_rfl, ?_, h⟩
      have hle : (skel t w₀ v).length ≤ x.length := by
        simp only [List.length_append, List.length_singleton] at hlen
        omega
      exact List.prefix_of_prefix_length_le hv ((List.prefix_append _ _).trans h) hle

include he

theorem skel_prefix_iff {u v : List ℕ} (h : skel t w₀ u <+: skel t w₀ v) : u <+: v := by
  induction u using List.reverseRecOn with
  | nil => exact List.nil_prefix
  | append_singleton u i ih =>
    have hu : u <+: v := ih ((skel_prefix_step hw₀ hP u i).trans h)
    by_cases huv : u = v
    · subst huv
      have := h.length_le
      have := skel_length_lt hw₀ hP u i
      omega
    · obtain ⟨j, hj⟩ := exists_concat_prefix hu huv
      have h1 := (skel_step hw₀ hP u i).trans h
      have h2 := (skel_step hw₀ hP u j).trans (skel_mono hw₀ hP hj)
      have hij := he _ (skel_mem hw₀ hP u) (concat_eq_of_prefix h1 h2)
      subst hij
      exact hj

private theorem skel_not_prefix {x u u' : List ℕ} {a i j : ℕ}
    (h2 : x ++ [a] <+: skel t w₀ (u ++ [i])) (h3 : u ++ [j] <+: u') :
    ¬ skel t w₀ u' <+: x := by
  intro h4
  have h5 : skel t w₀ (u ++ [j]) <+: x := (skel_mono hw₀ hP h3).trans h4
  have h6 : skel t w₀ u ++ [e (skel t w₀ u) j] <+: skel t w₀ (u ++ [i]) :=
    ((skel_step hw₀ hP u j).trans h5).trans ((List.prefix_append _ _).trans h2)
  have hij := he _ (skel_mem hw₀ hP u) (concat_eq_of_prefix h6 (skel_step hw₀ hP u i))
  subst hij
  have h7 := h5.length_le
  have h8 := h2.length_le
  simp only [List.length_append, List.length_singleton] at h8
  omega

private theorem skel_eq_of_two {x u₁ u₂ : List ℕ} {a b i₁ i₂ : ℕ} (hab : a ≠ b)
    (h1 : skel t w₀ u₁ <+: x) (h2 : x ++ [a] <+: skel t w₀ (u₁ ++ [i₁]))
    (h3 : skel t w₀ u₂ <+: x) (h4 : x ++ [b] <+: skel t w₀ (u₂ ++ [i₂])) :
    x = skel t w₀ u₁ ∧ a = e (skel t w₀ u₁) i₁ := by
  have key : ∀ {u u' : List ℕ} {c k : ℕ}, skel t w₀ u <+: x →
      x ++ [c] <+: skel t w₀ (u ++ [k]) → skel t w₀ u' <+: x → u <+: u' → u = u' := by
    intro u u' c k _ hc hu' huu'
    by_contra hne
    obtain ⟨j, hj⟩ := exists_concat_prefix huu' hne
    exact skel_not_prefix hw₀ hP he hc hj hu'
  have heq : u₁ = u₂ := by
    rcases List.prefix_or_prefix_of_prefix h1 h3 with h | h
    · exact key h1 h2 h3 (skel_prefix_iff hw₀ hP he h)
    · exact (key h3 h4 h1 (skel_prefix_iff hw₀ hP he h)).symm
  subst heq
  by_cases hx : x = skel t w₀ u₁
  · subst hx
    exact ⟨rfl, concat_eq_of_prefix h2 (skel_step hw₀ hP u₁ i₁)⟩
  · obtain ⟨c, hc⟩ := exists_concat_prefix h1 (Ne.symm hx)
    have hc1 := concat_eq_of_prefix (hc.trans ((List.prefix_append _ _).trans h2))
      (skel_step hw₀ hP u₁ i₁)
    have hc2 := concat_eq_of_prefix (hc.trans ((List.prefix_append _ _).trans h4))
      (skel_step hw₀ hP u₁ i₂)
    have hij := he _ (skel_mem hw₀ hP u₁) (hc1.symm.trans hc2)
    subst hij
    exact absurd (concat_eq_of_prefix h2 h4) hab

/-- A node of the skeleton tree with two distinct immediate successors is a skeleton node, and
its successors are chosen values. -/
theorem skel_branching {x : List ℕ} {a b : ℕ} {v₁ v₂ : List ℕ} (hab : a ≠ b)
    (h1 : x ++ [a] <+: skel t w₀ v₁) (h2 : x ++ [b] <+: skel t w₀ v₂) :
    ∃ u i, x = skel t w₀ u ∧ a = e (skel t w₀ u) i := by
  have hw : ∀ {c : ℕ} {u : List ℕ}, x ++ [c] <+: w₀ → skel t w₀ u <+: x → False := by
    intro c u hc hu
    have h' := ((skel_mono hw₀ hP (List.nil_prefix (l := u))).trans hu).length_le
    have h'' := hc.length_le
    rw [skel_nil] at h'
    simp only [List.length_append, List.length_singleton] at h''
    omega
  rcases skel_segment hw₀ hP h1 with ha | ⟨u₁, i₁, -, hu₁, ha⟩ <;>
    rcases skel_segment hw₀ hP h2 with hb | ⟨u₂, i₂, -, hu₂, hb⟩
  · exact absurd (concat_eq_of_prefix ha hb) hab
  · exact (hw ha hu₂).elim
  · exact (hw hb hu₁).elim
  · exact ⟨u₁, i₁, skel_eq_of_two hw₀ hP he hab hu₁ ha hu₂ hb⟩

end Skeleton

/-- A good tree has a Miller subtree valued in `S`. -/
theorem exists_miller_of_good {q : Set (List ℕ)} (hq : IsTree q) {S : Set ℕ} (h : Good q S) :
    ∃ q', IsMiller q' ∧ q' ⊆ q ∧ Valued q' S := by
  obtain ⟨W, ⟨w₀, hw₀⟩, hWs, hWi⟩ := h
  have hex : ∀ s ∈ W, ∃ e : ℕ → ℕ, Function.Injective e ∧
      ∀ i, e i ∈ S ∧ ∃ t ∈ W, s ++ [e i] <+: t := by
    intro s hs
    let g := (hWi s hs).natEmbedding
    exact ⟨fun i => g i, fun i j hij => g.injective (Subtype.ext hij), fun i => (g i).property⟩
  choose! e he hes using hex
  have hex' : ∀ s ∈ W, ∀ i, ∃ t ∈ W, s ++ [e s i] <+: t := fun s hs i => (hes s hs i).2
  choose! t ht using hex'
  have hP : ∀ s ∈ W, ∀ i, t s i ∈ W ∧ s ++ [e s i] <+: t s i := fun s hs i => ht s hs i
  have hsplit : ∀ u, skel t w₀ u ∈ Split {x | ∃ u, x <+: skel t w₀ u} := by
    intro u
    refine ⟨⟨u, List.prefix_rfl⟩, (Set.infinite_range_of_injective
      (he _ (skel_mem hw₀ hP u))).mono ?_⟩
    rintro _ ⟨i, rfl⟩
    exact ⟨u ++ [i], skel_step hw₀ hP u i⟩
  refine ⟨{x | ∃ u, x <+: skel t w₀ u}, ⟨⟨⟨[], List.nil_prefix⟩, ?_⟩, ?_, ?_⟩, ?_, ?_⟩
  · rintro s k ⟨u, hu⟩
    exact ⟨u, (List.prefix_append _ _).trans hu⟩
  · rintro s - hns a b ⟨v₁, ha⟩ ⟨v₂, hb⟩
    by_contra hab
    obtain ⟨u, i, rfl, -⟩ := skel_branching hw₀ hP he hab ha hb
    exact hns (hsplit u)
  · rintro s ⟨u, hu⟩
    exact ⟨_, hsplit u, hu⟩
  · rintro s ⟨u, hu⟩
    exact hq.mem_of_prefix (hWs (skel_mem hw₀ hP u)).1 hu
  · intro s hs a ⟨v₁, ha⟩
    obtain ⟨b, ⟨v₂, hb⟩, hba⟩ := (hs.2.sdiff (finite_singleton a)).nonempty
    obtain ⟨u, i, -, rfl⟩ := skel_branching hw₀ hP he (Ne.symm hba) ha hb
    exact (hes _ (skel_mem hw₀ hP u) i).1

/-- A Miller tree valued in `S` is good for `S`. -/
theorem good_of_valued {q : Set (List ℕ)} (hq : IsMiller q) {S : Set ℕ} (h : Valued q S) :
    Good q S := by
  refine ⟨Split q, hq.ext [] hq.tree.1 |>.imp fun s hs => hs.1, fun s hs => hs, fun s hs => ?_⟩
  refine hs.2.mono fun k hk => ⟨h s hs k hk, ?_⟩
  exact hq.ext _ hk

/-- A Miller tree valued in `S` is not good for the complement of `S`. -/
theorem not_good_compl_of_valued {q : Set (List ℕ)} (hq : IsTree q) {S : Set ℕ}
    (h : Valued q S) :
    ¬ Good q Sᶜ := by
  rintro ⟨W, ⟨s, hs⟩, hW1, hW2⟩
  obtain ⟨k, hk, u, hu, hsu⟩ := (hW2 s hs).nonempty
  exact hk (h s (hW1 hs) k (hq.mem_of_prefix (hW1 hu).1 hsu))

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
