/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.ramsey_sets_not_doughnuts: Ramsey sets and doughnuts

The book's paragraph says that there are families with the Ramsey property which fail to have the doughnut
property. Read literally this is refuted by the glossary result `HasRamseyProperty.hasDoughnutProperty`
(the same observation as 4.S.ramsey_implies_doughnut): every family with the Ramsey property has the doughnut
property. The book's statement is therefore an erratum. The intended claim, which is the converse direction
the paragraph is contrasting with (compare 4.S.doughnut_not_ramsey), is that there is a family of infinite
subsets of `ω` with the doughnut property but without the Ramsey property. We formalise that intended claim
as `exists_doughnut_property_not_ramsey_property`, and the literal reading is not stated. The erratum is
logged for review. The remark that the doughnut property is related to other regularity properties, with its
literature pointers, is not formalized (no formal content). No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

open Cardinal

/-- Private: the index type of the diagonal construction, the infinite subsets of `ω`. -/
private abbrev InfIdx := {h : Set ℕ // h.Infinite}

/-- Private: the code of `A` inside an infinite set `g`. It is the image under an enumeration of `g` of
the even numbers together with the odd numbers `2k + 1` for `k ∈ A`. -/
private noncomputable def codeSet (g : Set ℕ) (hg : g.Infinite) (A : Set ℕ) : Set ℕ :=
  (fun n => ((Set.Infinite.natEmbedding g hg n : g) : ℕ)) ''
    {m | (∃ k, m = 2 * k) ∨ (∃ k ∈ A, m = 2 * k + 1)}

private lemma codeSet_subset (g : Set ℕ) (hg : g.Infinite) (A : Set ℕ) : codeSet g hg A ⊆ g := by
  rintro _ ⟨n, _, rfl⟩
  exact (Set.Infinite.natEmbedding g hg n).2

private lemma codeSet_infinite (g : Set ℕ) (hg : g.Infinite) (A : Set ℕ) :
    (codeSet g hg A).Infinite := by
  have hE : Function.Injective (fun n => ((Set.Infinite.natEmbedding g hg n : g) : ℕ)) :=
    fun a b h => (Set.Infinite.natEmbedding g hg).injective (Subtype.val_injective h)
  have hr : (Set.range fun m : ℕ => 2 * m).Infinite :=
    Set.infinite_range_of_injective (fun a b (h : 2 * a = 2 * b) => by omega)
  have hsub : (Set.range fun m : ℕ => 2 * m) ⊆
      {m | (∃ k, m = 2 * k) ∨ (∃ k ∈ A, m = 2 * k + 1)} := by
    rintro _ ⟨m, rfl⟩
    exact Or.inl ⟨m, rfl⟩
  exact (Set.infinite_image_iff (fun a _ b _ h => hE h)).2 (Set.Infinite.mono hsub hr)

private lemma codeSet_injective (g : Set ℕ) (hg : g.Infinite) :
    Function.Injective (codeSet g hg) := by
  intro A B hAB
  have hE : Function.Injective (fun n => ((Set.Infinite.natEmbedding g hg n : g) : ℕ)) :=
    fun a b h => (Set.Infinite.natEmbedding g hg).injective (Subtype.val_injective h)
  have hI : {m | (∃ k, m = 2 * k) ∨ (∃ k ∈ A, m = 2 * k + 1)} =
      {m | (∃ k, m = 2 * k) ∨ (∃ k ∈ B, m = 2 * k + 1)} :=
    Set.image_injective.2 hE hAB
  have key : ∀ C : Set ℕ, ∀ m : ℕ,
      2 * m + 1 ∈ {m | (∃ k, m = 2 * k) ∨ (∃ k ∈ C, m = 2 * k + 1)} ↔ m ∈ C := by
    intro C m
    constructor
    · rintro (⟨k, hk⟩ | ⟨k, hk, hk2⟩)
      · exact absurd hk (by omega)
      · obtain rfl : k = m := by omega
        exact hk
    · intro hm
      exact Or.inr ⟨m, hm, rfl⟩
  ext m
  rw [← key A m, ← key B m, hI]

private lemma codeSet_mem (g : Set ℕ) (hg : g.Infinite) (A : Set ℕ) :
    codeSet g hg A ∈ infSubsets g := by
  rw [mem_infSubsets_nat]
  exact ⟨codeSet_subset g hg A, codeSet_infinite g hg A⟩

private lemma card_set_le_infSubsets (g : Set ℕ) (hg : g.Infinite) :
    #(Set ℕ) ≤ #(infSubsets g) :=
  Cardinal.mk_le_of_injective
    (f := fun A : Set ℕ => (⟨codeSet g hg A, codeSet_mem g hg A⟩ : infSubsets g))
    (fun _ _ h => codeSet_injective g hg (congrArg Subtype.val h))

private lemma mem_infSubsets_of_diff {h x : Set ℕ} (hx : x ∈ infSubsets (h \ {0})) :
    x ∈ infSubsets h := by
  obtain ⟨h1, h2⟩ := (mem_infSubsets_nat _ _).1 hx
  exact (mem_infSubsets_nat _ _).2 ⟨h1.trans Set.sdiff_subset, h2⟩

/-- Private: among any family `X` of size at least the infinite cardinal `κ`, two distinct members
avoid any set `S` of size below `κ`. -/
private lemma exists_fresh_pair {X : Set (Set ℕ)} {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hX : κ ≤ #X)
    (S : Set (Set ℕ)) (hS : #S < κ) :
    ∃ p : Set ℕ × Set ℕ, p.1 ∈ X ∧ p.2 ∈ X ∧ p.1 ∉ S ∧ p.2 ∉ S ∧ p.1 ≠ p.2 := by
  by_contra hcon
  have hsub : (X \ S).Subsingleton := by
    intro x hx y hy
    by_contra hxy
    exact hcon ⟨(x, y), hx.1, hy.1, hx.2, hy.2, hxy⟩
  have hT : #((X \ S : Set (Set ℕ))) ≤ 1 := Cardinal.mk_le_one_iff_set_subsingleton.2 hsub
  have hcov : X ⊆ S ∪ (X \ S) := by
    intro x hx
    by_cases h : x ∈ S
    · exact Or.inl h
    · exact Or.inr ⟨hx, h⟩
  have h1 : #X ≤ #S + #((X \ S : Set (Set ℕ))) :=
    (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le S (X \ S))
  have h2 : #S + #((X \ S : Set (Set ℕ))) < κ :=
    Cardinal.add_lt_of_lt hκ hS (lt_of_le_of_lt hT (lt_of_lt_of_le Cardinal.one_lt_aleph0 hκ))
  exact lt_irrefl κ ((hX.trans h1).trans_lt h2)

/-- Private: the earlier values of a recursion along `r` below the index `a`. -/
private abbrev chosenBelow {α : Type} (r : α → α → Prop) (a : α)
    (ih : (b : α) → r b a → Set ℕ × Set ℕ) : Set (Set ℕ) :=
  {p | ∃ b : α, ∃ hb : r b a, p = (ih b hb).1 ∨ p = (ih b hb).2}

/-- Private: transfinite diagonalisation. Along a well-ordering of a type `α` in which every
initial segment is small, one can choose pairs `(x_a, y_a)` of distinct members of `X a`, such that
all the chosen members are pairwise distinct across different indices. -/
private lemma exists_chosen {α : Type} (r : α → α → Prop) [IsWellOrder α r]
    (X : α → Set (Set ℕ)) (κ : Cardinal) (hκ : ℵ₀ ≤ κ) (hXκ : ∀ a, κ ≤ #(X a))
    (hsmall : ∀ a, #{b // r b a} < κ) :
    ∃ f : α → Set ℕ × Set ℕ,
      (∀ a, (f a).1 ∈ X a ∧ (f a).2 ∈ X a ∧ (f a).1 ≠ (f a).2) ∧
      (∀ a b, a ≠ b → (f a).1 ≠ (f b).1 ∧ (f a).1 ≠ (f b).2 ∧
        (f a).2 ≠ (f b).1 ∧ (f a).2 ≠ (f b).2) := by
  have hlt : ∀ a (ih : (b : α) → r b a → Set ℕ × Set ℕ), #(chosenBelow r a ih) < κ := by
    intro a ih
    have hsub : chosenBelow r a ih ⊆
        Set.range (fun b : {b // r b a} => (ih b.1 b.2).1) ∪
          Set.range (fun b : {b // r b a} => (ih b.1 b.2).2) := by
      rintro p ⟨b, hb, hp | hp⟩
      · exact Or.inl ⟨⟨b, hb⟩, hp.symm⟩
      · exact Or.inr ⟨⟨b, hb⟩, hp.symm⟩
    have hA : #{b // r b a} < κ := hsmall a
    calc #(chosenBelow r a ih)
        ≤ #((Set.range (fun b : {b // r b a} => (ih b.1 b.2).1) ∪
            Set.range (fun b : {b // r b a} => (ih b.1 b.2).2) : Set (Set ℕ))) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(Set.range (fun b : {b // r b a} => (ih b.1 b.2).1)) +
            #(Set.range (fun b : {b // r b a} => (ih b.1 b.2).2)) :=
          Cardinal.mk_union_le _ _
      _ ≤ #{b // r b a} + #{b // r b a} :=
          add_le_add Cardinal.mk_range_le Cardinal.mk_range_le
      _ < κ := Cardinal.add_lt_of_lt hκ hA hA
  choose F hF using fun a (ih : (b : α) → r b a → Set ℕ × Set ℕ) =>
    exists_fresh_pair hκ (hXκ a) (chosenBelow r a ih) (hlt a ih)
  have hwf : WellFounded r := IsWellOrder.wf
  obtain ⟨f, hfix⟩ : ∃ f : α → Set ℕ × Set ℕ, ∀ a, f a = F a (fun b _ => f b) :=
    ⟨WellFounded.fix (C := fun _ => Set ℕ × Set ℕ) hwf F, fun a => WellFounded.fix_eq hwf F a⟩
  have hspec : ∀ a, (f a).1 ∈ X a ∧ (f a).2 ∈ X a ∧ (f a).1 ≠ (f a).2 ∧
      (f a).1 ∉ chosenBelow r a (fun b _ => f b) ∧ (f a).2 ∉ chosenBelow r a (fun b _ => f b) := by
    intro a
    rw [hfix a]
    obtain ⟨h1, h2, h3, h4, h5⟩ := hF a (fun b _ => f b)
    exact ⟨h1, h2, h5, h3, h4⟩
  have hdis : ∀ a b, r b a → (f a).1 ≠ (f b).1 ∧ (f a).1 ≠ (f b).2 ∧
      (f a).2 ≠ (f b).1 ∧ (f a).2 ≠ (f b).2 := by
    intro a b hba
    have hb1 : (f b).1 ∈ chosenBelow r a (fun c _ => f c) := ⟨b, hba, Or.inl rfl⟩
    have hb2 : (f b).2 ∈ chosenBelow r a (fun c _ => f c) := ⟨b, hba, Or.inr rfl⟩
    have ha1 := (hspec a).2.2.2.1
    have ha2 := (hspec a).2.2.2.2
    refine ⟨fun h => ha1 (by rw [h]; exact hb1), fun h => ha1 (by rw [h]; exact hb2),
      fun h => ha2 (by rw [h]; exact hb1), fun h => ha2 (by rw [h]; exact hb2)⟩
  refine ⟨f, fun a => ⟨(hspec a).1, (hspec a).2.1, (hspec a).2.2.1⟩, ?_⟩
  intro a b hab
  rcases trichotomous_of r a b with h | h | h
  · obtain ⟨h1, h2, h3, h4⟩ := hdis b a h
    exact ⟨h1.symm, h3.symm, h2.symm, h4.symm⟩
  · exact absurd h hab
  · exact hdis a b h

/-- Halbeisen 4.S.ramsey_sets_not_doughnuts (intended reading; the book's literal statement is refuted, see
the module docstring). There is a family `𝒜 ⊆ [ω]^ω` with the doughnut property which lacks the Ramsey
property. -/
theorem exists_doughnut_property_not_ramsey_property :
    ∃ 𝒜 : Set (Set ℕ), 𝒜 ⊆ infSubsets (univ : Set ℕ) ∧
      HasDoughnutProperty 𝒜 ∧ ¬ HasRamseyProperty 𝒜 := by
  obtain ⟨r, hwo, hord⟩ := Cardinal.exists_ord_eq InfIdx
  have hsmall : ∀ a, #{b // r b a} < #InfIdx := by
    intro a
    have h1 : Ordinal.typein r a < Cardinal.ord #InfIdx := by
      rw [hord]
      exact Ordinal.typein_lt_type r a
    rw [← Ordinal.card_typein]
    exact Cardinal.lt_ord.1 h1
  have hκ : ℵ₀ ≤ #InfIdx := by
    rw [← Cardinal.mk_nat]
    exact Cardinal.mk_le_of_injective
      (f := fun n : ℕ => (⟨Set.Ici n, Set.Ici_infinite n⟩ : InfIdx))
      (fun a b h => Set.Ici_injective (congrArg Subtype.val h))
  have hXκ : ∀ a : InfIdx, #InfIdx ≤ #(infSubsets (a.1 \ {0})) := fun a =>
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans
      (card_set_le_infSubsets _ (a.2.sdiff (Set.finite_singleton 0)))
  obtain ⟨f, hfprop, hdisj⟩ :=
    exists_chosen r (fun a : InfIdx => infSubsets (a.1 \ {0})) #InfIdx hκ hXκ hsmall
  refine ⟨Set.range fun a => (f a).1, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    have h1 : (f a).1 ∈ infSubsets (a.1 \ {0}) := (hfprop a).1
    obtain ⟨_, h2⟩ := (mem_infSubsets_nat _ _).1 h1
    exact (mem_infSubsets_nat _ _).2 ⟨subset_univ _, h2⟩
  · refine ⟨{0}, univ, ⟨Set.subset_univ _, Set.infinite_univ.sdiff (Set.finite_singleton 0)⟩,
      Or.inr ?_⟩
    ext x
    constructor
    · rintro ⟨hxD, a, rfl⟩
      have hxD' := (mem_doughnut_iff _ _ _).1 hxD
      have h0 : (0 : ℕ) ∈ (f a).1 := hxD'.2.1 (Set.mem_singleton 0)
      have h1 : (f a).1 ∈ infSubsets (a.1 \ {0}) := (hfprop a).1
      have hsub : (f a).1 ⊆ a.1 \ {0} := ((mem_infSubsets_nat _ _).1 h1).1
      exact (hsub h0).2 (Set.mem_singleton 0)
    · intro hx
      simp at hx
  · rw [hasRamseyProperty_iff]
    rintro ⟨h, hh, hcase⟩
    have hinf : h.Infinite := ((mem_infSubsets_nat univ h).1 hh).2
    have hx1 : (f ⟨h, hinf⟩).1 ∈ infSubsets h := mem_infSubsets_of_diff (hfprop ⟨h, hinf⟩).1
    have hy1 : (f ⟨h, hinf⟩).2 ∈ infSubsets h := mem_infSubsets_of_diff (hfprop ⟨h, hinf⟩).2.1
    rcases hcase with hsub | hdis'
    · obtain ⟨b, hb⟩ := hsub hy1
      by_cases hba : b = ⟨h, hinf⟩
      · subst hba
        exact (hfprop _).2.2 hb
      · exact (hdisj b ⟨h, hinf⟩ hba).2.1 hb
    · have hmem : (f ⟨h, hinf⟩).1 ∈ infSubsets h ∩ Set.range fun a => (f a).1 :=
        ⟨hx1, ⟨_, rfl⟩⟩
      rw [hdis'] at hmem
      simp only [Set.mem_empty_iff_false] at hmem

end Halbeisen
