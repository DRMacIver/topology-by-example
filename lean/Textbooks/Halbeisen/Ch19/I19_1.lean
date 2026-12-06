/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 19.1: Martin's Axiom and generic filters for small ccc posets

The item asserts that Martin's Axiom is equivalent to a restricted form of itself: it suffices to
find generic filters for ccc posets of size below the continuum, and for families of fewer than
the continuum many open dense sets. Both sides are stated through the glossary: `MA` is the
glossary's Martin's Axiom, and the restricted form is written out with the glossary's `CCC` and
`IsGenericFilter`.

The restricted form carries an extra non-emptiness assumption on the poset, which the book leaves
implicit. Without it the empty poset refutes the restricted form, since a filter is non-empty and
the empty family of dense sets is allowed; the glossary's `MA` already makes this assumption, so
the equivalence is stated for non-empty posets on both sides. This is the only addition to the
book's statement.

The forward direction is a specialisation. For the converse, given a ccc poset `P` and a family
`D` of fewer than the continuum many open dense sets, one picks for each `d ∈ D` a maximal
antichain inside `d`; these are countable by the ccc, so they generate a set `Q ⊆ P` of size below
the continuum which contains them and in which compatible conditions have common extensions inside
`Q`. The antichains remain maximal in `Q`, so the traces of the open dense sets on `Q` are open
dense in `Q`, and the restricted form gives a generic filter on `Q`. Its downward closure in `P` is
the required `D`-generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Auxiliary: a maximal antichain inside a given set of conditions. It is an antichain contained in
`d`, and every element of `d` is compatible with one of its members. Obtained by Zorn's lemma. -/
private theorem exists_maximal_antichain_inside {P : Type} [Preorder P] (d : Set P) :
    ∃ A : Set P, A ⊆ d ∧ Halbeisen.IsForcingAntichain (· ≤ ·) A ∧
      ∀ x ∈ d, ∃ a ∈ A, Halbeisen.Compatible (· ≤ ·) x a := by
  obtain ⟨m, hm⟩ := zorn_subset {B : Set P | B ⊆ d ∧ Halbeisen.IsForcingAntichain (· ≤ ·) B} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨Set.sUnion_subset fun s hs => (hc hs).1, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    intro p hp q hq hpq
    obtain ⟨s, hs, hps⟩ := Set.mem_sUnion.1 hp
    obtain ⟨t, ht, hqt⟩ := Set.mem_sUnion.1 hq
    rcases hchain.total hs ht with h | h
    · exact (hc ht).2 p (h hps) q hqt hpq
    · exact (hc hs).2 p hps q (h hqt) hpq)
  obtain ⟨⟨hmd, hmA⟩, hmax⟩ := hm
  refine ⟨m, hmd, hmA, fun x hx => ?_⟩
  by_contra hcontra
  have hno : ∀ a ∈ m, ¬ Halbeisen.Compatible (· ≤ ·) x a := fun a ha hc => hcontra ⟨a, ha, hc⟩
  have hxm : x ∉ m := fun h => hno x h ⟨x, le_refl x, le_refl x⟩
  have hS : insert x m ∈ {B : Set P | B ⊆ d ∧ Halbeisen.IsForcingAntichain (· ≤ ·) B} := by
    refine ⟨Set.insert_subset_iff.2 ⟨hx, hmd⟩, ?_⟩
    intro p hp q hq hpq
    rcases hp with rfl | hp <;> rcases hq with rfl | hq
    · exact absurd rfl hpq
    · exact hno q hq
    · exact fun ⟨r, h1, h2⟩ => hno p hp ⟨r, h2, h1⟩
    · exact hmA _ hp _ hq hpq
  have hsub : insert x m ⊆ m := hmax hS (Set.subset_insert x m)
  exact hxm (hsub (Set.mem_insert x m))

/-- Auxiliary: a choice function that makes any two conditions with a common extension in `P`
have a common extension in `P` after applying it. -/
private theorem exists_compat_witness {P : Type} [Preorder P] :
    ∃ f : P × P → P, ∀ x : P × P, Halbeisen.Compatible (· ≤ ·) x.1 x.2 →
      x.1 ≤ f x ∧ x.2 ≤ f x := by
  have hfex : ∀ x : P × P, ∃ r : P, Halbeisen.Compatible (· ≤ ·) x.1 x.2 → x.1 ≤ r ∧ x.2 ≤ r := by
    intro x
    by_cases h : Halbeisen.Compatible (· ≤ ·) x.1 x.2
    · obtain ⟨r, h1, h2⟩ := h
      exact ⟨r, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨x.1, fun h' => absurd h' h⟩
  choose f hf using hfex
  exact ⟨f, hf⟩

/-- Auxiliary: the stages of the closure of a set of conditions under a binary operation `f`. -/
private def closureStage {P : Type} (f : P × P → P) (B : Set P) : ℕ → Set P
  | 0 => B
  | n + 1 => closureStage f B n ∪ f '' (closureStage f B n ×ˢ closureStage f B n)

/-- Auxiliary: the union of all stages of the closure. -/
private def closureSet {P : Type} (f : P × P → P) (B : Set P) : Set P :=
  ⋃ n, closureStage f B n

private theorem closureStage_mono {P : Type} (f : P × P → P) (B : Set P) :
    Monotone (closureStage f B) :=
  monotone_nat_of_le_succ fun _ => subset_union_left

private theorem closureStage_subset_closureSet {P : Type} (f : P × P → P) (B : Set P) (n : ℕ) :
    closureStage f B n ⊆ closureSet f B :=
  subset_iUnion (fun n => closureStage f B n) n

/-- Auxiliary: the closure is closed under taking common extensions of compatible pairs. -/
private theorem closureSet_closed {P : Type} [Preorder P] (f : P × P → P) (B : Set P)
    (hf : ∀ x : P × P, Halbeisen.Compatible (· ≤ ·) x.1 x.2 → x.1 ≤ f x ∧ x.2 ≤ f x)
    {p q : P} (hp : p ∈ closureSet f B) (hq : q ∈ closureSet f B)
    (hpq : Halbeisen.Compatible (· ≤ ·) p q) :
    ∃ r ∈ closureSet f B, p ≤ r ∧ q ≤ r := by
  obtain ⟨m, hm⟩ := mem_iUnion.1 hp
  obtain ⟨n, hn⟩ := mem_iUnion.1 hq
  have hpk : p ∈ closureStage f B (max m n) := closureStage_mono f B (le_max_left m n) hm
  have hqk : q ∈ closureStage f B (max m n) := closureStage_mono f B (le_max_right m n) hn
  have hfr : f (p, q) ∈ closureStage f B (max m n + 1) := by
    show f (p, q) ∈ closureStage f B (max m n) ∪ _
    exact mem_union_right _ (mem_image_of_mem f ⟨hpk, hqk⟩)
  exact ⟨f (p, q), closureStage_subset_closureSet f B _ hfr, (hf (p, q) hpq).1, (hf (p, q) hpq).2⟩

/-- Auxiliary: each stage of the closure has cardinality at most `μ`, for infinite `μ`. -/
private theorem closureStage_card_le {P : Type} (f : P × P → P) (B : Set P) {μ : Cardinal.{0}}
    (hμ : Cardinal.aleph0 ≤ μ) (hB : Cardinal.mk B ≤ μ) (n : ℕ) :
    Cardinal.mk (closureStage f B n) ≤ μ := by
  induction n with
  | zero => exact hB
  | succ n ih =>
    have hprod : Cardinal.mk (closureStage f B n ×ˢ closureStage f B n : Set (P × P)) ≤ μ * μ := by
      calc Cardinal.mk (closureStage f B n ×ˢ closureStage f B n : Set (P × P))
          = Cardinal.mk (closureStage f B n × closureStage f B n) :=
            Cardinal.mk_congr (Equiv.Set.prod _ _)
        _ = Cardinal.mk (closureStage f B n) * Cardinal.mk (closureStage f B n) := by
            simp [Cardinal.mk_prod]
        _ ≤ μ * μ := mul_le_mul' ih ih
    show Cardinal.mk (closureStage f B n ∪ f '' (closureStage f B n ×ˢ closureStage f B n) : Set P) ≤ μ
    calc Cardinal.mk (closureStage f B n ∪ f '' (closureStage f B n ×ˢ closureStage f B n) : Set P)
        ≤ Cardinal.mk (closureStage f B n) +
            Cardinal.mk (f '' (closureStage f B n ×ˢ closureStage f B n)) :=
          Cardinal.mk_union_le _ _
      _ ≤ Cardinal.mk (closureStage f B n) +
            Cardinal.mk (closureStage f B n ×ˢ closureStage f B n : Set (P × P)) :=
          add_le_add le_rfl Cardinal.mk_image_le
      _ ≤ μ + μ * μ := add_le_add ih hprod
      _ = μ := by rw [Cardinal.mul_eq_self hμ, Cardinal.add_eq_self hμ]

/-- Auxiliary: the closure has cardinality at most `μ`, for infinite `μ`. -/
private theorem closureSet_card_le {P : Type} (f : P × P → P) (B : Set P) {μ : Cardinal.{0}}
    (hμ : Cardinal.aleph0 ≤ μ) (hB : Cardinal.mk B ≤ μ) :
    Cardinal.mk (closureSet f B) ≤ μ := by
  calc Cardinal.mk (closureSet f B)
      ≤ Cardinal.mk ℕ * ⨆ n, Cardinal.mk (closureStage f B n) :=
        Cardinal.mk_iUnion_le (closureStage f B)
    _ ≤ μ * μ := mul_le_mul'
        (by rw [Cardinal.mk_nat]; exact hμ)
        (ciSup_le' fun n => closureStage_card_le f B hμ hB n)
    _ = μ := Cardinal.mul_eq_self hμ

/-- Halbeisen 19.1. Martin's Axiom is equivalent to the statement that every non-empty ccc poset of
size below the continuum has a generic filter for every family of fewer than the continuum many open
dense subsets. -/
theorem ma_iff_ccc_small_generic_filters :
    MA ↔
      ∀ (P : Type) [Preorder P] [Nonempty P], CCC P → Cardinal.mk P < Cardinal.continuum.{0} →
        ∀ D : Set (Set P), (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) →
          Cardinal.mk D < Cardinal.continuum.{0} → ∃ G : Set P, IsGenericFilter D G := by
  refine ⟨fun hMA P _ _ hP _ D hD hDc => hMA P hP D hD hDc, ?_⟩
  intro hR
  unfold MA
  intro P _ hne hP D hD hDc
  obtain ⟨p0⟩ := hne
  -- A maximal antichain inside each open dense set of the family.
  choose A hA using fun d : Set P => exists_maximal_antichain_inside d
  have hAc : ∀ d ∈ D, (A d).Countable := fun d _ => hP (A d) (hA d).2.1
  obtain ⟨μ, hDμ, hℵμ, hμc⟩ : ∃ μ : Cardinal.{0}, Cardinal.mk D ≤ μ ∧ Cardinal.aleph0 ≤ μ ∧
      μ < Cardinal.continuum.{0} :=
    ⟨max (Cardinal.mk D) Cardinal.aleph0, le_max_left _ _, le_max_right _ _,
      max_lt hDc Cardinal.aleph0_lt_continuum⟩
  -- The base set: the chosen antichains together with one condition.
  obtain ⟨B, hBdef⟩ : ∃ B : Set P, B = ({p0} : Set P) ∪ ⋃ d ∈ D, A d := ⟨_, rfl⟩
  have hU : Cardinal.mk (⋃ d ∈ D, A d) ≤ μ := by
    calc Cardinal.mk (⋃ d ∈ D, A d) ≤ Cardinal.mk D * ⨆ d : D, Cardinal.mk (A d.1) :=
          Cardinal.mk_biUnion_le A D
      _ ≤ μ * μ := mul_le_mul' hDμ
          (ciSup_le' fun d => (Cardinal.mk_le_aleph0_iff.2 (hAc d.1 d.2).to_subtype).trans hℵμ)
      _ = μ := Cardinal.mul_eq_self hℵμ
  have hB : Cardinal.mk B ≤ μ := by
    rw [hBdef]
    calc Cardinal.mk (({p0} : Set P) ∪ ⋃ d ∈ D, A d : Set P)
        ≤ Cardinal.mk ({p0} : Set P) + Cardinal.mk (⋃ d ∈ D, A d) := Cardinal.mk_union_le _ _
      _ ≤ μ + μ := add_le_add
          ((Cardinal.mk_singleton p0).le.trans (Cardinal.one_le_aleph0.trans hℵμ)) hU
      _ = μ := Cardinal.add_eq_self hℵμ
  -- The closure `Q` of `B` under a choice of common extensions.
  obtain ⟨f, hf⟩ := exists_compat_witness (P := P)
  set Q : Set P := closureSet f B with hQdef
  have hBQ : B ⊆ Q := fun x hx => mem_iUnion.2 ⟨0, hx⟩
  have hQc : Cardinal.mk Q ≤ μ := closureSet_card_le f B hℵμ hB
  have hclosed : ∀ {p q : P}, p ∈ Q → q ∈ Q → Halbeisen.Compatible (· ≤ ·) p q →
      ∃ r ∈ Q, p ≤ r ∧ q ≤ r := fun hp hq hpq => closureSet_closed f B hf hp hq hpq
  have hAQ : ∀ d ∈ D, A d ⊆ Q := fun d hd x hx =>
    hBQ (by rw [hBdef]; exact mem_union_right _ (mem_biUnion hd hx))
  have hp0Q : p0 ∈ Q := hBQ (by rw [hBdef]; exact mem_union_left _ (mem_singleton p0))
  have : Nonempty Q := ⟨⟨p0, hp0Q⟩⟩
  have hQlt : Cardinal.mk Q < Cardinal.continuum.{0} := lt_of_le_of_lt hQc hμc
  -- `Q` is ccc, since an antichain of `Q` is an antichain of `P`.
  have hQccc : CCC Q := by
    unfold CCC
    intro S hS
    have himg : (Subtype.val '' S).Countable := by
      apply hP
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy hcomp
      obtain ⟨r, hxr, hyr⟩ := hcomp
      obtain ⟨r', hr'Q, hxr', hyr'⟩ := hclosed x.2 y.2 ⟨r, hxr, hyr⟩
      exact hS x hx y hy (fun h => hxy (congrArg Subtype.val h)) ⟨⟨r', hr'Q⟩, hxr', hyr'⟩
    exact Set.countable_of_injective_of_countable_image Subtype.val_injective.injOn himg
  -- The traces of the open dense sets on `Q`, as a family of open dense subsets of `Q`.
  obtain ⟨E, hEdef⟩ : ∃ E : Set (Set Q),
      E = (fun d : Set P => {q : Q | ∃ a ∈ A d, a ≤ q.1}) '' D := ⟨_, rfl⟩
  have hEc : Cardinal.mk E < Cardinal.continuum.{0} := by
    rw [hEdef]
    exact lt_of_le_of_lt Cardinal.mk_image_le hDc
  have hEup : ∀ S ∈ E, IsUpperSet S ∧ IsCofinal S := by
    rw [hEdef]
    rintro _ ⟨d, hd, rfl⟩
    refine ⟨?_, ?_⟩
    · intro q q' hqq' hq
      obtain ⟨a, ha, haq⟩ := hq
      exact ⟨a, ha, haq.trans (Subtype.coe_le_coe.2 hqq')⟩
    · intro q
      obtain ⟨x, hxd, hqx⟩ := (hD d hd).2 q.1
      obtain ⟨a, ha, r, hxr, har⟩ := (hA d).2.2 x hxd
      obtain ⟨r', hr'Q, hqr', har'⟩ :=
        hclosed q.2 (hAQ d hd ha) ⟨r, hqx.trans hxr, har⟩
      exact ⟨⟨r', hr'Q⟩, ⟨a, ha, har'⟩, hqr'⟩
  obtain ⟨G', hG'⟩ := hR ↥Q hQccc hQlt E hEup hEc
  unfold IsGenericFilter IsPosetFilter at hG'
  obtain ⟨⟨hGne, hGdir, hGlow⟩, hGmeet⟩ := hG'
  refine ⟨{p : P | ∃ q ∈ G', p ≤ q.1}, ?_⟩
  unfold IsGenericFilter IsPosetFilter
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨q, hq⟩ := hGne
    exact ⟨q.1, q, hq, le_rfl⟩
  · rintro x ⟨q1, hq1, hx⟩ y ⟨q2, hq2, hy⟩
    obtain ⟨z, hz, h1, h2⟩ := hGdir q1 hq1 q2 hq2
    exact ⟨z.1, ⟨z, hz, le_rfl⟩, hx.trans (Subtype.coe_le_coe.2 h1),
      hy.trans (Subtype.coe_le_coe.2 h2)⟩
  · intro b a hba ha
    obtain ⟨q, hq, haq⟩ := ha
    exact ⟨q, hq, hba.trans haq⟩
  · intro d hd
    have hmem : {q : Q | ∃ a ∈ A d, a ≤ q.1} ∈ E := by
      rw [hEdef]
      exact ⟨d, hd, rfl⟩
    obtain ⟨q, hqG, a, ha, haq⟩ := hGmeet _ hmem
    exact ⟨a, ⟨q, hqG, haq⟩, (hA d).1 ha⟩

end Halbeisen
