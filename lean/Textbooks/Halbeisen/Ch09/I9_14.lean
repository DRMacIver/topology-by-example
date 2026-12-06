/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch04.I4_0
import Halbeisen.Ch09.I9_5

/-!
# Halbeisen 9.14: a mad family of size continuum whose members are homogeneous for a given colouring

The item states that for every 2-colouring of the 2-element subsets of `ω` there is a mad family of
cardinality `𝔠` each of whose members is homogeneous for the colouring. The colouring is a total function
`Finset ℕ → Fin 2`, of which only the values on two-element sets are used; homogeneity is the glossary's
`IsHomogeneous` with `n = 2`, and the mad family is the glossary's `IsMADFamily`. The book's homogeneity
carries an infiniteness condition that the glossary notion drops, so the statement restores it explicitly
for each member (`H.Infinite`); the members of a mad family are infinite in any case.

The proof follows the book's idea. Starting from a mad family of size `𝔠` (Halbeisen 9.5), Ramsey's theorem
(Halbeisen 4.0) replaces each member by an infinite homogeneous subset; these still form an almost disjoint
family of size `𝔠`. The book then extends this family one set at a time through a transfinite enumeration of
the remaining infinite sets. Here that step is replaced by Zorn's lemma applied to the almost disjoint families
of homogeneous sets that contain the Ramsey family, which gives a maximal such family directly. Maximality
among all almost disjoint families follows from Ramsey's theorem applied to a set that is almost disjoint from
the family. Cardinality `𝔠` is forced by the containment of the Ramsey family and the bound by the power set
of `ω`.

No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The union of a nonempty chain of almost disjoint families of infinite subsets of `ω` is again an almost
disjoint family. Any two distinct members lie in one link of the chain, which is almost disjoint. -/
private lemma almostDisjoint_sUnion_of_chain {c : Set (Set (Set ℕ))} (hc : IsChain (· ⊆ ·) c)
    (hAD : ∀ s ∈ c, IsAlmostDisjointFamily s) : IsAlmostDisjointFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
    exact (hAD s hs).1 hxs
  · intro x hx y hy hne
    obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
    obtain ⟨t, ht, hyt⟩ := Set.mem_sUnion.1 hy
    rcases hc.total hs ht with hst | hst
    · exact (hAD t ht).2 x (hst hxs) y hyt hne
    · exact (hAD s hs).2 x hxs y (hst hyt) hne

/-- Halbeisen 9.14. For every colouring `π` of the 2-element subsets of `ω` with two colours there is a mad
family `A` of cardinality `𝔠` each of whose members is an infinite set homogeneous for `π`. -/
theorem exists_mad_family_homogeneous_for_colouring (π : Finset ℕ → Fin 2) :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧
      ∀ H ∈ A, H.Infinite ∧ IsHomogeneous π 2 H := by
  -- A mad family `A₀` of size `𝔠` supplies an almost disjoint family of size `𝔠`.
  obtain ⟨A₀, hA₀mad, hA₀card⟩ := exists_mad_family_card_continuum
  have hA₀sub : A₀ ⊆ infSubsets (Set.univ : Set ℕ) := hA₀mad.2.1.1
  have hA₀AD : IsAlmostDisjointFamily A₀ := hA₀mad.2.1
  -- Ramsey's theorem gives each member an infinite homogeneous subset.
  have hex : ∀ A ∈ A₀, ∃ H, H ∈ infSubsets A ∧ IsHomogeneous π 2 H := by
    intro A hA
    exact exists_infSubset_homogeneous 2 2 (by norm_num) A (hA₀sub hA) π
  choose! g hg using hex
  have hgsub : ∀ A ∈ A₀, g A ⊆ A ∧ (g A).Infinite := fun A hA =>
    (mem_infSubsets_nat A (g A)).1 (hg A hA).1
  have hghom : ∀ A ∈ A₀, IsHomogeneous π 2 (g A) := fun A hA => (hg A hA).2
  -- The Ramsey subsets are pairwise distinct, since they are almost disjoint and infinite.
  have hginj : Set.InjOn g A₀ := by
    intro A hA B hB hAB
    by_contra hne
    have hfin : (A ∩ B).Finite := hA₀AD.2 A hA B hB hne
    have hsub : g A ⊆ A ∩ B := fun n hn =>
      ⟨(hgsub A hA).1 hn, (hgsub B hB).1 (hAB ▸ hn)⟩
    exact (hgsub A hA).2 (hfin.subset hsub)
  have hA₁card : #(g '' A₀) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq_of_injOn g A₀ hginj, hA₀card]
  have hA₁mem : ∀ x ∈ g '' A₀, x ∈ infSubsets (Set.univ : Set ℕ) ∧ IsHomogeneous π 2 x := by
    rintro x ⟨A, hA, rfl⟩
    exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, (hgsub A hA).2⟩, hghom A hA⟩
  have hA₁AD : IsAlmostDisjointFamily (g '' A₀) := by
    refine ⟨fun x hx => (hA₁mem x hx).1, ?_⟩
    rintro x ⟨A, hA, rfl⟩ y ⟨B, hB, rfl⟩ hne
    have hAB : A ≠ B := fun h => hne (congrArg g h)
    exact Set.Finite.subset (hA₀AD.2 A hA B hB hAB)
      (Set.inter_subset_inter (hgsub A hA).1 (hgsub B hB).1)
  have hA₁inf : (g '' A₀).Infinite := by
    rw [← Set.infinite_coe_iff, Cardinal.infinite_iff, hA₁card]
    exact Cardinal.aleph0_le_continuum
  -- Zorn's lemma: a maximal almost disjoint family of homogeneous sets containing the Ramsey family.
  have hub : ∀ c ⊆ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
        ∀ x ∈ B, IsHomogeneous π 2 x},
      IsChain (· ⊆ ·) c → c.Nonempty →
        ∃ ub ∈ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
          ∀ x ∈ B, IsHomogeneous π 2 x}, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    have hs0' : IsAlmostDisjointFamily s0 ∧ g '' A₀ ⊆ s0 ∧ ∀ x ∈ s0, IsHomogeneous π 2 x := hcS hs0
    refine ⟨⋃₀ c, ⟨almostDisjoint_sUnion_of_chain hchain (fun s hs => (hcS hs).1), ?_, ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    · exact hs0'.2.1.trans (Set.subset_sUnion_of_mem hs0)
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
      have hs' : IsAlmostDisjointFamily s ∧ g '' A₀ ⊆ s ∧ ∀ x ∈ s, IsHomogeneous π 2 x := hcS hs
      exact hs'.2.2 x hxs
  obtain ⟨m, hA₁m, hmax⟩ := zorn_subset_nonempty _ hub (g '' A₀)
    ⟨hA₁AD, subset_rfl, fun x hx => (hA₁mem x hx).2⟩
  have hmS : IsAlmostDisjointFamily m ∧ g '' A₀ ⊆ m ∧ ∀ x ∈ m, IsHomogeneous π 2 x := hmax.1
  have hmcard : #m = Cardinal.continuum := by
    apply le_antisymm
    · have h1 : #m ≤ #(Set.univ : Set (Set ℕ)) := Cardinal.mk_le_mk_of_subset (Set.subset_univ m)
      rw [Cardinal.mk_univ, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0] at h1
      exact h1
    · calc Cardinal.continuum = #(g '' A₀) := hA₁card.symm
        _ ≤ #m := Cardinal.mk_le_mk_of_subset hA₁m
  have hmad : IsMADFamily m := by
    refine ⟨Set.Infinite.mono hA₁m hA₁inf, hmS.1, ?_⟩
    intro A' hA' hmA'
    by_contra hne
    have hex' : ∃ x ∈ A', x ∉ m := by
      by_contra h
      exact hne (Set.Subset.antisymm (fun x hx => by_contra fun hxm => h ⟨x, hx, hxm⟩) hmA')
    obtain ⟨x, hxA', hxm⟩ := hex'
    have hxinf : x ∈ infSubsets (Set.univ : Set ℕ) := hA'.1 hxA'
    -- Ramsey's theorem gives an infinite homogeneous subset `H` of `x`.
    obtain ⟨H, hH, hHhom⟩ := exists_infSubset_homogeneous 2 2 (by norm_num) x hxinf π
    have hHx : H ⊆ x := ((mem_infSubsets_nat x H).1 hH).1
    have hHinf : H.Infinite := ((mem_infSubsets_nat x H).1 hH).2
    have hHuniv : H ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ H).2 ⟨subset_univ _, hHinf⟩
    have hxy : ∀ y ∈ m, AlmostDisjoint x y := fun y hy =>
      hA'.2 x hxA' y (hmA' hy) (fun h => hxm (by rw [h]; exact hy))
    have hHy : ∀ y ∈ m, AlmostDisjoint H y := fun y hy =>
      Set.Finite.subset (hxy y hy) (Set.inter_subset_inter hHx (subset_refl y))
    -- `H` is not already in `m`: otherwise `x ∩ H = H` would be finite.
    have hHm : H ∉ m := by
      intro hHm
      have hne : x ≠ H := by
        intro h
        subst h
        exact hxm hHm
      have hfin : (x ∩ H).Finite := hA'.2 x hxA' H (hmA' hHm) hne
      rw [Set.inter_eq_right.mpr hHx] at hfin
      exact hHinf hfin
    -- Adding `H` gives a strictly larger member of the family of homogeneous almost disjoint families.
    have hBS : insert H m ∈ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
        ∀ x ∈ B, IsHomogeneous π 2 x} := by
      refine ⟨⟨?_, ?_⟩, hA₁m.trans (Set.subset_insert H m), ?_⟩
      · intro y hy
        rcases Set.mem_insert_iff.1 hy with h1 | h1
        · rw [h1]; exact hHuniv
        · exact hmS.1.1 h1
      · intro y hy z hz hyz
        rcases Set.mem_insert_iff.1 hy with h1 | h1 <;>
          rcases Set.mem_insert_iff.1 hz with h2 | h2
        · exact absurd (h1.trans h2.symm) hyz
        · rw [h1]; exact hHy z h2
        · rw [h2, AlmostDisjoint, Set.inter_comm]; exact hHy y h1
        · exact hmS.1.2 y h1 z h2 hyz
      · intro y hy
        rcases Set.mem_insert_iff.1 hy with h1 | h1
        · rw [h1]; exact hHhom
        · exact hmS.2.2 y h1
    have hle : insert H m ⊆ m := hmax.2 hBS (Set.subset_insert H m)
    exact hHm (hle (Set.mem_insert H m))
  refine ⟨m, hmad, hmcard, ?_⟩
  intro H hH
  have hHsub : H ∈ infSubsets (Set.univ : Set ℕ) := hmad.2.1.1 hH
  exact ⟨((mem_infSubsets_nat _ H).1 hHsub).2, hmS.2.2 H hH⟩

end Halbeisen
