/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.11: two further characterisations of P-points

The item gives two conditions on a free ultrafilter, each a property of families of its members, and says they
are equivalent to being a P-point. The first asks for a single member almost contained in every member of a
countable family; the second asks for a function and a member of the ultrafilter whose complement-type
truncations lie inside the family's members. The three conditions are stated together as a list of propositions
with `List.TFAE`. A family `{x_n : n ∈ ω}` is a sequence `ℕ → Set ℕ`, and the book's `x ⊆* x_n` is
`AlmostSubset x (x_fam n)`. The book's `x ∖ f(n)`, where `f(n)` stands for the set `{0, …, f(n) - 1}`, is
`x \ Set.Iio (f n)`. The P-point condition is the glossary predicate `IsPPointUltrafilter`, which already
includes freeness; the freeness of `U` is the book's standing hypothesis for this item.

The book leaves the proof to the reader. The argument used here sorts the points of `ω` by their first failure
to lie in the family: the piece with index `j` holds the points that lie in the first `j` terms and not in the
`j`-th term, and the points lying in every term are added to the first piece. This indexed partition turns the
P-point property into the almost-containment condition, and the truncation condition is obtained from the
almost-containment condition by bounding the finite exceptional sets. No degenerate-case hypothesis is added and
no reading choice is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The piece of the first-failure partition of a family `x`, with index `j`: the points lying in the first `j`
terms and missing the `j`-th term, together with, for `j = 0`, the points lying in every term. -/
private def firstFailPiece (x : ℕ → Set ℕ) (j : ℕ) : Set ℕ :=
  {m | (∀ i < j, m ∈ x i) ∧ (m ∉ x j ∨ (j = 0 ∧ ∀ i, m ∈ x i))}

private lemma firstFailPiece_disjoint (x : ℕ → Set ℕ) {j k : ℕ} (hjk : j < k) :
    firstFailPiece x j ∩ firstFailPiece x k = ∅ := by
  ext a
  constructor
  · rintro ⟨⟨_, hj2⟩, hk1, hk2⟩
    have hakj : a ∈ x j := hk1 j hjk
    rcases hj2 with h | ⟨hj0, hall⟩
    · exact (h hakj).elim
    · rcases hk2 with h | ⟨hk0, _⟩
      · exact (h (hall k)).elim
      · omega
  · intro h
    simp at h

private lemma firstFailPiece_exists_le (x : ℕ → Set ℕ) (a k : ℕ) (hk : a ∉ x k) :
    ∃ j ≤ k, a ∈ firstFailPiece x j := by
  classical
  have hex : ∃ i, a ∉ x i := ⟨k, hk⟩
  refine ⟨Nat.find hex, Nat.find_min' hex hk, ?_⟩
  refine ⟨fun i hi => ?_, Or.inl (Nat.find_spec hex)⟩
  by_contra h
  exact Nat.find_min hex hi h

private lemma firstFailPiece_cover (x : ℕ → Set ℕ) (a : ℕ) : ∃ j, a ∈ firstFailPiece x j := by
  by_cases h : ∀ i, a ∈ x i
  · exact ⟨0, fun i hi => absurd hi (Nat.not_lt_zero i), Or.inr ⟨rfl, h⟩⟩
  · obtain ⟨k, hk⟩ := not_forall.mp h
    obtain ⟨j, _, hj⟩ := firstFailPiece_exists_le x a k hk
    exact ⟨j, hj⟩

private lemma firstFailPiece_isIndexedPartition (x : ℕ → Set ℕ) :
    IsIndexedPartition (firstFailPiece x) := by
  refine ⟨?_, fun m n hmn => ?_⟩
  · ext a
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    exact firstFailPiece_cover x a
  · rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact firstFailPiece_disjoint x h
    · rw [Set.inter_comm]
      exact firstFailPiece_disjoint x h

/-- Halbeisen 11.11. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; for every
sequence of members of `U` there is a member `x` of `U` that is almost contained in each term of the sequence;
and for every sequence of members of `U` there are a function `f : ℕ → ℕ` and a member `x` of `U` such that
`x` minus the initial segment of length `f n` is contained in the `n`-th term, for every `n`. -/
theorem isPPointUltrafilter_tfae_family (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsPPointUltrafilter U,
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n),
        ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
          ∃ f : ℕ → ℕ, ∃ x ∈ U, ∀ n, x \ Set.Iio (f n) ⊆ x_fam n ] := by
  tfae_have 1 → 2 := by
    intro hP x_fam hfam
    unfold IsPPointUltrafilter at hP
    obtain ⟨-, hpart⟩ := hP
    rcases hpart (firstFailPiece x_fam) (firstFailPiece_isIndexedPartition x_fam) with
      ⟨n, hn, -⟩ | ⟨x, hxU, hxfin⟩
    · by_cases hn0 : n = 0
      · subst hn0
        refine ⟨x_fam 0 ∩ firstFailPiece x_fam 0, Filter.inter_mem (hfam 0) hn, fun k => ?_⟩
        unfold AlmostSubset
        have hempty : (x_fam 0 ∩ firstFailPiece x_fam 0) \ x_fam k = ∅ := by
          ext a
          constructor
          · rintro ⟨⟨ha0, _, hcase⟩, hak⟩
            rcases hcase with h | ⟨_, hall⟩
            · exact (h ha0).elim
            · exact (hak (hall k)).elim
          · intro h
            simp at h
        rw [hempty]
        exact Set.finite_empty
      · exfalso
        have hinter : firstFailPiece x_fam n ∩ x_fam n = ∅ := by
          ext a
          constructor
          · rintro ⟨⟨_, hcase⟩, han⟩
            rcases hcase with h | ⟨h0, _⟩
            · exact (h han).elim
            · exact (hn0 h0).elim
          · intro h
            simp at h
        have hbot := Filter.inter_mem hn (hfam n)
        rw [hinter] at hbot
        exact Filter.empty_notMem (U : Filter ℕ) hbot
    · refine ⟨x, hxU, fun k => ?_⟩
      unfold AlmostSubset
      refine Set.Finite.subset
        (Set.Finite.biUnion (Set.finite_Iic k) fun j _ => hxfin j) ?_
      intro a ha
      obtain ⟨hax, hak⟩ := ha
      obtain ⟨j, hjk, hj⟩ := firstFailPiece_exists_le x_fam a k hak
      exact Set.mem_iUnion₂.mpr ⟨j, Set.mem_Iic.mpr hjk, hax, hj⟩
  tfae_have 2 → 1 := by
    intro h
    unfold IsPPointUltrafilter
    refine ⟨hU, fun u hu => ?_⟩
    unfold IsIndexedPartition at hu
    obtain ⟨-, hdisj⟩ := hu
    by_cases hex : ∃ n, u n ∈ U
    · obtain ⟨n, hn⟩ := hex
      refine Or.inl ⟨n, hn, fun m hm => ?_⟩
      by_contra hne
      have hmem : u m ∩ u n ∈ U := Filter.inter_mem hm hn
      rw [hdisj m n hne] at hmem
      exact Filter.empty_notMem (U : Filter ℕ) hmem
    · have hnot : ∀ n, u n ∉ U := fun n h' => hex ⟨n, h'⟩
      have hcompl : ∀ n, (u n)ᶜ ∈ U := fun n => Ultrafilter.compl_mem_iff_notMem.mpr (hnot n)
      obtain ⟨x, hxU, hx⟩ := h (fun n => (u n)ᶜ) hcompl
      refine Or.inr ⟨x, hxU, fun n => ?_⟩
      have hn := hx n
      unfold AlmostSubset at hn
      rwa [Set.sdiff_compl] at hn
  tfae_have 2 → 3 := by
    intro h x_fam hfam
    obtain ⟨x, hxU, hx⟩ := h x_fam hfam
    have hfin : ∀ n, (x \ x_fam n).Finite := fun n => hx n
    have hb : ∀ n, ∃ M : ℕ, ∀ y ∈ x \ x_fam n, y < M := fun n => by
      obtain ⟨M, hM⟩ := (hfin n).bddAbove
      exact ⟨M + 1, fun y hy => Nat.lt_succ_of_le (hM hy)⟩
    choose f hf using hb
    refine ⟨f, x, hxU, fun n => ?_⟩
    intro y hy
    by_contra hyn
    exact hy.2 (hf n y ⟨hy.1, hyn⟩)
  tfae_have 3 → 2 := by
    intro h x_fam hfam
    obtain ⟨f, x, hxU, hx⟩ := h x_fam hfam
    refine ⟨x, hxU, fun n => ?_⟩
    unfold AlmostSubset
    refine (Set.finite_Iio (f n)).subset ?_
    intro y hy
    by_contra hlt
    exact hy.2 (hx n ⟨hy.1, hlt⟩)
  tfae_finish

end Halbeisen
