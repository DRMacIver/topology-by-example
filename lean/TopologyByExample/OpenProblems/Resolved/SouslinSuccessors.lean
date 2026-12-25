/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.BranchSums

/-!
# The successor levels of a Souslin tree are not a countable union of closed sets

Let `T` be a normal Souslin tree with the tree topology. If the set of all nodes on successor levels
were the union of closed sets `C n`, then for each `n` and `β` the nodes `t` which have an element
of `C n` of height greater than `β` below them, or no element of `C n` above them, would form a
dense and upwards closed set, which contains all nodes of large height. This gives a node `t` on a
limit level such that for each `n` either `t` is in the closure of `C n` or `t` has no element of
`C n` above it. As `t` is not in `C n`, the second case holds for all `n`, but the successors of `t`
are in some `C n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SouslinSuccessors

open SuslinLine BranchSums

variable {T : BinarySouslinTree}

theorem eq_of_prefix {s t : T.Node} (h : T.Prefix s t) (he : T.height t ≤ T.height s) :
    s = t := by
  have h1 := le_antisymm h.1 he
  refine Subtype.ext (funext fun a ↦ ?_)
  by_cases ha : a < T.height s
  · exact h.2 a ha
  · rw [T.zero s a (not_lt.1 ha), T.zero t a (h1 ▸ not_lt.1 ha)]

theorem height_lt {s t : T.Node} (h : T.Prefix s t) (hne : s ≠ t) : T.height s < T.height t :=
  not_le.1 fun h1 ↦ hne (eq_of_prefix h h1)

/-- The nodes on successor levels. -/
@[expose] def IsSucc (t : T.Node) : Prop := ∃ β, T.height t = Order.succ β

/-- If `t` is not below `u`, the common predecessors have bounded height. -/
theorem exists_bound {t u : T.Node} (h : ¬ T.Prefix t u) :
    ∃ β < T.height t, ∀ v, T.Prefix v t → T.Prefix v u → T.height v ≤ β := by
  rcases le_or_gt (T.height t) (T.height u) with h1 | h1
  · obtain ⟨b, hb, hne⟩ : ∃ b < T.height t, t.val b ≠ u.val b := by
      by_contra! h2
      exact h ⟨h1, h2⟩
    exact ⟨b, hb, fun v hv hu ↦ not_lt.1 fun h2 ↦ hne ((hv.2 b h2).symm.trans (hu.2 b h2))⟩
  · exact ⟨_, h1, fun v _ hu ↦ hu.1⟩

/-- The set of nodes on successor levels is not a countable union of closed sets. -/
theorem not_iUnion {C : ℕ → Set T.Node}
    (hC : ∀ n t, (∃ β, β < T.height t) →
      (∀ β < T.height t, ∃ v ∈ C n, T.Prefix v t ∧ β < T.height v) → t ∈ C n)
    (h : ∀ t : T.Node, IsSucc t ↔ ∃ n, t ∈ C n) : False := by
  have h1 (β : OmegaOne) (n : ℕ) : ∃ α, ∀ t : T.Node, α ≤ T.height t →
      (∀ v ∈ C n, ¬ T.Prefix t v) ∨ ∃ v ∈ C n, T.Prefix v t ∧ β < T.height v := by
    refine exists_level (D := {t | (∀ v ∈ C n, ¬ T.Prefix t v) ∨
      ∃ v ∈ C n, T.Prefix v t ∧ β < T.height v}) ?_ fun s ↦ ?_
    · rintro s (hs | ⟨v, hv, hvs, hβ⟩) t hst
      · exact Or.inl fun v hv htv ↦ hs v hv (T.prefix_trans hst htv)
      · exact Or.inr ⟨v, hv, T.prefix_trans hvs hst, hβ⟩
    · obtain ⟨b, hb, hβ⟩ : ∃ b, T.height s ≤ b ∧ β < b :=
        ⟨Order.succ (max (T.height s) β), (le_max_left _ _).trans (Order.le_succ _),
          (le_max_right _ _).trans_lt (Order.lt_succ _)⟩
      obtain ⟨s', hs', hss'⟩ := T.normal s b hb
      by_cases h2 : ∃ v ∈ C n, T.Prefix s' v
      · obtain ⟨v, hv, hs'v⟩ := h2
        exact ⟨v, Or.inr ⟨v, hv, T.prefix_refl v, (hs' ▸ hβ).trans_le hs'v.1⟩,
          T.prefix_trans hss' hs'v⟩
      · push Not at h2
        exact ⟨s', Or.inl h2, hss'⟩
  choose g hg using h1
  choose nx hnx hgx using fun β ↦ OmegaOne.exists_gt_and_forall_gt β (g β)
  let x (k : ℕ) : OmegaOne := nx^[k] (Classical.arbitrary _)
  have hx (k : ℕ) : x (k + 1) = nx (x k) := Function.iterate_succ_apply' _ _ _
  have hb : (upperBounds (range x)).Nonempty :=
    OmegaOne.bddAbove_of_countable (countable_range x)
  obtain ⟨δ, hδ, hmin⟩ := WellFounded.has_min wellFounded_lt _ hb
  have hxδ (k : ℕ) : x k < δ :=
    ((hnx _).trans_eq (hx k).symm).trans_le (hδ (mem_range_self (k + 1)))
  have hlim : ∀ β < δ, ∃ k, β < x k := by
    intro β hβ
    by_contra! h2
    exact hmin β (by rintro _ ⟨k, rfl⟩; exact h2 k) hβ
  obtain ⟨r⟩ := T.nonempty.to_subtype
  obtain ⟨t', ht', -⟩ := T.normal r (max δ (T.height r)) (le_max_right _ _)
  obtain ⟨t, ht, -⟩ := T.initial t' δ (ht' ▸ le_max_left _ _)
  have hts : ¬ IsSucc t := by
    rintro ⟨β, hβ⟩
    rw [ht] at hβ
    obtain ⟨k, hk⟩ := hlim β (hβ ▸ Order.lt_succ β)
    exact not_le.2 (hxδ k) (hβ ▸ Order.succ_le_of_lt hk)
  obtain ⟨n, hn⟩ := (h (T.left t)).1 ⟨_, T.height_left t⟩
  refine hts ((h t).2 ⟨n, hC n t ⟨x 0, ht ▸ hxδ 0⟩ fun β hβ ↦ ?_⟩)
  obtain ⟨k, hk⟩ := hlim β (ht ▸ hβ)
  rcases hg (x k) n t (ht ▸ ((hgx (x k) n).trans_eq (hx k).symm).le.trans (hxδ _).le) with h2 | h2
  · exact (h2 _ hn (T.prefix_left t)).elim
  · obtain ⟨v, hv, hvt, hkv⟩ := h2
    exact ⟨v, hv, hvt, hk.trans hkv⟩

end TopologyByExample.OpenProblems.Resolved.SouslinSuccessors
