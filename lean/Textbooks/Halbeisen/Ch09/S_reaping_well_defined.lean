/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.reaping_well_defined: the reaping number is well defined, at most the continuum, and uncountable

The item makes three claims about the reaping number `𝔯` of the glossary. First, the whole family of infinite
subsets of `ω` is reaping, so the least cardinality defining `𝔯` is taken over a nonempty set and `𝔯` is well
defined; the value is attained by a reaping family. Second, `𝔯 ≤ 𝔠`, witnessed by that family. Third, every
reaping family is uncountable. The book derives this from its Theorem 9.2 and Theorem 9.4; here it is proved
directly. A countable family is enumerated, and an infinite set is built by a diagonal recursion that splits every
member of the enumeration, so the family cannot be reaping.

The reaping property and the reaping number are the glossary's `IsReapingFamily` and `reapingNumber`. Uncountable
means not countable, in the book's sense of finite or countably infinite. No degenerate-case hypothesis is added,
and the item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Auxiliary constructions -/

/-- A strictly increasing sequence of points. Step `k + 1` picks a point of the infinite set
`F (Nat.unpair k).1` lying above the previous point. -/
private noncomputable def diagPoint (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) : ℕ → ℕ
  | 0 => 0
  | k + 1 => Classical.choose ((hF (Nat.unpair k).1).exists_gt (diagPoint F hF k))

private theorem diagPoint_spec (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (k : ℕ) :
    diagPoint F hF (k + 1) ∈ F (Nat.unpair k).1 ∧ diagPoint F hF k < diagPoint F hF (k + 1) :=
  Classical.choose_spec ((hF (Nat.unpair k).1).exists_gt (diagPoint F hF k))

private theorem diagPoint_strictMono (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) :
    StrictMono (diagPoint F hF) :=
  strictMono_nat_of_lt_succ fun k => (diagPoint_spec F hF k).2

/-- The points selected at the stages `k` whose second coordinate is odd. -/
private def diagSet (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) : Set ℕ :=
  {r | ∃ k, (Nat.unpair k).2 % 2 = 1 ∧ diagPoint F hF (k + 1) = r}

private theorem mem_diagSet_iff (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (k : ℕ) :
    diagPoint F hF (k + 1) ∈ diagSet F hF ↔ (Nat.unpair k).2 % 2 = 1 := by
  constructor
  · rintro ⟨k', hk', heq⟩
    have h1 : k' + 1 = k + 1 := (diagPoint_strictMono F hF).injective heq
    have h2 : k' = k := by omega
    rwa [h2] at hk'
  · intro h
    exact ⟨k, h, rfl⟩

private theorem exists_stage (j b a : ℕ) (hb : b < 2) :
    ∃ k, a < k ∧ (Nat.unpair k).1 = j ∧ (Nat.unpair k).2 % 2 = b := by
  refine ⟨Nat.pair j (2 * (a + 1) + b), ?_, ?_⟩
  · have := Nat.right_le_pair j (2 * (a + 1) + b)
    omega
  · rw [Nat.unpair_pair]
    exact ⟨rfl, by omega⟩

private theorem splits_diagSet (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) (j : ℕ) :
    Splits (diagSet F hF) (F j) := by
  refine ⟨?_, ?_⟩
  · apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨k, hak, hj, hb⟩ := exists_stage j 1 a (by norm_num)
    have hmem : diagPoint F hF (k + 1) ∈ F j := by
      have := (diagPoint_spec F hF k).1
      rw [hj] at this
      exact this
    refine ⟨diagPoint F hF (k + 1), ⟨hmem, (mem_diagSet_iff F hF k).2 hb⟩, ?_⟩
    exact lt_of_lt_of_le (by omega : a < k + 1) ((diagPoint_strictMono F hF).id_le (k + 1))
  · apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨k, hak, hj, hb⟩ := exists_stage j 0 a (by norm_num)
    have hmem : diagPoint F hF (k + 1) ∈ F j := by
      have := (diagPoint_spec F hF k).1
      rw [hj] at this
      exact this
    have hnot : diagPoint F hF (k + 1) ∉ diagSet F hF := fun h => by
      have := (mem_diagSet_iff F hF k).1 h
      omega
    refine ⟨diagPoint F hF (k + 1), ⟨hmem, hnot⟩, ?_⟩
    exact lt_of_lt_of_le (by omega : a < k + 1) ((diagPoint_strictMono F hF).id_le (k + 1))

private theorem exists_splitter (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Infinite) :
    ∃ x : Set ℕ, x.Infinite ∧ ∀ j, Splits x (F j) :=
  ⟨diagSet F hF, ((splits_diagSet F hF 0).1).mono Set.inter_subset_right,
    fun j => splits_diagSet F hF j⟩

/-- Halbeisen 9.S.reaping_well_defined. The family of all infinite subsets of `ω` is reaping. -/
theorem infSubsets_isReapingFamily_of_item :
    IsReapingFamily (infSubsets (Set.univ : Set ℕ)) :=
  isReapingFamily_infSubsets

/-- Halbeisen 9.S.reaping_well_defined. The defining set of the reaping number is nonempty, so the reaping number
is well defined. -/
theorem reapingNumber_set_nonempty :
    Set.Nonempty {κ : Cardinal.{0} | ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = κ} :=
  ⟨_, infSubsets (Set.univ : Set ℕ), isReapingFamily_infSubsets, rfl⟩

/-- Halbeisen 9.S.reaping_well_defined. The minimum defining the reaping number is attained: some reaping family
has cardinality exactly the reaping number. -/
theorem exists_reaping_family_card_eq_reapingNumber :
    ∃ R : Set (Set ℕ), IsReapingFamily R ∧ #R = reapingNumber :=
  reapingNumber_exists_witness

/-- Halbeisen 9.S.reaping_well_defined. The reaping number is at most the continuum. -/
theorem reapingNumber_le_continuum_of_item : reapingNumber ≤ Cardinal.continuum :=
  reapingNumber_le_continuum

/-- Halbeisen 9.S.reaping_well_defined. Every reaping family is uncountable. The book obtains this from
Theorem 9.2 and Theorem 9.4; the proof here is a direct diagonal construction of a set splitting a countable
family. -/
theorem reaping_family_not_countable {R : Set (Set ℕ)} (hR : IsReapingFamily R) :
    ¬ R.Countable := by
  classical
  intro hc
  obtain ⟨hsub, hnot⟩ := hR
  have hinf : ∀ y ∈ R, y.Infinite := fun y hy => ((mem_infSubsets_nat _ _).1 (hsub hy)).2
  obtain ⟨f, hf⟩ := Set.countable_iff_exists_subset_range.1 hc
  have hF : ∀ j, (if (f j).Infinite then f j else (Set.univ : Set ℕ)).Infinite := fun j => by
    split_ifs with h
    · exact h
    · exact Set.infinite_univ
  obtain ⟨x, hxinf, hx⟩ := exists_splitter (fun j => if (f j).Infinite then f j else Set.univ) hF
  apply hnot
  refine ⟨x, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hxinf⟩, ?_⟩
  intro y hy
  obtain ⟨j, hj⟩ := hf hy
  have hyi : (f j).Infinite := hj ▸ hinf y hy
  have hFj : (if (f j).Infinite then f j else (Set.univ : Set ℕ)) = y := by
    simp only [hyi, ↓reduceIte]
    exact hj
  rw [← hFj]
  exact hx j

end Halbeisen
