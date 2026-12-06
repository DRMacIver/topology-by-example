/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.splitting_uncountable: the splitting number is uncountable

The item states that the first uncountable cardinal `ω₁` is at most the splitting number `𝔰`, which is the
glossary definition `splittingNumber`, the least cardinality of a splitting family of infinite subsets of `ω`.
The book derives this from the chain of inequalities `ω₁ ≤ 𝔭 ≤ 𝔥 ≤ 𝔭𝔞𝔯 ≤ 𝔰` established later in the chapter
(Theorems 9.0, 9.12, 9.15 and 9.18). Those results are not available at this point of the book, so the proof here
is the direct diagonal argument that the item leaves to the reader. No countable family of sets can split every
infinite set: given such a family, a decreasing sequence of infinite sets is built so that each member of the
family fails to split the limit, which is a pseudo-intersection of the sequence. No hypothesis is added and no
hypothesis about the continuum is needed. The statement is about `ℕ` and `Cardinal.{0}`, so the universe is the
one of the glossary.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Among the two pieces `Z ∩ x` and `Z \ x` of an arbitrary set `Z`, one piece is almost disjoint from `x`
on the appropriate side, and the piece may be chosen infinite whenever `Z` is. -/
private lemma exists_split_piece (Z x : Set ℕ) :
    ∃ W : Set ℕ, W ⊆ Z ∧ (Z.Infinite → W.Infinite) ∧ ((W ∩ x).Finite ∨ (W \ x).Finite) := by
  by_cases h : (Z ∩ x).Infinite
  · refine ⟨Z ∩ x, Set.inter_subset_left, fun _ => h, Or.inr ?_⟩
    rw [Set.sdiff_eq_empty.2 Set.inter_subset_right]
    exact Set.finite_empty
  · refine ⟨Z \ x, Set.sdiff_subset, ?_, Or.inl ?_⟩
    · intro hZ hfin
      have hu := (Set.not_infinite.1 h).union hfin
      rw [Set.inter_union_sdiff] at hu
      exact hZ hu
    · exact Set.finite_empty.subset (fun e he => (he.1.2 he.2).elim)

/-- A set `y` that is not split by `x` when one of its two pieces relative to `x` is finite. -/
private lemma not_splits_of_finite {x y : Set ℕ} (h : (y ∩ x).Finite ∨ (y \ x).Finite) :
    ¬ Splits x y := by
  rintro ⟨h1, h2⟩
  rcases h with h | h
  · exact h1 h
  · exact h2 h

/-- No countable family of sets splits every infinite set. -/
private lemma countable_not_splitting {S : Set (Set ℕ)} (hS : IsSplittingFamily S) (hc : S.Countable) :
    False := by
  obtain ⟨x0, hx0, -⟩ := hS.2 Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
  obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨x0, hx0⟩
  choose W hWsub hWinf hWfin using exists_split_piece
  obtain ⟨Y, hY0, hYs⟩ : ∃ Y : ℕ → Set ℕ, Y 0 = Set.univ ∧ ∀ k, Y (k + 1) = W (Y k) (f k) :=
    ⟨fun n => Nat.rec Set.univ (fun k Yk => W Yk (f k)) n, rfl, fun k => rfl⟩
  have hYinf : ∀ n, (Y n).Infinite := by
    intro n
    induction n with
    | zero => rw [hY0]; exact Set.infinite_univ
    | succ k ih => rw [hYs k]; exact hWinf _ _ ih
  have hYsub : ∀ n, Y (n + 1) ⊆ Y n := fun n => by
    rw [hYs n]
    exact hWsub _ _
  have hanti : Antitone Y := antitone_nat_of_succ_le (fun n => hYsub n)
  choose g hgY hgm using fun (n m : ℕ) => (hYinf n).exists_gt m
  obtain ⟨a, ha0, has⟩ : ∃ a : ℕ → ℕ, a 0 = g 0 0 ∧ ∀ k, a (k + 1) = g (k + 1) (a k) :=
    ⟨fun n => Nat.rec (g 0 0) (fun k ak => g (k + 1) ak) n, rfl, fun k => rfl⟩
  have hamem : ∀ n, a n ∈ Y n := by
    intro n
    cases n with
    | zero => rw [ha0]; exact hgY 0 0
    | succ k => rw [has k]; exact hgY (k + 1) (a k)
  have hamono : StrictMono a :=
    strictMono_nat_of_lt_succ (fun k => by rw [has k]; exact hgm (k + 1) (a k))
  have hyinf : (Set.range a).Infinite := Set.infinite_range_of_injective hamono.injective
  have hcof : ∀ k, (Set.range a \ Y k).Finite := by
    intro k
    refine ((Set.finite_lt_nat k).image a).subset ?_
    rintro e ⟨⟨m, rfl⟩, hnot⟩
    refine ⟨m, ?_, rfl⟩
    show m < k
    by_contra hmk
    exact hnot (hanti (not_lt.1 hmk) (hamem m))
  have hns : ∀ n, ¬ Splits (f n) (Set.range a) := by
    intro n
    apply not_splits_of_finite
    have hfin : (Y (n + 1) ∩ f n).Finite ∨ (Y (n + 1) \ f n).Finite := by
      rw [hYs n]
      exact hWfin _ _
    rcases hfin with h | h
    · left
      refine (h.union (hcof (n + 1))).subset ?_
      intro e he
      by_cases hY : e ∈ Y (n + 1)
      · exact Or.inl ⟨hY, he.2⟩
      · exact Or.inr ⟨he.1, hY⟩
    · right
      refine (h.union (hcof (n + 1))).subset ?_
      intro e he
      by_cases hY : e ∈ Y (n + 1)
      · exact Or.inl ⟨hY, he.2⟩
      · exact Or.inr ⟨he.1, hY⟩
  obtain ⟨x, hx, hs⟩ := hS.2 (Set.range a) ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩)
  rw [hf] at hx
  obtain ⟨n, rfl⟩ := hx
  exact hns n hs

/-- Halbeisen 9.S.splitting_uncountable. The first uncountable cardinal is at most the splitting number `𝔰`. -/
theorem aleph_one_le_splittingNumber :
    Cardinal.aleph 1 ≤ splittingNumber := by
  unfold splittingNumber
  refine le_csInf ⟨Cardinal.mk (infSubsets (Set.univ : Set ℕ)), infSubsets (Set.univ : Set ℕ),
    isSplittingFamily_infSubsets, rfl⟩ ?_
  rintro κ ⟨S, hS, rfl⟩
  rw [Cardinal.aleph_one_le_iff]
  by_contra hle
  rw [not_lt] at hle
  have hcount : Countable S := Cardinal.mk_le_aleph0_iff.1 hle
  exact countable_not_splitting hS (Set.to_countable S)

end Halbeisen
