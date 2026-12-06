/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.independence_nonempty_criterion: independence through non-emptiness

The item is an exercise left to the reader. For an infinite family `I` of subsets of ω, the family is
independent exactly when, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set `⋂ I₀ \ ⋃ J₀`
is non-empty. The statement is the book's equivalence: the glossary's `IsIndependentFamily` on the left, the
non-emptiness condition on the right, with `finSets I` for the finite subfamilies `fin(I)` and the empty
intersection read as ω (glossary convention).

The book's exercise does not assume that `I` lies in `[ω]^ω`. The membership condition is part of the left-hand
notion, and the right-hand condition already forces it: if a member were finite, a minimal trace on it of a
finite intersection of other members would be contained in every remaining member, and that member together
with the minimal intersection refutes the condition. So no hypothesis beyond the infiniteness of `I` is added.

The proof of the exercise is the argument sketched in the previous paragraph, made precise. Starting from a
finite, non-empty Boolean combination of minimal size, a further member of `I` either cuts it strictly, giving a
smaller finite non-empty combination, or contains it, in which case the complementary combination is empty. The
forward direction is then immediate, and the backward direction follows because every combination is non-empty
and so, by the same argument, infinite.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The set difference `⋂ I₀ \ ⋃ J₀` written with complements, as in the glossary's `IsIndependentFamily`. -/
private lemma diff_eq_inter_compl (I₀ J₀ : Finset (Set ℕ)) :
    (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) = (⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ := by
  ext x
  simp

/-- Under the non-emptiness condition, every finite subfamily combination is infinite. Minimal size argument:
a finite, non-empty combination of least size is either cut strictly by a further member of `I`, which yields a
smaller such combination, or contained in that member, which makes the complementary combination empty. -/
private lemma infinite_of_nonempty {I : Set (Set ℕ)} (hI : I.Infinite)
    (H : ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ → (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ≠ ∅) :
    ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ → ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).Infinite := by
  classical
  have key : ∀ n : ℕ, ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ →
      ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).Finite → ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)).ncard = n → False := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro I₀ hI₀ J₀ hJ₀ hdisj hfin hcard
      have hI₀' : (I₀ : Set (Set ℕ)) ⊆ I := hI₀
      have hJ₀' : (J₀ : Set (Set ℕ)) ⊆ I := hJ₀
      obtain ⟨A, hAI, hAn⟩ := (hI.sdiff (I₀.finite_toSet.union J₀.finite_toSet)).nonempty
      have hAI₀ : A ∉ I₀ := fun h => hAn (Or.inl h)
      have hAJ₀ : A ∉ J₀ := fun h => hAn (Or.inr h)
      have hA1 : ((insert A I₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
        rw [Finset.coe_insert]
        exact Set.insert_subset hAI hI₀'
      have hA2 : ((insert A J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
        rw [Finset.coe_insert]
        exact Set.insert_subset hAI hJ₀'
      have hdisj1 : Disjoint (insert A I₀) J₀ := Finset.disjoint_insert_left.2 ⟨hAJ₀, hdisj⟩
      have hdisj2 : Disjoint I₀ (insert A J₀) := Finset.disjoint_insert_right.2 ⟨hAI₀, hdisj⟩
      have hD1 : (⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)
          = ((⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y)) ∩ A := by
        ext x
        simp only [Finset.set_biInter_insert, Set.mem_sdiff, Set.mem_inter_iff, Set.mem_iInter,
          Set.mem_iUnion, exists_prop, not_exists, not_and]
        tauto
      by_cases hDA : (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ⊆ A
      · have hempty : (⋂ x ∈ I₀, x) \ (⋃ y ∈ insert A J₀, y) = ∅ := by
          rw [Set.eq_empty_iff_forall_notMem]
          intro x hx
          have hxD : x ∈ (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) :=
            ⟨hx.1, fun h => hx.2 (by rw [Finset.set_biUnion_insert]; exact Or.inr h)⟩
          exact hx.2 (by rw [Finset.set_biUnion_insert]; exact Or.inl (hDA hxD))
        exact H I₀ hI₀ (insert A J₀) hA2 hdisj2 hempty
      · have hss : (⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y) ⊂ (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) := by
          rw [hD1]
          exact ⟨Set.inter_subset_left, fun h => hDA fun x hx => (h hx).2⟩
        have hfin1 : ((⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)).Finite := hfin.subset hss.1
        have hlt : ((⋂ x ∈ insert A I₀, x) \ (⋃ y ∈ J₀, y)).ncard < n := hcard ▸ Set.ncard_lt_ncard hss hfin
        exact ih _ hlt (insert A I₀) hA1 J₀ hJ₀ hdisj1 hfin1 rfl
  intro I₀ hI₀ J₀ hJ₀ hdisj
  by_contra hfin
  rw [Set.not_infinite] at hfin
  exact key _ I₀ hI₀ J₀ hJ₀ hdisj hfin rfl

/-- Halbeisen 9.S.independence_nonempty_criterion. For an infinite family `I` of subsets of ω, the family
is independent if and only if, for any two disjoint finite subfamilies `I₀` and `J₀` of `I`, the set
`⋂ I₀ \ ⋃ J₀` is non-empty. -/
theorem independent_iff_inter_sdiff_sUnion_ne_empty {I : Set (Set ℕ)} (hI : I.Infinite) :
    IsIndependentFamily I ↔
      ∀ I₀ ∈ finSets I, ∀ J₀ ∈ finSets I, Disjoint I₀ J₀ →
        (⋂ x ∈ I₀, x) \ (⋃ y ∈ J₀, y) ≠ ∅ := by
  classical
  constructor
  · rintro ⟨-, hcomb⟩ I₀ hI₀ J₀ hJ₀ hdisj
    have h := hcomb I₀ J₀ hI₀ hJ₀ hdisj
    rw [← diff_eq_inter_compl] at h
    exact h.nonempty.ne_empty
  · intro H
    have hinf := infinite_of_nonempty hI H
    refine ⟨fun A hA => ?_, fun I₀ J₀ hI₀ hJ₀ hdisj => ?_⟩
    · have hAinf : A.Infinite := by
        have h := hinf {A} (show (({A} : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I by simpa using hA)
          ∅ (show ((∅ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I by simp) (by simp)
        simpa using h
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hAinf⟩
    · have h := hinf I₀ hI₀ J₀ hJ₀ hdisj
      rw [diff_eq_inter_compl] at h
      exact h

end Halbeisen
