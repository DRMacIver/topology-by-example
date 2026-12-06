/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch15

/-!
# Halbeisen 15.14: the ultrafilter forcing is σ-closed

The item states that the ultrafilter forcing `U` is σ-closed, in the sense of the glossary notion
`Halbeisen.IsSigmaClosed`: every increasing ω-sequence of conditions has an upper bound. The conditions
of `U` are the infinite subsets of ω, ordered by almost inclusion in reverse. That `U` is a forcing
notion is a separate item (`Halbeisen.ultrafilterForcing_isForcingNotion`, from where `U` is
introduced); here the book only refers to it by that description, so it is not restated.

The proof is a diagonal construction. Given a decreasing (modulo finite sets) sequence of infinite
sets, each term is shrunk to the intersection of the terms up to it, which stays infinite. One
element is then picked from each of these intersections, at least as large as its index. The picked
elements form an infinite set that is almost contained in every term of the sequence.

Nothing in this item is deferred; the item has a single claim.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A decreasing (modulo finite sets) sequence of infinite sets has an infinite set almost contained
in each of them. The witness picks one element from each finite intersection of initial terms, at
least as large as its index. -/
private lemma exists_infinite_almost_subset (s : ℕ → Set ℕ) (hinf : ∀ n, (s n).Infinite)
    (hfin : ∀ m k : ℕ, m < k → (s k \ s m).Finite) :
    ∃ y : Set ℕ, y.Infinite ∧ ∀ n : ℕ, (y \ s n).Finite := by
  -- The intersection of the terms up to `n` is infinite: it misses only finitely many elements
  -- of `s n`.
  have hBinf : ∀ n : ℕ, {x : ℕ | ∀ i ≤ n, x ∈ s i}.Infinite := by
    intro n
    have hF : (⋃ i ∈ Set.Iic n, (s n \ s i)).Finite := by
      refine (Set.finite_Iic n).biUnion fun i hi => ?_
      rcases (Set.mem_Iic.mp hi).eq_or_lt with h | h
      · subst h
        simp
      · exact hfin i n h
    refine Set.Infinite.mono ?_ ((hinf n).sdiff hF)
    intro x hx
    show ∀ i ≤ n, x ∈ s i
    intro i hi
    by_contra hxi
    exact hx.2 (Set.mem_iUnion₂.mpr ⟨i, hi, hx.1, hxi⟩)
  -- Choose `a n` in the intersection of the terms up to `n`, with `n ≤ a n`.
  have hex : ∀ n : ℕ, ∃ x : ℕ, (∀ i ≤ n, x ∈ s i) ∧ n ≤ x := by
    intro n
    obtain ⟨x, hx, hnx⟩ := (hBinf n).exists_gt n
    exact ⟨x, hx, hnx.le⟩
  choose a ha hna using hex
  refine ⟨Set.range a, ?_, ?_⟩
  · apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    have h1 : a (M + 1) ≤ M := hM (Set.mem_range_self (M + 1))
    have h2 := hna (M + 1)
    omega
  · intro n
    refine ((Set.finite_Iio n).image a).subset ?_
    rintro x ⟨⟨k, rfl⟩, hxn⟩
    by_cases hkn : k < n
    · exact ⟨k, Set.mem_Iio.mpr hkn, rfl⟩
    · exact absurd (ha k n (by omega)) hxn

/-- Halbeisen 15.14. The ultrafilter forcing `U` is σ-closed: every increasing sequence of
conditions of `U` has an upper bound in `U`. -/
theorem ultrafilterForcing_isSigmaClosed : IsSigmaClosed UltrafilterForcing := by
  intro p hp
  obtain ⟨y, hyinf, hy⟩ := exists_infinite_almost_subset (fun n => (p n).1) (fun n => (p n).2)
    (fun m k h => (UltrafilterForcing.le_iff _ _).mp (hp m k h))
  exact ⟨⟨y, hyinf⟩, fun n => (UltrafilterForcing.le_iff _ _).mpr (hy n)⟩

end Halbeisen
