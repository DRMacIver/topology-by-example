/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 26.S.ugly_implies_bad: ugly conditions are bad

The item is a remark in the text after the definitions of good, bad, ugly and completely ugly
conditions: a Mathias condition that is ugly with respect to an open set `O` is also bad with respect
to `O`. The Lean statement takes the chapter's standing hypotheses explicitly: the Ramsey family `E`
(`IsRamseyFamily E`), the open set `O` (`IsUpperSet O`), and the fact that the pair is a Mathias
condition (`MathiasCond E s x`), since the book applies ugly and bad to conditions only. The
conclusion is `MathiasBad E O s x`, the negation of goodness of the pair. The argument uses only that
`E` is a free family.

Not formalized from this item: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Private support lemma: shrinking the reservoir and adding a point `a` of the reservoir to the stem
keeps the basic open set inside the one of the original condition. -/
private theorem basicOpen_insert_sdiff_subset (s : Finset ℕ) (y : Set ℕ) (a : ℕ) (ha : a ∈ y)
    (y' : Set ℕ) (hy' : y' ⊆ y) :
    basicOpen (insert a s) y' ⊆ basicOpen s y := by
  rintro z ⟨hz1, hz2, hz3⟩
  refine ⟨hz1, ?_, ?_⟩
  · intro n hn
    apply hz2
    rw [Finset.coe_insert]
    exact Set.mem_insert_of_mem _ hn
  · intro n hn
    have h := hz3 hn
    rw [Finset.coe_insert, Set.mem_union, Set.mem_insert_iff] at h
    rw [Set.mem_union]
    rcases h with (h | h) | h
    · exact Or.inr (by rw [h]; exact ha)
    · exact Or.inl h
    · exact Or.inr (hy' h)

/-- Halbeisen 26.S.ugly_implies_bad. For an open set `O` of Mathias conditions over a Ramsey family
`E`, if a Mathias condition `(s, x)` is ugly with respect to `O`, then it is bad with respect to `O`. -/
theorem mathiasUgly_implies_mathiasBad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) {s : Finset ℕ} {x : Set ℕ}
    (hcond : MathiasCond E s x) (hugly : MathiasUgly E O s x) :
    MathiasBad E O s x := by
  -- The argument needs neither the openness of `O` nor the condition `(s, x)` itself; the two
  -- hypotheses are kept in the statement and are only acknowledged here.
  have _ := hO
  have _ := hcond
  unfold MathiasBad
  rintro ⟨y, hy, hyx, hsub⟩
  -- `y` is a member of the free family `E`, hence infinite, hence it has an element `a`.
  obtain ⟨a, ha⟩ := (IsFreeFamily.infinite_of_mem hE.1 hy.1).nonempty
  have hbad : ¬ MathiasGood E O (insert a s) (x \ Set.Iio (a + 1)) := hugly a (hyx ha)
  refine hbad ⟨y \ Set.Iio (a + 1), mathiasCond_insert_sdiff_Iio hE.1 hy a ha, ?_, ?_⟩
  · intro n hn
    exact ⟨hyx hn.1, hn.2⟩
  · exact (basicOpen_insert_sdiff_subset s y a ha _ Set.sdiff_subset).trans hsub

end Halbeisen
