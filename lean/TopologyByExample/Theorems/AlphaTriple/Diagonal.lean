/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Columns
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Diagonalizing the subunion property

A countable product preserves the existence of an infinite small
subunion of every disjoint sequence. Thin the index set once per
column, then take a diagonal almost contained in each thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Triple

/-- Finite unions of small sets are small. -/
theorem WeakLaw.biUnion {I : Set (Set ℕ)} (hi : WeakLaw I) {F : Set ℕ}
    (hf : F.Finite) {a : ℕ → Set ℕ} (ha : ∀ i, a i ∈ I) : (⋃ i ∈ F, a i) ∈ I := by
  induction F, hf using Set.Finite.induction_on with
  | empty => simpa using hi.finite finite_empty
  | @insert i F _ _ ih =>
    rw [Set.biUnion_insert]
    exact hi.union (ha i) ih

/-- Meet countably many thinning requests up to a finite error. -/
private theorem diagonal (P : ℕ → Set ℕ → Prop)
    (hp : ∀ i (S : Set ℕ), S.Infinite → ∃ E ⊆ S, E.Infinite ∧ P i E) :
    ∃ E : Set ℕ, E.Infinite ∧ ∀ i, ∃ F, P i F ∧ (E \ F).Finite := by
  let Z := {S : Set ℕ // S.Infinite}
  have step (i : ℕ) (S : Z) : ∃ E : Z, E.val ⊆ S.val ∧ P i E.val := by
    obtain ⟨E, he, hi, hm⟩ := hp i S S.property
    exact ⟨⟨E, hi⟩, he, hm⟩
  choose f hf hg using step
  let t : ℕ → Z := Nat.rec ⟨univ, infinite_univ⟩ f
  have hd : Antitone fun n ↦ (t n).val := antitone_nat_of_succ_le fun n ↦ hf n (t n)
  obtain ⟨u, hu, hm⟩ := choose_distinct (fun n ↦ (t n).val) fun n ↦ (t n).property
  refine ⟨range u, infinite_range_of_injective hu, fun i ↦ ⟨(t (i + 1)).val, hg i (t i), ?_⟩⟩
  apply ((finite_Iio (i + 1)).image u).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun he ↦ hn (hd he (hm n)), rfl⟩

/-- Apply the disjoint subunion criterion to a subsequence. -/
theorem Subunions.restrict {I : Set (Set ℕ)} (hu : Subunions I Set.Infinite)
    {a : ℕ → Set ℕ} (ha : ∀ n, a n ∈ I) (hd : Pairwise (Disjoint on a))
    {S : Set ℕ} (hs : S.Infinite) :
    ∃ E ⊆ S, E.Infinite ∧ (⋃ n ∈ E, a n) ∈ I := by
  let e := hs.natEmbedding S
  let g (n : ℕ) := (e n).val
  have hg : Injective g := Subtype.val_injective.comp e.injective
  obtain ⟨E, he, hm⟩ := hu (a ∘ g) (fun _ ↦ ha _) (fun _ _ hn ↦ hd (hg.ne hn))
  refine ⟨g '' E, image_subset_iff.mpr fun i _ ↦ (e i).property, he.image hg.injOn, ?_⟩
  rwa [Set.biUnion_image]

/-- Countable products preserve the disjoint subunion test for α₁.₅. -/
theorem subunions_columns {B : ℕ → Set (Set ℕ)} (hb : ∀ i, WeakLaw (B i))
    (hu : ∀ i, Subunions (B i) Set.Infinite) : Subunions (columns B) Set.Infinite := by
  intro a ha hd
  let b (i n : ℕ) := Nat.pair i ⁻¹' a n
  have hm (i n) : b i n ∈ B i := ha n i
  have hw (i) : Pairwise (Disjoint on b i) := by
    intro n m h
    exact disjoint_left.mpr fun _ hn hm ↦ disjoint_left.mp (hd h) hn hm
  let P (i : ℕ) (E : Set ℕ) := (⋃ n ∈ E, b i n) ∈ B i
  obtain ⟨E, he, hE⟩ := diagonal P fun i _ hs ↦ (hu i).restrict (hm i) (hw i) hs
  refine ⟨E, he, fun i ↦ ?_⟩
  obtain ⟨F, hf, hei⟩ := hE i
  apply (hb i).lower _ ((hb i).union hf ((hb i).biUnion hei (hm i)))
  intro j hj
  obtain ⟨n, hn, hj⟩ := mem_iUnion₂.mp hj
  by_cases h : n ∈ F
  · exact .inl (mem_iUnion₂.mpr ⟨n, h, hj⟩)
  exact .inr (mem_iUnion₂.mpr ⟨n, ⟨hn, h⟩, hj⟩)

end TopologyByExample.Alpha.Triple
