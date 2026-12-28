/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Spaces.OmegaOne

/-!
# Conditions that split a tree into tails of branches and antichains

Let `T` be a tree of height at most `ω₁` with countable levels. A *tail* is the part of an
uncountable branch strictly above one of its nodes. A condition consists of a countable set of
pairwise disjoint tails, a countable set of nodes which no tail may contain, and a finite set of
pairs of such an excluded node and a natural number, its colour, in which comparable nodes have
different colours. The countable part is countably closed. This file defines the conditions and
proves the covering lemma: if the coloured nodes of the extensions of a condition that meet a given
antichain occur arbitrarily high in the tree, then finitely many chains do not meet all of them,
and a countable part of the family is enough for this.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.TreeTails

open SetTheory

/-- The function `ht` makes the partial order `T` a tree of height at most `ω₁` with countable
levels. -/
structure IsTree {T : Type} [PartialOrder T] (ht : T → OmegaOne) : Prop where
  /-- Heights increase strictly. -/
  lt : ∀ s t : T, s < t → ht s < ht t
  /-- Every smaller height occurs below a node. -/
  exists_lt : ∀ (t : T) (β : OmegaOne), β < ht t → ∃ s < t, ht s = β
  /-- The nodes below a node are comparable. -/
  lin : ∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a
  /-- The levels are countable. -/
  countable : ∀ α : OmegaOne, (ht ⁻¹' {α}).Countable

variable {T : Type} [PartialOrder T] {ht : T → OmegaOne}

namespace IsTree

theorem lin_le (hT : IsTree ht) {t a b : T} (ha : a ≤ t) (hb : b ≤ t) : a ≤ b ∨ b ≤ a := by
  rcases ha.eq_or_lt with rfl | ha
  · exact .inr hb
  · rcases hb.eq_or_lt with rfl | hb
    · exact .inl ha.le
    · exact hT.lin t a b ha hb

theorem mono (hT : IsTree ht) {s t : T} (h : s ≤ t) : ht s ≤ ht t := by
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  · exact (hT.lt _ _ h).le

theorem le_of_ht (hT : IsTree ht) {t a b : T} (ha : a ≤ t) (hb : b ≤ t) (h : ht a ≤ ht b) :
    a ≤ b := by
  rcases hT.lin_le ha hb with h1 | h1
  · exact h1
  · rcases h1.eq_or_lt with rfl | h1
    · exact le_rfl
    · exact ((hT.lt _ _ h1).not_ge h).elim

theorem lt_of_ht (hT : IsTree ht) {t a b : T} (ha : a ≤ t) (hb : b ≤ t) (h : ht a < ht b) :
    a < b :=
  (hT.le_of_ht ha hb h.le).lt_of_ne fun he ↦ (he ▸ h).false

theorem eq_of_ht (hT : IsTree ht) {t a b : T} (ha : a ≤ t) (hb : b ≤ t) (h : ht a = ht b) :
    a = b :=
  (hT.le_of_ht ha hb h.le).antisymm (hT.le_of_ht hb ha h.ge)

theorem exists_le (hT : IsTree ht) (t : T) {β : OmegaOne} (h : β ≤ ht t) :
    ∃ s ≤ t, ht s = β := by
  rcases h.eq_or_lt with rfl | h
  · exact ⟨t, le_rfl, rfl⟩
  · obtain ⟨s, hs, he⟩ := hT.exists_lt t β h
    exact ⟨s, hs.le, he⟩

theorem countable_lt (hT : IsTree ht) (α : OmegaOne) : {t | ht t < α}.Countable := by
  refine ((OmegaOne.countable_Iio α).biUnion fun β _ ↦ hT.countable β).mono fun t h ↦ ?_
  exact mem_iUnion₂.2 ⟨ht t, h, rfl⟩

end IsTree

/-- Any two elements of the set are comparable. -/
def Chained (b : Set T) : Prop := ∀ s ∈ b, ∀ t ∈ b, s ≤ t ∨ t ≤ s

variable (ht) in
/-- The part of an uncountable branch strictly above one of its nodes. -/
structure IsTail (c : Set T) : Prop where
  /-- The nodes are comparable. -/
  chain : Chained c
  /-- The heights are unbounded. -/
  unbounded : ∀ α, ∃ t ∈ c, α ≤ ht t
  /-- The set is the part of a branch above a node. -/
  base : ∃ u, (∀ t ∈ c, u < t) ∧ ∀ s ∈ c, ∀ x, u < x → x ≤ s → x ∈ c

variable (ht) in
/-- Countably many disjoint tails and a countable set of nodes outside them. -/
structure IsSide (S : Set (Set T) × Set T) : Prop where
  /-- There are countably many tails. -/
  countable_fst : S.1.Countable
  /-- There are countably many excluded nodes. -/
  countable_snd : S.2.Countable
  /-- The members of the first set are tails. -/
  tail : ∀ c ∈ S.1, IsTail ht c
  /-- The tails are disjoint. -/
  disjoint : ∀ c ∈ S.1, ∀ d ∈ S.1, c ≠ d → Disjoint c d
  /-- The tails do not contain excluded nodes. -/
  avoid : ∀ c ∈ S.1, Disjoint c S.2

variable (ht) in
/-- A condition: a countable set of tails, a countable set of excluded nodes, and a finite partial
colouring of the excluded nodes. -/
structure Cond where
  /-- The tails and the excluded nodes. -/
  side : Set (Set T) × Set T
  /-- The coloured nodes with their colours. -/
  colours : Set (T × ℕ)
  isSide : IsSide ht side
  finite : colours.Finite
  mem_side : ∀ x ∈ colours, x.1 ∈ side.2
  not_lt : ∀ x ∈ colours, ∀ y ∈ colours, x.2 = y.2 → ¬ x.1 < y.1

/-- Conditions are ordered by inclusion of all their parts. -/
instance Cond.instPreorder : Preorder (Cond ht) where
  le p q := p.side ≤ q.side ∧ p.colours ⊆ q.colours
  le_refl p := ⟨le_rfl, subset_rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

theorem Cond.le_def {p q : Cond ht} : p ≤ q ↔ p.side ≤ q.side ∧ p.colours ⊆ q.colours := Iff.rfl

/-- A chain can be put into the tails, except for a bounded part of it. -/
theorem IsSide.exists_add (hT : IsTree ht) {S : Set (Set T) × Set T} (hS : IsSide ht S)
    {β : Set T} (hβ : Chained β) :
    ∃ S', S ≤ S' ∧ IsSide ht S' ∧ ∃ γ, ∀ t ∈ β, γ ≤ ht t → ∃ c ∈ S'.1, t ∈ c := by
  by_cases hb : ∃ γ, ∀ t ∈ β, ht t < γ
  · obtain ⟨γ, hγ⟩ := hb
    exact ⟨S, le_rfl, hS, γ, fun t ht' h ↦ ((hγ t ht').not_ge h).elim⟩
  push Not at hb
  let b : Set T := {t | ∃ s ∈ β, t ≤ s}
  have hbc : Chained b := by
    rintro s ⟨s', hs', hs⟩ t ⟨t', ht', hst⟩
    rcases hβ s' hs' t' ht' with h | h
    · exact hT.lin_le (hs.trans h) hst
    · exact hT.lin_le hs (hst.trans h)
  have hbu (α) : ∃ t ∈ b, α ≤ ht t := by
    obtain ⟨t, ht1, h⟩ := hb α
    exact ⟨t, ⟨t, ht1, le_rfl⟩, h⟩
  by_cases h : ∃ c ∈ S.1, ∀ α, ∃ t ∈ c, t ∈ b ∧ α ≤ ht t
  · obtain ⟨c, hc, h⟩ := h
    obtain ⟨u, hu, huc⟩ := (hS.tail c hc).base
    refine ⟨S, le_rfl, hS, Order.succ (ht u), fun t ht1 hut ↦ ⟨c, hc, ?_⟩⟩
    obtain ⟨s, hsc, hsb, hts⟩ := h (ht t)
    have htb : t ∈ b := ⟨t, ht1, le_rfl⟩
    have hts' : t ≤ s := by
      rcases hbc t htb s hsb with h1 | h1
      · exact h1
      · exact hT.le_of_ht le_rfl h1 hts
    exact huc s hsc t (hT.lt_of_ht (hu s hsc).le hts' ((Order.lt_succ _).trans_le hut)) hts'
  · push Not at h
    choose! f hf using h
    obtain ⟨γ₁, hγ₁⟩ := OmegaOne.bddAbove_of_countable (hS.countable_fst.image f)
    obtain ⟨γ₂, hγ₂⟩ := OmegaOne.bddAbove_of_countable (hS.countable_snd.image ht)
    obtain ⟨u, hub, hu⟩ := hbu (max γ₁ γ₂)
    let c₀ : Set T := {t | t ∈ b ∧ u < t}
    have hd (c) (hc : c ∈ S.1) : Disjoint c₀ c := disjoint_left.2 fun t ht1 ht2 ↦
      (hf c hc t ht2 ht1.1).not_ge
        ((hγ₁ (mem_image_of_mem f hc)).trans
          ((le_max_left _ _).trans (hu.trans (hT.mono ht1.2.le))))
    have h₀ : IsTail ht c₀ := by
      refine ⟨fun s hs t ht ↦ hbc s hs.1 t ht.1, fun α ↦ ?_, u, fun t ht ↦ ht.2, ?_⟩
      · obtain ⟨t, htb, h⟩ := hbu (max α (Order.succ (ht u)))
        refine ⟨t, ⟨htb, ?_⟩, (le_max_left _ _).trans h⟩
        have h1 : ht u < ht t := (Order.lt_succ _).trans_le ((le_max_right _ _).trans h)
        rcases hbc t htb u hub with h2 | h2
        · exact ((hT.mono h2).not_gt h1).elim
        · exact h2.lt_of_ne fun he ↦ (he ▸ h1).false
      · rintro s ⟨⟨s', hs', hss'⟩, -⟩ x hx hxs
        exact ⟨⟨s', hs', hxs.trans hss'⟩, hx⟩
    refine ⟨(insert c₀ S.1, S.2), ⟨subset_insert _ _, le_rfl⟩, ⟨hS.countable_fst.insert _,
      hS.countable_snd, ?_, ?_, ?_⟩, Order.succ (ht u), fun t ht1 hut ↦
        ⟨c₀, mem_insert _ _, ⟨t, ht1, le_rfl⟩, ?_⟩⟩
    · rintro c (rfl | hc)
      exacts [h₀, hS.tail c hc]
    · rintro c (rfl | hc) d (rfl | hd') hne
      · exact (hne rfl).elim
      · exact hd d hd'
      · exact (hd c hc).symm
      · exact hS.disjoint c hc d hd' hne
    · rintro c (rfl | hc)
      · exact disjoint_left.2 fun t ht1 ht2 ↦ (hT.lt _ _ ht1.2).not_ge
          ((hγ₂ (mem_image_of_mem ht ht2)).trans ((le_max_right _ _).trans hu))
      · exact hS.avoid c hc
    · have h1 : ht u < ht t := (Order.lt_succ _).trans_le hut
      rcases hbc t ⟨t, ht1, le_rfl⟩ u hub with h2 | h2
      · exact ((hT.mono h2).not_gt h1).elim
      · exact h2.lt_of_ne fun he ↦ (he ▸ h1).false

/-- Finitely many chains can be put into the tails, except for bounded parts of them. -/
theorem IsSide.exists_add_finite (hT : IsTree ht) {S : Set (Set T) × Set T} (hS : IsSide ht S)
    {B : Set (Set T)} (hB : B.Finite) (hBc : ∀ β ∈ B, Chained β) :
    ∃ S', S ≤ S' ∧ IsSide ht S' ∧ ∃ γ, ∀ β ∈ B, ∀ t ∈ β, γ ≤ ht t → ∃ c ∈ S'.1, t ∈ c := by
  induction B, hB using Set.Finite.induction_on with
  | empty => exact ⟨S, le_rfl, hS, ⊥, by simp⟩
  | @insert β B _ _ ih =>
    obtain ⟨S₁, h₁, hS₁, γ₁, hγ₁⟩ := ih fun β hβ ↦ hBc β (mem_insert_of_mem _ hβ)
    obtain ⟨S₂, h₂, hS₂, γ₂, hγ₂⟩ := hS₁.exists_add hT (hBc β (mem_insert _ _))
    refine ⟨S₂, h₁.trans h₂, hS₂, max γ₁ γ₂, ?_⟩
    rintro β' (rfl | hβ') t ht1 hγ
    · exact hγ₂ t ht1 ((le_max_right _ _).trans hγ)
    · obtain ⟨c, hc, htc⟩ := hγ₁ β' hβ' t ht1 ((le_max_left _ _).trans hγ)
      exact ⟨c, h₂.1 hc, htc⟩

/-- Some extension of `S` with coloured part `K ∪ G` is above a member of `A`. -/
def Real (A : Set (Cond ht)) (S : Set (Set T) × Set T) (K G : Set (T × ℕ)) : Prop :=
  ∃ p : Cond ht, S ≤ p.side ∧ p.colours = K ∪ G ∧ ∃ a ∈ A, a ≤ p

/-- For every extension of `S` there are coloured parts `K ∪ G` as in `Real` with `G` arbitrarily
high in the tree. -/
def Big (A : Set (Cond ht)) (S : Set (Set T) × Set T) (K : Set (T × ℕ)) : Prop :=
  ∀ S', S ≤ S' → IsSide ht S' → ∀ γ, ∃ G, Real A S' K G ∧ ∀ x ∈ G, γ ≤ ht x.1

variable {A : Set (Cond ht)} {S : Set (Set T) × Set T} {K G : Set (T × ℕ)}

theorem Real.anti {S' : Set (Set T) × Set T} (h : S ≤ S') (hG : Real A S' K G) : Real A S K G := by
  obtain ⟨p, hp, h1⟩ := hG
  exact ⟨p, h.trans hp, h1⟩

/-- Finitely many chains do not meet all the finite sets `G`. -/
theorem Big.exists_avoid (hT : IsTree ht) (hS : IsSide ht S) (hb : Big A S K)
    {B : Set (Set T)} (hB : B.Finite) (hBc : ∀ β ∈ B, Chained β) :
    ∃ G, Real A S K G ∧ ∀ x ∈ G, ∀ β ∈ B, x.1 ∉ β := by
  obtain ⟨S', hSS', hS', γ, hγ⟩ := hS.exists_add_finite hT hB hBc
  obtain ⟨G, hG, hGγ⟩ := hb S' hSS' hS' γ
  refine ⟨G, hG.anti hSS', fun x hx β hβ hxβ ↦ ?_⟩
  obtain ⟨c, hc, hxc⟩ := hγ β hβ x.1 hxβ (hGγ x hx)
  obtain ⟨p, hp, hpc, -⟩ := hG
  exact disjoint_left.1 (p.isSide.avoid c (hp.1 hc)) hxc
    (p.mem_side x (hpc ▸ mem_union_right _ hx))

omit [PartialOrder T] in
theorem exists_bound_ht (hG : G.Finite) : ∃ α, ∀ x ∈ G, ht x.1 < α := by
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hG.countable.image fun x ↦ ht x.1)
  exact ⟨Order.succ α, fun x hx ↦
    (hα (mem_image_of_mem (fun x : T × ℕ ↦ ht x.1) hx)).trans_lt (Order.lt_succ _)⟩

theorem Real.finite (h : Real A S K G) : G.Finite := by
  obtain ⟨p, -, hp, -⟩ := h
  exact p.finite.subset (hp ▸ subset_union_right)

/-- There is a countable ordinal such that `m` chains do not meet all the finite sets `G` below
that height. -/
theorem Big.exists_height (hT : IsTree ht) (hS : IsSide ht S) (hb : Big A S K) (m : ℕ) :
    ∃ α, ∀ β : Fin m → Set T, (∀ j, Chained (β j)) →
      ∃ G, Real A S K G ∧ (∀ x ∈ G, ht x.1 < α) ∧ ∀ x ∈ G, ∀ j, x.1 ∉ β j := by
  by_contra! h
  choose β hβ h using h
  let U : Ultrafilter OmegaOne := Ultrafilter.of atTop
  have hU (α : OmegaOne) : ∀ᶠ γ in (U : Filter OmegaOne), α ≤ γ :=
    (Ultrafilter.of_le atTop) (eventually_ge_atTop α)
  let B (j : Fin m) : Set T := {t | ∀ᶠ γ in (U : Filter OmegaOne), t ∈ β γ j}
  obtain ⟨G, hG, hGB⟩ := hb.exists_avoid hT hS (B := range B) (finite_range B) (by
    rintro _ ⟨j, rfl⟩ s hs t ht'
    obtain ⟨γ, h1, h2⟩ := (Eventually.and hs ht').exists
    exact hβ γ j s h1 t h2)
  obtain ⟨α, hα⟩ := exists_bound_ht (ht := ht) hG.finite
  have h1 : ∀ᶠ γ in (U : Filter OmegaOne), ∃ x ∈ G, ∃ j, x.1 ∈ β γ j :=
    (hU α).mono fun γ hγ ↦ h γ G hG fun x hx ↦ (hα x hx).trans_le hγ
  rw [Ultrafilter.eventually_exists_mem_iff hG.finite] at h1
  obtain ⟨x, hx, h1⟩ := h1
  rw [Ultrafilter.eventually_exists_iff] at h1
  obtain ⟨j, h1⟩ := h1
  exact hGB x hx (B j) (mem_range_self j) h1

end TopologyByExample.OpenProblems.Resolved.TreeTails
