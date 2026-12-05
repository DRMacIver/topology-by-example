/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.S.ultrafilter_forcing_notion: the ultrafilter forcing is a forcing notion

The item introduces the poset `U` of infinite subsets of `ω`, ordered by `x ≤ y` when `y \ x` is finite,
and asserts two things about it: that it is a partially ordered set, and that it is a forcing notion in
the sense of the chapter glossary. The Lean object is the glossary's `UltrafilterForcing`, with the order
`UltrafilterForcing.instPreorder`, and both claims are stated about that named poset.

In the book's terminology (Chapter 14) a partially ordered set is a set with a reflexive and transitive
relation, antisymmetry not being required; this is Mathlib's `Preorder`. The order of `U` is indeed not
antisymmetric: two infinite sets that differ by a finite set lie below each other without being equal.
The first theorem states that the order is reflexive and transitive. The book names `ω` as the weakest
element of `U`; this is stated about the local definition `ultrafilterOmega`. The last theorem is the
forcing-notion clause, stated with the glossary's `IsForcingNotion`.

No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- If `y ⊆ x` then `x ≤ y` in `U`: the difference `y \ x` is empty. -/
private lemma ultrafilter_le_of_subset (x y : UltrafilterForcing) (h : y.1 ⊆ x.1) : x ≤ y := by
  rw [UltrafilterForcing.le_iff, Set.sdiff_eq_empty.mpr h]
  exact Set.finite_empty

/-- Every infinite set `x` of naturals has two disjoint infinite subsets, given by the even and odd
positions of its enumeration. -/
private lemma exists_disjoint_infinite_subsets (x : Set ℕ) (hx : x.Infinite) :
    ∃ y₁ y₂ : Set ℕ, y₁ ⊆ x ∧ y₂ ⊆ x ∧ y₁.Infinite ∧ y₂.Infinite ∧ Disjoint y₁ y₂ := by
  let f : ℕ ↪ x := hx.natEmbedding
  let g : ℕ → ℕ := fun n => (f n : ℕ)
  have hg : Function.Injective g := fun a b hab => f.injective (Subtype.ext hab)
  have hg2 : Function.Injective (fun n : ℕ => g (2 * n)) := by
    intro a b hab
    have h := hg (show g (2 * a) = g (2 * b) from hab)
    omega
  have hg3 : Function.Injective (fun n : ℕ => g (2 * n + 1)) := by
    intro a b hab
    have h := hg (show g (2 * a + 1) = g (2 * b + 1) from hab)
    omega
  refine ⟨Set.range (fun n : ℕ => g (2 * n)), Set.range (fun n : ℕ => g (2 * n + 1)), ?_, ?_,
    Set.infinite_range_of_injective hg2, Set.infinite_range_of_injective hg3, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (f _).2
  · rintro _ ⟨n, rfl⟩
    exact (f _).2
  · rw [Set.disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have h := hg hn
    omega

/-- Two elements of `U` with disjoint underlying sets have no common extension, so they are
incompatible. -/
private lemma incompatible_of_disjoint (x y : UltrafilterForcing) (hd : Disjoint x.1 y.1) :
    Incompatible (· ≤ ·) x y := by
  intro hex
  obtain ⟨z, hz1, hz2⟩ := hex
  have hf1 : (z.1 \ x.1).Finite := (UltrafilterForcing.le_iff x z).mp hz1
  have hf2 : (z.1 \ y.1).Finite := (UltrafilterForcing.le_iff y z).mp hz2
  apply z.2
  refine (hf1.union hf2).subset ?_
  intro a ha
  by_cases h : a ∈ x.1
  · exact Or.inr ⟨ha, fun h' => Set.disjoint_left.mp hd h h'⟩
  · exact Or.inl ⟨ha, h⟩

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a preordered set: its
order is reflexive and transitive. -/
theorem ultrafilterForcing_le_refl_trans :
    (∀ x : UltrafilterForcing, x ≤ x) ∧
      ∀ x y z : UltrafilterForcing, x ≤ y → y ≤ z → x ≤ z :=
  ⟨fun x => le_refl x, fun _ _ _ hxy hyz => le_trans hxy hyz⟩

/-- Halbeisen 15.S.ultrafilter_forcing_notion. Local definition: the condition `ω` of `U`, the infinite
set of all natural numbers. -/
def ultrafilterOmega : UltrafilterForcing :=
  (⟨Set.univ, Set.infinite_univ⟩ : {x : Set ℕ // x.Infinite})

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The book's weakest element of `U` is `ω`: the set `ω`
lies below every condition of `U`, so it is the smallest element. -/
theorem ultrafilterOmega_le (q : UltrafilterForcing) : ultrafilterOmega ≤ q :=
  ultrafilter_le_of_subset ultrafilterOmega q (fun _ _ => Set.mem_univ _)

/-- Halbeisen 15.S.ultrafilter_forcing_notion. The ultrafilter forcing `U` is a forcing notion: it has a
least element, and every condition has two incompatible extensions. The least element is the local
definition `ultrafilterOmega`, and its existence is derived from `ultrafilterOmega_le`. -/
theorem ultrafilterForcing_isForcingNotion : IsForcingNotion UltrafilterForcing := by
  refine ⟨⟨ultrafilterOmega, fun q => ultrafilterOmega_le q⟩, fun p => ?_⟩
  obtain ⟨y₁, y₂, hy₁, hy₂, hi₁, hi₂, hd⟩ := exists_disjoint_infinite_subsets p.1 p.2
  exact ⟨⟨y₁, hi₁⟩, ⟨y₂, hi₂⟩, ultrafilter_le_of_subset p _ hy₁,
    ultrafilter_le_of_subset p _ hy₂,
    incompatible_of_disjoint (⟨y₁, hi₁⟩ : UltrafilterForcing) ⟨y₂, hi₂⟩ hd⟩

end Halbeisen
