/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Testing openness on a countable compact exhaustion

For a Hausdorff space with a topology determined by a countable increasing
family of compact sets, the squares of these compact sets determine the
product topology. Enlarge a compact rectangle one step at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ShearGroup

open TopologicalSpace

variable {X : Type} [TopologicalSpace X] [T2Space X] {K : ℕ → Set X}

private structure Box (S : Set (X × X)) where
  left : Set X
  right : Set X
  compactLeft : IsCompact left
  compactRight : IsCompact right
  sub : left ×ˢ right ⊆ S

variable {S : Set (X × X)}

private def Extends (A : Set X) (p q : Box S) : Prop :=
  (∃ U, IsOpen U ∧ p.left ⊆ U ∧ p.left ∪ (U ∩ A) ⊆ q.left) ∧
    ∃ V, IsOpen V ∧ p.right ⊆ V ∧ p.right ∪ (V ∩ A) ⊆ q.right

private theorem extend (p : Box S) (A : Set X) (ha : IsCompact A)
    (hb : IsCompact ((A ∪ p.left) ×ˢ (A ∪ p.right) \ S)) :
    ∃ q, Extends A p q ∧ q.left ⊆ p.left ∪ A ∧ q.right ⊆ p.right ∪ A := by
  have hd : Disjoint (p.left ×ˢ p.right) ((A ∪ p.left) ×ˢ (A ∪ p.right) \ S) :=
    disjoint_left.mpr fun _ h h' ↦ h'.2 (p.sub h)
  obtain ⟨B, D, ho, hd', hl, hr, he⟩ := SeparatedNhds.of_isCompact_isCompact
    (p.compactLeft.prod p.compactRight) hb hd
  obtain ⟨U, V, hu, hv, hpu, hpv, huv⟩ :=
    generalized_tube_lemma p.compactLeft p.compactRight ho hl
  have hc : closure U ×ˢ closure V ⊆ Dᶜ := by
    rw [← closure_prod_eq]
    exact closure_minimal (huv.trans he.subset_compl_right) hd'.isClosed_compl
  refine ⟨⟨p.left ∪ (A ∩ closure U), p.right ∪ (A ∩ closure V),
    p.compactLeft.union (ha.inter_right isClosed_closure),
    p.compactRight.union (ha.inter_right isClosed_closure), ?_⟩, ⟨⟨U, hu, hpu,
      union_subset_union_right _ (fun _ h ↦ ⟨h.2, subset_closure h.1⟩)⟩,
    ⟨V, hv, hpv, union_subset_union_right _ (fun _ h ↦ ⟨h.2, subset_closure h.1⟩)⟩⟩,
    union_subset_union_right _ inter_subset_left, union_subset_union_right _ inter_subset_left⟩
  rintro ⟨x,y⟩ ⟨hx, hy⟩
  by_contra h
  have hx' : x ∈ A ∪ p.left ∧ x ∈ closure U := hx.elim
    (fun a ↦ ⟨Or.inr a, subset_closure (hpu a)⟩) (fun a ↦ ⟨Or.inl a.1, a.2⟩)
  have hy' : y ∈ A ∪ p.right ∧ y ∈ closure V := hy.elim
    (fun a ↦ ⟨Or.inr a, subset_closure (hpv a)⟩) (fun a ↦ ⟨Or.inl a.1, a.2⟩)
  exact hc (mk_mem_prod hx'.2 hy'.2) (hr ⟨⟨hx'.1,hy'.1⟩, h⟩)

private def FinalOn (K : ℕ → Set X) : Prop :=
  ∀ U : Set X, (∀ x ∈ U, ∀ n, ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ K n ⊆ U) → IsOpen U

omit [T2Space X] in
private theorem open_union (hm : Monotone K) (hf : FinalOn K)
    (u : ℕ → Set X) (h : ∀ n, ∃ V, IsOpen V ∧ u n ⊆ V ∧ u n ∪ (V ∩ K n) ⊆ u (n + 1)) :
    Monotone u ∧ IsOpen (⋃ n, u n) := by
  choose V ho hu hs using h
  have hu' : Monotone u := monotone_nat_of_le_succ fun n ↦ subset_union_left.trans (hs n)
  refine ⟨hu', hf _ ?_⟩
  intro x hx n
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  exact ⟨_, ho (max k n), hu _ (hu' (le_max_left k n) hk), fun y hy ↦
    mem_iUnion.mpr ⟨_, hs _ (.inr ⟨hy.1, hm (le_max_right k n) hy.2⟩)⟩⟩

/-- Product openness tested on the square of each compact stage. -/
theorem open_square (hm : Monotone K) (hc : ∀ n, IsCompact (K n)) (h : ∀ x, ∃ n, x ∈ K n)
    (hf : ∀ U : Set X, (∀ x ∈ U, ∀ n, ∃ V, IsOpen V ∧ x ∈ V ∧ V ∩ K n ⊆ U) → IsOpen U)
    (hs : ∀ n, IsCompact (K n ×ˢ K n \ S)) : IsOpen S := by
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨x, y⟩ hxy
  let B := {p : Box S // ∃ m, p.left ⊆ K m ∧ p.right ⊆ K m}
  have step (n) (p : B) : ∃ q : B, Extends (K n) p.val q.val := by
    obtain ⟨m, hl, hr⟩ := p.property
    have hx := union_subset (hm (le_max_left n m)) (hl.trans (hm (le_max_right _ _)))
    have hy := union_subset (hm (le_max_left n m)) (hr.trans (hm (le_max_right _ _)))
    have hk := ((hc n).union p.val.compactLeft).prod ((hc n).union p.val.compactRight)
    have hb : IsCompact ((K n ∪ p.val.left) ×ˢ (K n ∪ p.val.right) \ S) := by
      have he : (K n ∪ p.val.left) ×ˢ (K n ∪ p.val.right) \ S =
          (K (max n m) ×ˢ K (max n m) \ S) ∩
            ((K n ∪ p.val.left) ×ˢ (K n ∪ p.val.right)) :=
        Subset.antisymm (fun _ e ↦ ⟨⟨prod_mono hx hy e.1, e.2⟩, e.1⟩)
          (fun _ e ↦ ⟨e.2, e.1.2⟩)
      rw [he]
      exact (hs _).inter_right hk.isClosed
    obtain ⟨q, he, h₁, h₂⟩ := extend p.val _ (hc n) hb
    exact ⟨⟨q, max n m, h₁.trans ((union_comm _ _).le.trans hx),
      h₂.trans ((union_comm _ _).le.trans hy)⟩, he⟩
  choose nextBox hn using step
  obtain ⟨k, hk⟩ := h x
  obtain ⟨l, hl⟩ := h y
  let init : B := ⟨⟨{x}, {y}, isCompact_singleton, isCompact_singleton,
    by simpa only [singleton_prod_singleton, singleton_subset_iff]⟩, max k l,
      singleton_subset_iff.mpr (hm (le_max_left _ _) hk),
      singleton_subset_iff.mpr (hm (le_max_right _ _) hl)⟩
  let p : ℕ → B := Nat.rec init nextBox
  obtain ⟨h₁, ho₁⟩ := open_union hm hf (fun n ↦ (p n).val.left) (fun n ↦ (hn n (p n)).1)
  obtain ⟨h₂, ho₂⟩ := open_union hm hf (fun n ↦ (p n).val.right) (fun n ↦ (hn n (p n)).2)
  refine ⟨_, ?_, ho₁.prod ho₂, mem_iUnion.mpr ⟨0, rfl⟩, mem_iUnion.mpr ⟨0, rfl⟩⟩
  rintro z ⟨hz, hw⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp hz
  obtain ⟨b, hb⟩ := mem_iUnion.mp hw
  exact (p (max a b)).val.sub ⟨h₁ (le_max_left _ _) ha, h₂ (le_max_right _ _) hb⟩

end TopologyByExample.OpenProblems.Resolved.ShearGroup
