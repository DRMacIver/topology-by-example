/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileKatetov
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# A sufficient condition for Katětov maximality of a uniform MAD family

For each uncountable collection of positive sets, suppose a single ideal
element has infinite intersection with infinitely many of them. This leaves
at most countably many exceptional rows of a second MAD family whose images
under a reduction are positive. A diagonal argument then reverses the
reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.ProfileKatetov

open RecentProgress3Part2 Solutions.TbeOp0201

/-- One ideal member meets infinitely many sets of each uncountable collection
of positive sets in infinite subsets. -/
def UncountableHits (A : Set (Set ℕ)) : Prop :=
  ∀ C : Set (Set ℕ), ¬ C.Countable → (∀ x ∈ C, ¬ InIdeal A x) →
    ∃ Y, InIdeal A Y ∧ {x ∈ C | (Y ∩ x).Infinite}.Infinite

variable {A B : Set (Set ℕ)} {f : ℕ → ℕ}

private lemma finite_rows (hb : IsMADFamily B) {Y : Set ℕ} (hy : InIdeal B Y) :
    {b ∈ B | (Y ∩ b).Infinite}.Finite := by
  obtain ⟨F, hf, hs⟩ := hy
  exact F.finite_toSet.subset fun _ h ↦ by_contra fun hn ↦
    h.2 (finite_inter_of_ad (mad_pairwiseAD hb) hf hs h.1 hn)

private lemma finite_images (hb : IsMADFamily B)
    (hf : ∀ x, InIdeal A x → InIdeal B (f ⁻¹' x)) {Y : Set ℕ} (hy : InIdeal A Y) :
    {b ∈ B | (Y ∩ f '' b).Infinite}.Finite := by
  apply (finite_rows hb (hf _ hy)).subset
  rintro b ⟨h, hi⟩
  refine ⟨h, fun hfin ↦ hi ((hfin.image f).subset ?_)⟩
  rintro _ ⟨hy, n, hn, rfl⟩
  exact ⟨n, ⟨hy, hn⟩, rfl⟩

private lemma exceptional (ha : IsMADFamily A) (hb : IsMADFamily B) (hu : UncountableHits A)
    (hf : ∀ x, InIdeal A x → InIdeal B (f ⁻¹' x)) :
    {b ∈ B | ¬ InIdeal A (f '' b)}.Countable := by
  let E := {b ∈ B | ¬ InIdeal A (f '' b)}
  let C := (fun b ↦ f '' b) '' E
  have hpos (x) (hx : x ∈ C) : ¬ InIdeal A x := by
    obtain ⟨b, hb, rfl⟩ := hx
    exact hb.2
  have hc : C.Countable := by
    by_contra hn
    obtain ⟨Y, hy, hi⟩ := hu C hn hpos
    apply hi
    apply ((finite_images hb hf hy).image fun a ↦ f '' a).subset
    rintro _ ⟨⟨b, he, rfl⟩, h⟩
    exact ⟨b, ⟨he.1, h⟩, rfl⟩
  have fiber (x) (hx : x ∈ C) : {b ∈ B | f '' b = x}.Finite := by
    obtain ⟨a, hA, hi⟩ := mad_exists_infinite_inter ha (infinite_of_not_inIdeal (hpos _ hx))
    apply (finite_images hb hf (inIdeal_of_mem hA)).subset
    rintro b ⟨hB, rfl⟩
    exact ⟨hB, by rwa [inter_comm]⟩
  apply (hc.biUnion fun x h ↦ (fiber x h).countable).mono
  exact fun b he ↦ mem_iUnion₂.mpr ⟨f '' b, ⟨b, he, rfl⟩, he.1, rfl⟩

private lemma many (ha : IsMADFamily A) (hb : IsMADFamily B)
    (hf : ∀ x, InIdeal A x → InIdeal B (f ⁻¹' x)) {E : Set (Set ℕ)} (he : E.Countable) :
    {a ∈ A | ∃ b ∈ B, b ∉ E ∧ (a ∩ f '' b).Infinite}.Infinite := by
  let S := {a ∈ A | ∃ b ∈ B, b ∉ E ∧ (a ∩ f '' b).Infinite}
  intro hs
  have hsmall (n : ℕ) : InIdeal A {n} := inIdeal_of_finite (finite_singleton n)
  let P (n : ℕ) := {b ∈ B | ((f ⁻¹' {n}) ∩ b).Infinite}
  have hp : (⋃ n, P n).Countable :=
    countable_iUnion fun n ↦ (finite_rows hb (hf _ (hsmall n))).countable
  have hc : B.Countable := by
    apply ((he.union hp).union (hs.countable.biUnion fun a h ↦
      (finite_images hb hf (inIdeal_of_mem h.1)).countable)).mono
    intro b hb'
    by_cases hE : b ∈ E
    · exact Or.inl (Or.inl hE)
    by_cases hi : (f '' b).Finite
    · left
      right
      by_contra hn
      apply hb.2.1.1 _ hb'
      have hfin (n : ℕ) (_ : n ∈ f '' b) : ((f ⁻¹' {n}) ∩ b).Finite := by
        by_contra h
        exact hn (mem_iUnion.mpr ⟨n, hb', h⟩)
      apply (hi.biUnion hfin).subset
      exact fun i h ↦ mem_iUnion₂.mpr ⟨f i, mem_image_of_mem f h, rfl, h⟩
    obtain ⟨a, ha, hh⟩ := mad_exists_infinite_inter ha hi
    have hg : (a ∩ f '' b).Infinite := by rwa [inter_comm]
    exact Or.inr (mem_iUnion₂.mpr ⟨a, ⟨ha, b, hb', hE, hg⟩, hb', hg⟩)
  exact not_lt_of_ge (le_aleph0_iff_set_countable.mpr hc)
    (aleph_one_le_iff.mp (aleph_one_le_almostDisjointNumber.trans
      (almostDisjointNumber_le_of_witness hb)))

/-- Katětov maximality follows from uniformity and the uncountable family condition. -/
theorem maximal_of_uncountableHits (hu : IsKatetovUniformMAD A) (hh : UncountableHits A) :
    IsKatetovMaximalMAD A := by
  refine ⟨hu.1, ?_⟩
  rintro B hb ⟨f, hf⟩
  let E := {b ∈ B | ¬ InIdeal A (f '' b)}
  have he : E.Countable := exceptional hu.1 hb hh hf
  let e := (many hu.1 hb hf he).natEmbedding _
  let a := fun i ↦ (e i).val
  have ha (i) : a i ∈ A := (e i).property.1
  choose b hB hE hi using fun n ↦ (e n).property.2
  let F := he.finiteExhaustion
  let D := ⋃ n, b n \ ⋃₀ F n
  have disj (i) (c) (hc : c ∈ E) : (b i ∩ c).Finite :=
    (mad_pairwiseAD hb) _ (hB i) _ hc.1 (by rintro rfl; exact hE i hc)
  have hp : ¬ InIdeal A (f '' D) := by
    apply not_inIdeal_of_seq (mad_pairwiseAD hu.1) (B := a)
      (Subtype.val_injective.comp e.injective) ha
    intro n
    have hsub : F n ⊆ E := (subset_iUnion (fun k ↦ F k) n).trans F.iUnion_eq.subset
    have hs : (b n ∩ ⋃₀ F n).Finite := by
      apply ((F.finite n).biUnion fun c hc ↦ disj n c (hsub hc)).subset
      rintro _ ⟨hb, c, hc, h⟩
      exact mem_iUnion₂.mpr ⟨c, hc, hb, h⟩
    apply ((hi n).sdiff (hs.image f)).mono
    rintro _ ⟨⟨ha, k, hk, rfl⟩, hn⟩
    exact ⟨⟨k, mem_iUnion.mpr ⟨n, hk, fun h ↦ hn ⟨k, ⟨hk, h⟩, rfl⟩⟩, rfl⟩, ha⟩
  apply reverse_on hu hp
  intro c hc
  by_cases h : InIdeal A (f '' c)
  · exact h.mono (image_mono inter_subset_left)
  have hmem : c ∈ E := ⟨hc, h⟩
  have hv : c ∈ ⋃ n, F n := by rwa [F.iUnion_eq]
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  have small : (c ∩ D).Finite := by
    apply ((finite_Iio n).biUnion fun i _ ↦ disj i c hmem).subset
    rintro x ⟨hx, hd⟩
    obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp hd
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hi' ⟨c, F.mono h hn, hx⟩, hi, hx⟩
  exact inIdeal_of_finite (small.image f)

end TopologyByExample.OpenProblems.Resolved.ProfileKatetov
