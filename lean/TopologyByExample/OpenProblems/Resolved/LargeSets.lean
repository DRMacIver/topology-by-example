/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Large subsets of a type of regular cardinality

Let `K` be a type of uncountable regular cardinality. A subset is large if it has the cardinality
of `K`. We prove that small sets are closed under countable unions, that countably many functions
with countable ranges have all their fibres large on a large set, and that a set mapping with finite
values has a large free set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeSets

variable {K : Type}

/-- A subset of full cardinality. -/
def Large (J : Set K) : Prop := #K ≤ #J

theorem Large.mono {J J' : Set K} (h : Large J) (hJ : J ⊆ J') : Large J' :=
  le_trans (α := Cardinal) h (mk_le_mk_of_subset hJ)

theorem not_large {J : Set K} : ¬ Large J ↔ #J < #K := not_le

theorem large_univ : Large (univ : Set K) := mk_univ.ge

theorem Large.diff (hK : (#K).IsRegular) {J B : Set K} (h : Large J) (hB : ¬ Large B) : Large
    (J \ B) := by
  by_contra h1
  have h2 : #J ≤ #(J \ B : Set K) + #B := by
    refine (mk_le_mk_of_subset ?_).trans (mk_union_le _ _)
    rw [sdiff_union_self]
    exact subset_union_left
  exact absurd (h.trans h2) (not_le.2 (add_lt_of_lt hK.aleph0_le (not_large.1 h1)
    (not_large.1 hB)))

theorem not_large_countable (hK₀ : ℵ₀ < #K) {J : Set K} (hJ : J.Countable) : ¬ Large J :=
  not_large.2 ((le_aleph0_iff_set_countable.2 hJ).trans_lt hK₀)

theorem not_large_iUnion (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) {ι : Type} [Countable ι]
    {B : ι → Set K} (hB : ∀ i, ¬ Large (B i)) : ¬ Large (⋃ i, B i) := by
  rw [not_large, card_iUnion_lt_iff_forall_of_isRegular hK ((mk_le_aleph0 (α := ι)).trans_lt hK₀)]
  exact fun i ↦ not_large.1 (hB i)

theorem Large.nonempty (hK₀ : ℵ₀ < #K) {J : Set K} (h : Large J) : J.Nonempty := by
  rcases J.eq_empty_or_nonempty with rfl | h1
  · exact (not_large_countable hK₀ countable_empty h).elim
  · exact h1

/-- A large set in countably many pieces has a large piece. -/
theorem Large.exists_fibre (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) {J : Set K}
    (h : Large J) {V : Type} [Countable V] (q : K → V) :
    ∃ v, Large {ν ∈ J | q ν = v} := by
  by_contra! h1
  refine not_large_iUnion hK hK₀ h1 (h.mono fun ν hν ↦ mem_iUnion.2 ⟨q ν, hν, rfl⟩)

/-- Countably many functions with countable ranges have all their fibres large on a large set. -/
theorem Large.exists_hereditary (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) {J : Set K}
    (h : Large J) {V : ℕ → Type} [∀ N, Countable (V N)] (q : ∀ N, K → V N) : ∃ J' ⊆ J,
      Large J' ∧ ∀ N, ∀ ν ∈ J', Large {ν' ∈ J' | q N ν' = q N ν} := by
  let B (p : Σ N, V N) : Set K := {ν ∈ J | q p.1 ν = p.2 ∧ ¬ Large {ν ∈ J | q p.1 ν = p.2}}
  have hB : ¬ Large (⋃ p, B p) := not_large_iUnion hK hK₀ fun p h1 ↦ by
    obtain ⟨ν, hν⟩ := h1.nonempty hK₀
    exact hν.2.2 (h1.mono fun ν' hν' ↦ ⟨hν'.1, hν'.2.1⟩)
  refine ⟨J \ ⋃ p, B p, sdiff_subset, h.diff hK hB, fun N ν hν ↦ ?_⟩
  have h1 : Large {ν' ∈ J | q N ν' = q N ν} := by
    by_contra h1
    exact hν.2 (mem_iUnion.2 ⟨⟨N, q N ν⟩, hν.1, rfl, h1⟩)
  exact (h1.diff hK hB).mono fun ν' hν' ↦ ⟨⟨hν'.1.1, hν'.2⟩, hν'.1.2⟩

/-- Countably many functions with countable ranges take all their values on a countable set. -/
theorem exists_countable_dense (J : Set K) {V : ℕ → Type} [∀ N, Countable (V N)]
    (q : ∀ N, K → V N) : ∃ J' ⊆ J, J'.Countable ∧ ∀ N, ∀ ν ∈ J, ∃ ν' ∈ J', q N ν' = q N ν := by
  classical
  have h (p : Σ N, V N) : ∃ s : Set K, s ⊆ J ∧ s.Countable ∧
      ((∃ ν ∈ J, q p.1 ν = p.2) → ∃ ν ∈ s, q p.1 ν = p.2) := by
    by_cases h1 : ∃ ν ∈ J, q p.1 ν = p.2
    · obtain ⟨ν, hν, h2⟩ := h1
      exact ⟨{ν}, singleton_subset_iff.2 hν, countable_singleton ν, fun _ ↦ ⟨ν, rfl, h2⟩⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun h2 ↦ (h1 h2).elim⟩
  choose s hs hsc h using h
  refine ⟨⋃ p, s p, iUnion_subset hs, countable_iUnion hsc, fun N ν hν ↦ ?_⟩
  obtain ⟨ν', hν', h1⟩ := h ⟨N, q N ν⟩ ⟨ν, hν, rfl⟩
  exact ⟨ν', mem_iUnion.2 ⟨_, hν'⟩, h1⟩

/-- A set mapping with finite values has a large free set. -/
theorem exists_free (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) (g : K → Set K)
    (hg : ∀ ν, (g ν).Finite) :
    ∃ I : Set K, Large I ∧ ∀ ν ∈ I, ∀ μ ∈ I, ν ≠ μ → μ ∉ g ν := by
  by_contra! hno
  let Free (I : Set K) : Prop := ∀ ν ∈ I, ∀ μ ∈ I, ν ≠ μ → μ ∉ g ν
  have hfree {I : Set K} (hI : Free I) : ¬ Large I := fun h ↦ by
    obtain ⟨ν, hν, μ, hμ, h1, h2⟩ := hno I h
    exact hI ν hν μ hμ h1 h2
  have hmax (B : Set K) : ∃ I, Free I ∧ I ⊆ Bᶜ ∧ ∀ ν, ν ∉ B → ν ∉ I ∪ ⋃ i ∈ I, g i →
      ∃ i ∈ I, i ∈ g ν := by
    obtain ⟨I, hI⟩ := zorn_subset {I : Set K | Free I ∧ I ⊆ Bᶜ} fun c hc hchain ↦
      ⟨⋃₀ c, ⟨fun ν ⟨s, hs, hν⟩ μ ⟨t, ht, hμ⟩ ↦ by
        rcases hchain.total hs ht with h | h
        · exact (hc ht).1 ν (h hν) μ hμ
        · exact (hc hs).1 ν hν μ (h hμ), sUnion_subset fun s hs ↦ (hc hs).2⟩,
        fun s hs ↦ subset_sUnion_of_mem hs⟩
    refine ⟨I, hI.prop.1, hI.prop.2, fun ν hνB hν ↦ ?_⟩
    by_contra! h
    have hν1 : ν ∉ I := fun h1 ↦ hν (.inl h1)
    refine hν1 (hI.le_of_ge ⟨?_, insert_subset hνB hI.prop.2⟩ (subset_insert ν I)
      (mem_insert ν I))
    rintro i (rfl | hi) μ (rfl | hμ) hne
    · exact (hne rfl).elim
    · exact h μ hμ
    · exact fun h1 ↦ hν (.inr (mem_iUnion₂.2 ⟨i, hi, h1⟩))
    · exact hI.prop.1 i hi μ hμ hne
  choose I hI hIB hI' using hmax
  let B : ℕ → Set K := fun n ↦ n.rec ∅ fun _ B ↦ B ∪ (I B ∪ ⋃ i ∈ I B, g i)
  have hBs (n : ℕ) : B (n + 1) = B n ∪ (I (B n) ∪ ⋃ i ∈ I (B n), g i) := rfl
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ by
    rw [hBs]
    exact subset_union_left
  have hsmall : ¬ Large (⋃ n, I (B n) ∪ ⋃ i ∈ I (B n), g i) := by
    refine not_large_iUnion hK hK₀ fun n h ↦ ?_
    have h1 : #(⋃ i ∈ I (B n), g i : Set K) < #K := by
      rw [card_biUnion_lt_iff_forall_of_isRegular hK (not_large.1 (hfree (hI _)))]
      exact fun i _ ↦ (hg i).lt_aleph0.trans hK₀
    exact absurd (h.trans (mk_union_le _ _)) (not_le.2 (add_lt_of_lt hK.aleph0_le
      (not_large.1 (hfree (hI _))) h1))
  obtain ⟨ν, -, hν⟩ := (large_univ.diff hK hsmall).nonempty hK₀
  have hνB (n : ℕ) : ν ∉ B n := by
    induction n with
    | zero => exact notMem_empty ν
    | succ n ih =>
      rw [hBs]
      rintro (h | h)
      · exact ih h
      · exact hν (mem_iUnion.2 ⟨n, h⟩)
  choose i hi hig using fun n ↦ hI' (B n) ν (hνB n) fun h ↦ hν (mem_iUnion.2 ⟨n, h⟩)
  have hinj {m n : ℕ} (h : m < n) : i m ≠ i n := fun h1 ↦ by
    refine hIB (B n) (hi n) (hmono (Nat.succ_le_of_lt h) ?_)
    rw [← h1, hBs]
    exact .inr (.inl (hi m))
  refine infinite_range_of_injective (f := i) (fun m n h ↦ ?_)
    ((hg ν).subset (range_subset_iff.2 hig))
  rcases lt_trichotomy m n with h1 | h1 | h1
  · exact (hinj h1 h).elim
  · exact h1
  · exact (hinj h1 h.symm).elim

end TopologyByExample.OpenProblems.Resolved.LargeSets
