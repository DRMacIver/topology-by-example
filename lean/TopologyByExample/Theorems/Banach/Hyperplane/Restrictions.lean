/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Finset.Card

/-!
# Selecting countably many finite restrictions

An assignment to each label of countably many sequences of pairwise
disjoint finite sets can give a countable subcover criterion. Suppose
each sequence is assigned to almost all labels, with only countably
many exceptions. Suppose further that the active labels at a point
always avoid a term of each sequence assigned to an active label.
Then arbitrary unions of basic avoidance conditions are countable
subunions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Hyperplane

variable {I X : Type*}

/-- A sequence of pairwise disjoint finite sets. -/
abbrev Series (I : Type*) :=
  {L : ℕ → Finset I // Pairwise fun i j ↦ Disjoint (L i) (L j)}

/-- Each label knows countably many sequences, and every sequence
is known at all but countably many labels. -/
structure Assignment (I : Type*) where
  /-- The sequences assigned to a label. -/
  known : I → Set (Series I)
  /-- A local countability condition. -/
  small : ∀ i, (known i).Countable
  /-- The exceptional labels for each sequence form a countable set. -/
  exceptions : ∀ L, {i | L ∉ known i}.Countable

/-- If no countable set meets every member, one may successively
choose members disjoint from all previous ones. -/
theorem exists_series {𝒜 : Set (Finset I)}
    (h : ∀ s : Set I, s.Countable → ∃ F ∈ 𝒜, ∀ i ∈ F, i ∉ s) :
    ∃ L : Series I, ∀ n, L.val n ∈ 𝒜 := by
  classical
  choose f hf hd using fun F : Finset I ↦ h F F.finite_toSet.countable
  let s : ℕ → Finset I := Nat.rec ∅ fun _ t ↦ t ∪ f t
  have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦
    (Finset.subset_union_left (s₂ := f (s n)))
  have hdis (i j : ℕ) (hij : i < j) : Disjoint (f (s i)) (f (s j)) := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    exact hd (s j) x hy (hmono hij (show x ∈ s (i + 1) from Finset.mem_union_right _ hx))
  exact ⟨⟨fun n ↦ f (s n), fun {i j} h ↦ h.lt_or_gt.elim (hdis i j)
    (fun e ↦ (hdis j i e).symm)⟩, fun n ↦ hf _⟩

namespace Assignment

variable {A : Assignment I} {B : X → Set I}

/-- Each set of active labels misses a whole term of every sequence
known to any active label. -/
def Admissible (A : Assignment I) (s : Set I) : Prop :=
  ∀ i ∈ s, ∀ L ∈ A.known i, ∃ n, ∀ j ∈ L.val n, j ∉ s

theorem countable_cover_of_no_transversal
    (ha : ∀ x, A.Admissible (B x)) {𝒜 : Set (Finset I)}
    (h : ∀ s : Set I, s.Countable → ∃ F ∈ 𝒜, ∀ i ∈ F, i ∉ s) :
    ∃ 𝒞 ⊆ 𝒜, 𝒞.Countable ∧ ∀ x, ∃ F ∈ 𝒞, ∀ i ∈ F, i ∉ B x := by
  obtain ⟨L, hL⟩ := exists_series h
  obtain ⟨F, hF, he⟩ := h _ (A.exceptions L)
  refine ⟨insert F (range L.val), insert_subset hF (range_subset_iff.mpr hL),
    (countable_range _).insert _, fun x ↦ ?_⟩
  by_cases hx : ∀ i ∈ F, i ∉ B x
  · exact ⟨F, mem_insert _ _, hx⟩
  push Not at hx
  obtain ⟨i, hi, hb⟩ := hx
  obtain ⟨n, hn⟩ := ha x i hb L (not_not.mp (he i hi))
  exact ⟨_, mem_insert_of_mem _ (mem_range_self n), hn⟩

/-- For bounded sizes, induct on the size in the case of a countable
transversal by deleting one label at a time. -/
theorem countable_subfamily_of_bounded (ha : ∀ x, A.Admissible (B x)) (n : ℕ)
    (𝒜 : Set (Finset I)) (hn : ∀ F ∈ 𝒜, F.card ≤ n) :
    ∃ 𝒞 ⊆ 𝒜, 𝒞.Countable ∧ ∀ x, ∀ F ∈ 𝒜, (∀ i ∈ F, i ∉ B x) →
      ∃ D ∈ 𝒞, ∀ i ∈ D, i ∉ B x := by
  classical
  induction n generalizing 𝒜 with
  | zero =>
    have hs : 𝒜 ⊆ {∅} := fun _ h ↦ Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hn _ h))
    exact ⟨𝒜, Subset.rfl, (countable_singleton _).mono hs, fun _ F hF h ↦ ⟨F, hF, h⟩⟩
  | succ n ih =>
    by_cases h : ∀ s : Set I, s.Countable → ∃ F ∈ 𝒜, ∀ i ∈ F, i ∉ s
    · obtain ⟨𝒞, hc, hct, hcov⟩ := countable_cover_of_no_transversal ha h
      exact ⟨𝒞, hc, hct, fun x _ _ _ ↦ hcov x⟩
    push Not at h
    obtain ⟨s, hs, hhit⟩ := h
    let family (i : I) := {F : Finset I | i ∉ F ∧ insert i F ∈ 𝒜}
    have hcard (i) : ∀ F ∈ family i, F.card ≤ n := by
      intro F hF
      have := hn _ hF.2
      rwa [Finset.card_insert_of_notMem hF.1, Nat.add_le_add_iff_right] at this
    choose 𝒞 hc hct hcov using fun i ↦ ih (family i) (hcard i)
    refine ⟨⋃ i ∈ s, (insert i) '' 𝒞 i, ?_,
      hs.biUnion fun i _ ↦ (hct i).image _, fun x F hF hm ↦ ?_⟩
    · refine iUnion₂_subset fun i _ ↦ ?_
      rintro _ ⟨D, hd, rfl⟩
      exact (hc _ hd).2
    · obtain ⟨i, hi, hi'⟩ := hhit _ hF
      obtain ⟨D, hd, hd'⟩ := hcov i x (F.erase i)
        ⟨Finset.notMem_erase _ _, by rwa [Finset.insert_erase hi]⟩
        (fun j hj ↦ hm j (Finset.mem_of_mem_erase hj))
      refine ⟨insert i D, mem_iUnion₂.mpr ⟨i, hi', mem_image_of_mem _ hd⟩, ?_⟩
      exact (Finset.forall_mem_insert _ _ _).mpr ⟨hm i hi, hd'⟩

/-- Countably many of the given finite restrictions suffice to
describe the entire union. -/
theorem countable_subfamily (ha : ∀ x, A.Admissible (B x)) (𝒜 : Set (Finset I)) :
    ∃ 𝒞 ⊆ 𝒜, 𝒞.Countable ∧ ∀ x, ∀ F ∈ 𝒜, (∀ i ∈ F, i ∉ B x) →
      ∃ D ∈ 𝒞, ∀ i ∈ D, i ∉ B x := by
  choose 𝒞 hc hct hcov using fun n ↦ countable_subfamily_of_bounded ha n
    {F ∈ 𝒜 | F.card ≤ n} (fun _ h ↦ h.2)
  refine ⟨⋃ n, 𝒞 n, iUnion_subset fun n ↦ (hc n).trans (sep_subset _ _),
    countable_iUnion hct, fun x F hF he ↦ ?_⟩
  obtain ⟨D, hd, h⟩ := hcov F.card x F ⟨hF, le_rfl⟩ he
  exact ⟨D, mem_iUnion.mpr ⟨_, hd⟩, h⟩

end Assignment

end TopologyByExample.Banach.Hyperplane
