/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.5: K-Lusin sets of size 𝔠 and the cardinals 𝔟 and 𝔡

The item says that a K-Lusin set of cardinality 𝔠 forces two equalities among the cardinal characteristics
of the Baire space: the bounding number 𝔟 is ω₁ and the dominating number 𝔡 is 𝔠. The statement is split into
its two claims, one theorem each, both assuming the existence of such a set. The Lean notions are
`IsKLusinSet` (K-Lusin set), `boundingNumber` and `dominatingNumber` from the glossary, with ω₁ written as
`Cardinal.aleph 1` and 𝔠 as `Cardinal.continuum`.

The proofs use one counting fact about a K-Lusin set `X`. Every set `{f | f <* g}` is covered by countably
many compact boxes `{f | ∀ n, f n ≤ F n}`, each of which meets `X` in a countable set, so `X` meets each
such set in a countable set. Both claims follow from this fact: an uncountable subset of `X` cannot be
bounded by a single function, and a family of fewer than 𝔠 functions cannot dominate all of `X`.

No hypothesis is added and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- A box of functions bounded pointwise by `F`: the compact set `{f | ∀ n, f n ≤ F n}`. -/
private def boxSet (F : ℕ → ℕ) : Set (ℕ → ℕ) :=
  Set.pi Set.univ fun n => Set.Iic (F n)

/-- Every box is compact in the Baire space, since each coordinate ranges over a finite set. -/
private lemma isBaireCompact_boxSet (F : ℕ → ℕ) : IsBaireCompact (boxSet F) := by
  refine isBaireCompact_of_isCompact ?_
  unfold boxSet
  exact isCompact_univ_pi fun n => (Set.finite_Iic (F n)).isCompact

/-- The functions eventually strictly below `g` lie in a countable union of boxes: for a cut-off point `N`
and a bound `b` on the finitely many coordinates before `N`, bound the coordinates before `N` by `b` and
the rest by `g`. -/
private lemma eventuallyLT_subset_union (g : ℕ → ℕ) :
    {f : ℕ → ℕ | EventuallyLT f g} ⊆
      ⋃ p : ℕ × ℕ, boxSet (fun n => if n < p.1 then p.2 else g n) := by
  intro f hf
  unfold EventuallyLT at hf
  obtain ⟨N, hN⟩ := hf
  refine mem_iUnion.2 ⟨(N, (Finset.range N).sup f), ?_⟩
  simp only [boxSet, mem_univ_pi, mem_Iic]
  intro n
  split_ifs with h
  · exact Finset.le_sup (Finset.mem_range.2 h)
  · exact (hN n (not_lt.1 h)).le

/-- For a K-Lusin set `X` and any `g`, the points of `X` eventually strictly below `g` form a countable set. -/
private lemma countable_inter_eventuallyLT {X : Set (ℕ → ℕ)} (hX : IsKLusinSet X) (g : ℕ → ℕ) :
    (X ∩ {f : ℕ → ℕ | EventuallyLT f g}).Countable := by
  refine (Set.countable_iUnion fun p : ℕ × ℕ =>
    hX.2 (boxSet (fun n => if n < p.1 then p.2 else g n))
      (isBaireCompact_boxSet _)).mono ?_
  intro f hf
  obtain ⟨p, hp⟩ := mem_iUnion.1 (eventuallyLT_subset_union g hf.2)
  exact mem_iUnion.2 ⟨p, hf.1, hp⟩

/-- A countable family of functions is bounded: some `f` eventually dominates each member. -/
private lemma exists_bound_of_countable {B : Set (ℕ → ℕ)} (hB : B.Countable) :
    ∃ f : ℕ → ℕ, ∀ g ∈ B, EventuallyLT g f := by
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.1 hB
  refine ⟨fun k => (Finset.range (k + 1)).sup (fun i => e i k) + 1, ?_⟩
  intro g hg
  obtain ⟨i, rfl⟩ := he hg
  unfold EventuallyLT
  refine ⟨i, fun k hk => ?_⟩
  have h1 : e i k ≤ (Finset.range (k + 1)).sup (fun j => e j k) :=
    Finset.le_sup (f := fun j => e j k) (Finset.mem_range.2 (by omega))
  dsimp only
  omega

/-- A K-Lusin set has cardinality strictly above `ℵ₀`. -/
private lemma aleph0_lt_mk_of_kLusinSet {X : Set (ℕ → ℕ)} (hX : IsKLusinSet X) : Cardinal.aleph0 < #X := by
  have hnot : ¬ #X ≤ Cardinal.aleph0 := fun hle => hX.1 (Cardinal.le_aleph0_iff_set_countable.1 hle)
  exact not_le.1 hnot

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the bounding number 𝔟 is ω₁. -/
theorem boundingNumber_eq_aleph_one_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    boundingNumber = Cardinal.aleph 1 := by
  obtain ⟨X, hX, hXc⟩ := h
  have h1 : Cardinal.aleph 1 ≤ #X := Cardinal.aleph_one_le_iff.2 (aleph0_lt_mk_of_kLusinSet hX)
  obtain ⟨Y, hYX, hYc⟩ := Cardinal.le_mk_iff_exists_subset.1 h1
  have hYunc : ¬ Y.Countable := fun hc => by
    have h2 := Cardinal.le_aleph0_iff_set_countable.2 hc
    rw [hYc] at h2
    exact absurd h2 (not_le.2 Cardinal.aleph0_lt_aleph_one)
  apply le_antisymm
  · have hU : IsUnboundedFamily Y := by
      intro f
      by_contra hcon
      simp only [not_exists, not_and, not_not] at hcon
      apply hYunc
      refine (countable_inter_eventuallyLT hX f).mono ?_
      intro g hg
      exact ⟨hYX hg, hcon g hg⟩
    have h3 := boundingNumber_le_of_witness hU
    rwa [hYc] at h3
  · unfold boundingNumber
    refine le_csInf ?_ ?_
    · exact ⟨_, Set.univ, isUnboundedFamily_univ, rfl⟩
    rintro κ ⟨B, hB, rfl⟩
    rw [Cardinal.aleph_one_le_iff]
    by_contra hle
    have hle' : #B ≤ Cardinal.aleph0 := not_lt.1 hle
    obtain ⟨f, hf⟩ := exists_bound_of_countable (Cardinal.le_aleph0_iff_set_countable.1 hle')
    obtain ⟨g, hg, hng⟩ := hB f
    exact hng (hf g hg)

/-- Halbeisen 29.5. Assuming a K-Lusin subset of the Baire space of size 𝔠 exists, the dominating number 𝔡 is 𝔠. -/
theorem dominatingNumber_eq_continuum_of_exists_kLusinSet_card_continuum
    (h : ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk X = Cardinal.continuum) :
    dominatingNumber = Cardinal.continuum := by
  obtain ⟨X, hX, hXc⟩ := h
  apply le_antisymm dominatingNumber_le_continuum
  unfold dominatingNumber
  refine le_csInf ?_ ?_
  · exact ⟨_, Set.univ, isDominatingFamily_univ, rfl⟩
  rintro κ ⟨D, hD, rfl⟩
  by_contra hlt
  have hlt' : #D < Cardinal.continuum := not_le.1 hlt
  let A : (ℕ → ℕ) → Set (ℕ → ℕ) := fun g => X ∩ {f : ℕ → ℕ | EventuallyLT f g}
  have hsub : X ⊆ ⋃ g ∈ D, A g := by
    intro f hf
    obtain ⟨g, hg, hfg⟩ := hD f
    exact mem_biUnion hg ⟨hf, hfg⟩
  have hcard : #X ≤ #D * Cardinal.aleph0 := by
    calc #X ≤ #(⋃ g ∈ D, A g : Set (ℕ → ℕ)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #D * ⨆ g : D, #(A g.val : Set (ℕ → ℕ)) := Cardinal.mk_biUnion_le A D
      _ ≤ #D * Cardinal.aleph0 := by
        gcongr
        exact ciSup_le' fun g => Cardinal.le_aleph0_iff_set_countable.2 (countable_inter_eventuallyLT hX g.val)
  have hbound : #X ≤ max (max #D Cardinal.aleph0) Cardinal.aleph0 :=
    hcard.trans (Cardinal.mul_le_max _ _)
  have hlt' := lt_of_le_of_lt hbound
    (max_lt (max_lt hlt' Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum)
  rw [hXc] at hlt'
  exact lt_irrefl _ hlt'

end Halbeisen
