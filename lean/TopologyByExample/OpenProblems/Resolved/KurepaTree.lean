/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Preorder.Chain
import Mathlib.Data.Rat.Encodable
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# Kurepa's tree of well-ordered sets of rational numbers

The bounded well-ordered sets of rational numbers, ordered by end extension, form a tree order
without uncountable chains which is not a countable union of antichains. The first property holds
because the union of a chain is a countable well-ordered set. For the second one, suppose that
comparable sets have different colours among the natural numbers. Extend a set step by step, using
the colour `n` at step `n` whenever this is possible, and keep all sets below a decreasing sequence
of rational numbers. The union has some colour `k`, which would have been used at step `k`.
The result is due to Đ. Kurepa.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.KurepaTree

/-- The bounded well-ordered sets of rational numbers. -/
def Tree : Type := {s : Set ℚ // BddAbove s ∧ ∀ A ⊆ s, A.Nonempty → ∃ m ∈ A, ∀ x ∈ A, m ≤ x}

/-- The order by end extension. -/
instance instPartialOrderTree : PartialOrder Tree where
  le s t := s.val ⊆ t.val ∧ ∀ x ∈ t.val, ∀ y ∈ s.val, x ≤ y → x ∈ s.val
  le_refl s := ⟨Subset.rfl, fun _ h _ _ _ ↦ h⟩
  le_trans s t u h1 h2 := ⟨h1.1.trans h2.1, fun x hx y hy hxy ↦
    h1.2 x (h2.2 x hx y (h1.1 hy) hxy) y hy hxy⟩
  le_antisymm s t h1 h2 := Subtype.ext (h1.1.antisymm h2.1)

private theorem le_or_le {s t u : Tree} (hs : s ≤ u) (ht : t ≤ u) : s ≤ t ∨ t ≤ s := by
  by_cases h : s.val ⊆ t.val
  · exact .inl ⟨h, fun x hx y hy hxy ↦ hs.2 x (ht.1 hx) y hy hxy⟩
  obtain ⟨y, hys, hyt⟩ := not_subset.mp h
  refine .inr ⟨fun x hx ↦ ?_, fun x hx y hy hxy ↦ ht.2 x (hs.1 hx) y hy hxy⟩
  rcases le_total x y with hxy | hxy
  · exact hs.2 x (ht.1 hx) y hys hxy
  · exact (hyt (ht.2 y (hs.1 hys) x hx hxy)).elim

private theorem exists_new {s t : Tree} (h : s < t) :
    ∃ r ∈ t.val, r ∉ s.val ∧ ∀ x ∈ t.val, x ∉ s.val → r ≤ x := by
  have hne : (t.val \ s.val).Nonempty :=
    sdiff_nonempty.mpr fun hts ↦ h.not_ge ⟨hts, fun x hx _ _ _ ↦ h.le.1 hx⟩
  obtain ⟨r, hr, hmin⟩ := t.property.2 _ sdiff_subset hne
  exact ⟨r, hr.1, hr.2, fun x hx hxs ↦ hmin x ⟨hx, hxs⟩⟩

private theorem countable_chain {C : Set Tree} (hC : IsChain (· ≤ ·) C) : C.Countable := by
  classical
  have hmax : {s ∈ C | ¬ ∃ t ∈ C, s < t}.Subsingleton := by
    intro s hs t ht
    by_contra hst
    rcases hC hs.1 ht.1 hst with h | h
    · exact hs.2 ⟨t, ht.1, lt_of_le_of_ne h hst⟩
    · exact ht.2 ⟨s, hs.1, lt_of_le_of_ne h (Ne.symm hst)⟩
  have hr (s : Tree) (hs : s ∈ {s ∈ C | ∃ t ∈ C, s < t}) :
      ∃ r : ℚ, r ∉ s.val ∧ ∀ s' ∈ C, s < s' → r ∈ s'.val := by
    obtain ⟨t, ht, hst⟩ := hs.2
    obtain ⟨r, hrt, hrs, hmin⟩ := exists_new hst
    refine ⟨r, hrs, fun s' hs' hss' ↦ ?_⟩
    rcases hC.total hs' ht with h | h
    · obtain ⟨x, hx, hxs, -⟩ := exists_new hss'
      exact h.2 r hrt x hx (hmin x (h.1 hx) hxs)
    · exact h.1 hrt
  choose! r hr1 hr2 using hr
  have hcount : {s ∈ C | ∃ t ∈ C, s < t}.Countable := by
    refine countable_of_injective_of_countable_image (f := r) ?_ (to_countable _)
    intro s hs t ht hst
    by_contra hne
    rcases hC hs.1 ht.1 hne with h | h
    · exact hr1 t ht (hst ▸ hr2 s hs t ht.1 (lt_of_le_of_ne h hne))
    · exact hr1 s hs (hst ▸ hr2 t ht s hs.1 (lt_of_le_of_ne h (Ne.symm hne)))
  refine (hcount.union hmax.countable).mono fun s hs ↦ ?_
  by_cases h : ∃ t ∈ C, s < t
  exacts [.inl ⟨hs, h⟩, .inr ⟨hs, h⟩]

/-- A set of rational numbers lies below a number less than `q`. -/
def Low (s : Tree) (q : ℚ) : Prop := ∃ q' < q, ∀ x ∈ s.val, x < q'

private theorem exists_step (f : Tree → ℕ) (n : ℕ) (s : Tree) (q : ℚ) (h : Low s q) :
    ∃ (s' : Tree) (q' : ℚ), Low s' q' ∧ s < s' ∧ q' < q ∧
      ((∃ t, s < t ∧ Low t q ∧ f t = n) → f s' = n) := by
  by_cases hc : ∃ t, s < t ∧ Low t q ∧ f t = n
  · obtain ⟨t, hst, ⟨q', hq', ht⟩, hf⟩ := hc
    obtain ⟨q'', h1, h2⟩ := exists_between hq'
    exact ⟨t, q'', ⟨q', h1, ht⟩, hst, h2, fun _ ↦ hf⟩
  obtain ⟨r, hr, hs⟩ := h
  obtain ⟨q₁, h1, h2⟩ := exists_between hr
  obtain ⟨q₂, h3, h4⟩ := exists_between h2
  have hrs : r ∉ s.val := fun h ↦ (hs r h).ne rfl
  let t : Tree := ⟨insert r s.val, s.property.1.insert r, fun A hA hne ↦ by
    by_cases hAs : (A ∩ s.val).Nonempty
    · obtain ⟨m, hm, hmin⟩ := s.property.2 _ inter_subset_right hAs
      refine ⟨m, hm.1, fun x hx ↦ ?_⟩
      obtain rfl | hxs := hA hx
      · exact (hs m hm.2).le
      · exact hmin x ⟨hx, hxs⟩
    · have hAr : ∀ x ∈ A, x = r := fun x hx ↦
        (hA hx).resolve_right fun hxs ↦ hAs ⟨x, hx, hxs⟩
      obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, fun y hy ↦ (hAr x hx).trans_le (hAr y hy).ge⟩⟩
  have hst : s < t := by
    refine lt_of_le_of_ne ⟨subset_insert _ _, fun x hx y hy hxy ↦ ?_⟩ fun h ↦ hrs ?_
    · obtain rfl | hx := hx
      · exact ((hs y hy).not_ge hxy).elim
      · exact hx
    · rw [h]
      exact mem_insert _ _
  refine ⟨t, q₂, ⟨q₁, h3, fun x hx ↦ ?_⟩, hst, h4, fun h ↦ (hc h).elim⟩
  obtain rfl | hx := hx
  exacts [h1, (hs x hx).trans h1]

/-- The tree is not special. -/
private theorem not_special (f : Tree → ℕ) : ∃ s t, s < t ∧ f s = f t := by
  let State := {p : Tree × ℚ // Low p.1 p.2}
  have hstep (n : ℕ) (p : State) : ∃ p' : State, p.val.1 < p'.val.1 ∧ p'.val.2 < p.val.2 ∧
      ((∃ t, p.val.1 < t ∧ Low t p.val.2 ∧ f t = n) → f p'.val.1 = n) := by
    obtain ⟨s', q', h1, h2, h3, h4⟩ := exists_step f n p.val.1 p.val.2 p.property
    exact ⟨⟨(s', q'), h1⟩, h2, h3, h4⟩
  choose next hlt hq hnext using hstep
  let e : Tree := ⟨∅, bddAbove_empty, fun A hA hne ↦ (hne.mono hA).ne_empty rfl |>.elim⟩
  let p : ℕ → State := fun n ↦ Nat.rec ⟨(e, 1), 0, one_pos, fun _ h ↦ h.elim⟩ next n
  have hp (n : ℕ) : p (n + 1) = next n (p n) := rfl
  let s (n : ℕ) : Tree := (p n).val.1
  let q (n : ℕ) : ℚ := (p n).val.2
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun n ↦ hlt n (p n)
  have hqa : StrictAnti q := strictAnti_nat_of_succ_lt fun n ↦ hq n (p n)
  have hsq (n : ℕ) (x : ℚ) (hx : x ∈ (s n).val) : x < q n := by
    obtain ⟨q', h1, h2⟩ := (p n).property
    exact (h2 x hx).trans h1
  have hbound (n : ℕ) (x : ℚ) (hx : x ∈ ⋃ m, (s m).val) : x < q n := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    exact (hsq _ x ((hs.monotone (le_max_left m n)).1 hm)).trans_le
      (hqa.antitone (le_max_right m n))
  have hinit (n : ℕ) (x : ℚ) (hx : x ∈ ⋃ m, (s m).val) (y : ℚ) (hy : y ∈ (s n).val)
      (hxy : x ≤ y) : x ∈ (s n).val := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    exact (hs.monotone (le_max_right m n)).2 x ((hs.monotone (le_max_left m n)).1 hm) y hy hxy
  let u : Tree := ⟨⋃ m, (s m).val, ⟨q 0, fun x hx ↦ (hbound 0 x hx).le⟩, fun A hA hne ↦ by
    obtain ⟨a, ha⟩ := hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hA ha)
    obtain ⟨m, hm, hmin⟩ := (s n).property.2 (A ∩ (s n).val) inter_subset_right ⟨a, ha, hn⟩
    refine ⟨m, hm.1, fun x hx ↦ ?_⟩
    rcases le_total m x with h | h
    · exact h
    · exact hmin x ⟨hx, hinit n x (hA hx) m hm.2 h⟩⟩
  have hsu (n : ℕ) : s n < u :=
    (hs n.lt_succ_self).trans_le ⟨subset_iUnion (fun m ↦ (s m).val) (n + 1), hinit (n + 1)⟩
  obtain ⟨k, hk⟩ : ∃ k, f u = k := ⟨_, rfl⟩
  have hlow : Low u (q k) := ⟨q (k + 1), hqa k.lt_succ_self, fun x hx ↦ hbound (k + 1) x hx⟩
  exact ⟨s (k + 1), u, hsu (k + 1), (hnext k (p k) ⟨u, hsu k, hlow, hk⟩).trans hk.symm⟩

/-- There is a tree order without uncountable chains such that every colouring by natural numbers
gives the same colour to two different comparable elements. -/
public theorem exists_tree : ∃ (T : Type) (_ : PartialOrder T),
    (∀ x y z : T, x < z → y < z → x ≤ y ∨ y ≤ x) ∧
    (∀ C : Set T, IsChain (· ≤ ·) C → C.Countable) ∧
    ∀ c : T → ℕ, ∃ x y, x < y ∧ c x = c y :=
  ⟨Tree, inferInstance, fun _ _ _ hx hy ↦ le_or_le hx.le hy.le, fun _ ↦ countable_chain,
    not_special⟩

end TopologyByExample.OpenProblems.Resolved.KurepaTree
