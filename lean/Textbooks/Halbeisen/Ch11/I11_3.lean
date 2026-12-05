/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.3: the mad filter of a mad family is a free filter but not an ultrafilter

The item takes a mad family `A` and considers its mad filter `F_A` from the glossary, whose members are
the sets `x` for which the complement of the union of some finite subfamily of `A` is almost contained in `x`. It makes two claims: that `F_A` is a free filter,
and that it is not an ultrafilter. The mad family is the glossary's `IsMADFamily A`, which already contains
the book's requirement that `A` lies in `[ω]^ω` and is infinite. The free filter is `IsFreeFilter`, which
contains the book's requirement that the filter lies in `[ω]^ω`. Not being an ultrafilter is stated as: no
`Ultrafilter ℕ` has `F_A` as its filter. The two claims are separate theorems.

The mad hypothesis is restored wherever the book uses it, as the glossary entry for the mad filter requires.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Helper for 11.3: a member `a` of an almost disjoint family that is not one of the finitely many
members `s` meets their union in a finite set. -/
private theorem inter_sUnion_finite_of_almostDisjoint {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    {s : Finset (Set ℕ)} (hs : (↑s : Set (Set ℕ)) ⊆ A) {a : Set ℕ} (ha : a ∈ A) (has : a ∉ s) :
    (a ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  have hT : ((fun b => a ∩ b) '' (↑s : Set (Set ℕ))).Finite :=
    (Finset.finite_toSet s).image _
  refine (Set.Finite.sUnion hT ?_).subset ?_
  · rintro _ ⟨b, hb, rfl⟩
    have hbA : b ∈ A := hs hb
    have hne : a ≠ b := fun h => has (h ▸ hb)
    exact hA.2 a ha b hbA hne
  · rintro n ⟨hna, hn⟩
    obtain ⟨b, hb, hnb⟩ := Set.mem_sUnion.1 hn
    exact ⟨a ∩ b, ⟨b, hb, rfl⟩, ⟨hna, hnb⟩⟩

/-- Helper for 11.3: the members of an almost disjoint family of infinite sets are infinite. -/
private theorem infinite_of_mem_almostDisjoint {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    {a : Set ℕ} (ha : a ∈ A) : a.Infinite :=
  (hA.1 ha).2.1

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is a free filter. -/
theorem madFilter_isFreeFilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    IsFreeFilter (madFilter A) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    rw [mem_madFilter_iff] at hx
    obtain ⟨s, hs, hfin⟩ := hx
    by_contra hxfin
    rw [Set.not_infinite] at hxfin
    obtain ⟨a, ha, has⟩ := hA.1.exists_notMem_finset s
    have hinter := inter_sUnion_finite_of_almostDisjoint hA.2.1 hs ha has
    have hcompl : ((⋃₀ (↑s : Set (Set ℕ)))ᶜ).Finite := by
      refine (hfin.union hxfin).subset (fun n hn => ?_)
      by_cases h : n ∈ x
      · exact Or.inr h
      · exact Or.inl ⟨hn, h⟩
    refine infinite_of_mem_almostDisjoint hA.2.1 ha ?_
    refine (hcompl.union hinter).subset (fun n hn => ?_)
    by_cases h : n ∈ ⋃₀ (↑s : Set (Set ℕ))
    · exact Or.inr ⟨hn, h⟩
    · exact Or.inl h
  · intro x hx
    rw [Filter.mem_cofinite] at hx
    rw [mem_madFilter_iff]
    refine ⟨∅, by simp, ?_⟩
    simpa [← Set.compl_eq_univ_sdiff] using hx

/-- Helper for 11.3: a set `y` such that, for every member `x m` of an enumerated almost disjoint
family, `x m \ y` is infinite, is not in the mad filter. -/
private theorem not_mem_madFilter_of_enum {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : ℕ → Set ℕ}
    (hxA : ∀ m, x m ∈ A) (hxinj : Function.Injective x) {y : Set ℕ}
    (hy : ∀ m, (x m \ y).Infinite) : y ∉ madFilter A := by
  intro hmem
  rw [mem_madFilter_iff] at hmem
  obtain ⟨s, hs, hfin⟩ := hmem
  have hpre : (x ⁻¹' (↑s : Set (Set ℕ))).Finite :=
    Set.Finite.preimage hxinj.injOn (Finset.finite_toSet s)
  obtain ⟨m, -, hm⟩ := Set.infinite_univ.exists_notMem_finite hpre
  have hxs : x m ∉ s := hm
  have hinter := inter_sUnion_finite_of_almostDisjoint hA.2.1 hs (hxA m) hxs
  exact hy m ((hfin.union hinter).subset (fun n hn => by
    by_cases h : n ∈ ⋃₀ (↑s : Set (Set ℕ))
    · exact Or.inr ⟨hn.1, h⟩
    · exact Or.inl ⟨h, hn.2⟩))

/-- Helper for 11.3: an enumerated almost disjoint family of infinite sets admits a set `z` that splits
each of its members into two infinite pieces. The pieces are taken from disjoint infinite subsets
`y m ⊆ x m`, each split by the parity of its increasing enumeration. -/
private theorem exists_split_of_enum (x : ℕ → Set ℕ) (hinf : ∀ m, (x m).Infinite)
    (hd : ∀ m n, m ≠ n → AlmostDisjoint (x m) (x n)) :
    ∃ z : Set ℕ, ∀ m, (x m ∩ z).Infinite ∧ (x m \ z).Infinite := by
  obtain ⟨y, hy⟩ : ∃ y : ℕ → Set ℕ, ∀ m, y m = x m \ ⋃ i ∈ Set.Iio m, x i := ⟨_, fun m => rfl⟩
  have hyinf : ∀ m, (y m).Infinite := by
    intro m
    have hfin : (x m ∩ ⋃ i ∈ Set.Iio m, x i).Finite := by
      refine (Set.Finite.biUnion (t := fun i => x m ∩ x i) (Set.finite_Iio m)
        (fun i hi => hd m i (Set.mem_Iio.1 hi).ne')).subset ?_
      intro n hn
      obtain ⟨hxm, hS⟩ := hn
      obtain ⟨i, hi, hni⟩ := Set.mem_iUnion₂.1 hS
      exact Set.mem_iUnion₂.2 ⟨i, hi, ⟨hxm, hni⟩⟩
    rw [hy m]
    intro hfin'
    refine hinf m ((hfin'.union hfin).subset (fun n hn => ?_))
    by_cases h : n ∈ ⋃ i ∈ Set.Iio m, x i
    · exact Or.inr ⟨hn, h⟩
    · exact Or.inl ⟨hn, h⟩
  have hdisj : ∀ m n e, m ≠ n → e ∈ y m → e ∈ y n → False := by
    intro m n e hmn hem hen
    rw [hy m] at hem
    rw [hy n] at hen
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hen.2 (Set.mem_iUnion₂.2 ⟨m, Set.mem_Iio.2 h, hem.1⟩)
    · exact hem.2 (Set.mem_iUnion₂.2 ⟨n, Set.mem_Iio.2 h, hen.1⟩)
  have hrange : ∀ m, Set.range (incEnum (y m)) = y m := fun m => range_incEnum (hyinf m)
  have hmem : ∀ m k, incEnum (y m) k ∈ y m := by
    intro m k
    have h := Set.mem_range_self (f := incEnum (y m)) k
    rwa [hrange m] at h
  have hmono : ∀ m, StrictMono (incEnum (y m)) := fun m => strictMono_incEnum (hyinf m)
  have hsub : ∀ m, y m ⊆ x m := fun m e he => by
    rw [hy m] at he
    exact he.1
  refine ⟨{n | ∃ m k, Even k ∧ incEnum (y m) k = n}, fun m => ⟨?_, ?_⟩⟩
  · refine Set.Infinite.mono ?_
      (Set.infinite_range_of_injective (f := fun k => incEnum (y m) (2 * k)) ?_)
    · rintro _ ⟨k, rfl⟩
      refine ⟨?_, ⟨m, 2 * k, even_two_mul k, rfl⟩⟩
      exact hsub m (hmem m (2 * k))
    · intro a b hab
      have h := (hmono m).injective hab
      omega
  · refine Set.Infinite.mono ?_
      (Set.infinite_range_of_injective (f := fun k => incEnum (y m) (2 * k + 1)) ?_)
    · rintro _ ⟨k, rfl⟩
      refine ⟨?_, ?_⟩
      · exact hsub m (hmem m (2 * k + 1))
      · rintro ⟨m', k', hk', heq⟩
        have heq' : incEnum (y m') k' = incEnum (y m) (2 * k + 1) := heq
        by_cases hmm : m' = m
        · subst hmm
          have h := (hmono _).injective heq'
          obtain ⟨r, hr⟩ := hk'
          omega
        · refine hdisj m m' _ (Ne.symm hmm) (hmem m (2 * k + 1)) ?_
          rw [← heq']
          exact hmem m' k'
    · intro a b hab
      have h := (hmono m).injective hab
      omega

/-- Halbeisen 11.3. If `A` is a mad family, then the mad filter `F_A` of `A` is not an ultrafilter, that is,
no ultrafilter on `ω` has `F_A` as its filter. -/
theorem madFilter_not_ultrafilter {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    ¬ ∃ U : Ultrafilter ℕ, (U : Filter ℕ) = madFilter A := by
  rintro ⟨U, hU⟩
  let e : ℕ ↪ A := Set.Infinite.natEmbedding A hA.1
  have hxA : ∀ m, ((e m : A) : Set ℕ) ∈ A := fun m => (e m).2
  have hxinj : Function.Injective (fun m => ((e m : A) : Set ℕ)) :=
    fun m n h => e.injective (Subtype.ext h)
  have hxinf : ∀ m, (((e m : A) : Set ℕ)).Infinite := fun m =>
    infinite_of_mem_almostDisjoint hA.2.1 (hxA m)
  have hdisj : ∀ m n, m ≠ n →
      AlmostDisjoint ((e m : A) : Set ℕ) ((e n : A) : Set ℕ) := fun m n hmn =>
    hA.2.1.2 _ (hxA m) _ (hxA n) (fun h => hmn (hxinj h))
  obtain ⟨z, hz⟩ := exists_split_of_enum (fun m => ((e m : A) : Set ℕ)) hxinf hdisj
  have h1 := not_mem_madFilter_of_enum hA hxA hxinj (y := z) (fun m => (hz m).2)
  have h2 := not_mem_madFilter_of_enum hA hxA hxinj (y := zᶜ)
    (fun m => by rw [Set.sdiff_compl]; exact (hz m).1)
  rcases U.mem_or_compl_mem z with h | h
  · have h' : z ∈ (U : Filter ℕ) := h
    rw [hU] at h'
    exact h1 h'
  · have h' : zᶜ ∈ (U : Filter ℕ) := h
    rw [hU] at h'
    exact h2 h'

end Halbeisen
