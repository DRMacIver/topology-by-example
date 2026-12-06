/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.0: a fusion lemma for completely Ramsey-null sets

The item says that if a set of infinite subsets of `ω` is completely Ramsey-null, then every infinite set `x`
has an infinite subset `y` such that no infinite member of the family is almost contained in `y`. The family
is a `Set (Set ℕ)` with the glossary's `IsCompletelyRamseyNull`, and the standing restriction `C ⊆ [ω]^ω` of
the book is stated as a separate hypothesis, as the glossary requires (the predicate itself does not carry it).
Almost containment is the glossary's `AlmostSubset`, and `[x]^ω` is `infSubsets x`. The infiniteness clause for
`z` is kept as written in the book, although members of `C` are already infinite by the standing restriction.
No degenerate-case hypothesis is needed and no hypothesis is added.

The item has no deferred parts. Its proof is a fusion argument: starting from `x`, each stage shrinks the current
infinite set so that every finite pattern lying below the stage's least element avoids the family on every basic
open set above it. The least elements of the stages form a strictly increasing sequence, and the set they form is
the required `y`. The auxiliary facts used along the way are private to this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Shrinking an infinite set can only shrink the basic open set `[s, x]^ω`. -/
private theorem basicOpen_mono_right {s : Finset ℕ} {x y : Set ℕ} (h : x ⊆ y) :
    basicOpen s x ⊆ basicOpen s y := by
  intro z hz
  exact ⟨hz.1, hz.2.1, hz.2.2.trans (Set.union_subset_union_right _ h)⟩

/-- Finitely many patterns `s`, all of whose entries lie below `b`, can be made to avoid `C` on a common
infinite subset of an infinite set lying above `b`. Induction on the finite family of patterns, using the
hypothesis on each pattern in turn. -/
private theorem exists_subset_avoiding_finite {C : Set (Set ℕ)} (hnull : IsCompletelyRamseyNull C)
    (b : ℕ) (S : Finset (Finset ℕ)) :
    (∀ s ∈ S, ∀ t ∈ s, t < b) → ∀ y : Set ℕ, y.Infinite → (∀ n ∈ y, b ≤ n) →
      ∃ y' : Set ℕ, y' ⊆ y ∧ y'.Infinite ∧ ∀ s ∈ S, basicOpen s y' ∩ C = ∅ := by
  induction S using Finset.induction_on with
  | empty =>
    intro _ y hy _
    exact ⟨y, Set.Subset.rfl, hy, by simp⟩
  | insert a S haS ih =>
    intro hS y hy hb
    obtain ⟨y1, hy1sub, hy1inf, hy1⟩ :=
      ih (fun s hs t ht => hS s (Finset.mem_insert_of_mem hs) t ht) y hy hb
    have hpair : IsBasicPair a y1 :=
      ⟨(mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy1inf⟩,
        fun t ht n hn => lt_of_lt_of_le (hS a (Finset.mem_insert_self a S) t ht) (hb n (hy1sub hn))⟩
    obtain ⟨y2, hy2mem, hy2⟩ := hnull a y1 hpair
    obtain ⟨hy2sub, hy2inf⟩ := (mem_infSubsets_nat _ _).1 hy2mem
    refine ⟨y2, hy2sub.trans hy1sub, hy2inf, ?_⟩
    intro t ht
    rcases Finset.mem_insert.1 ht with rfl | ht'
    · exact hy2
    · refine Set.eq_empty_of_subset_empty ?_
      rw [← hy1 t ht']
      exact Set.inter_subset_inter (basicOpen_mono_right hy2sub) Set.Subset.rfl

/-- One fusion stage: an infinite set `y` has an infinite subset `y'` lying strictly above its least element,
such that every pattern `s` whose entries are at most `min y` avoids `C` on `[s, y']^ω`. -/
private theorem exists_fusion_step {C : Set (Set ℕ)} (hnull : IsCompletelyRamseyNull C)
    (y : Set ℕ) (hy : y.Infinite) :
    ∃ y' : Set ℕ, y' ⊆ y ∧ y'.Infinite ∧ (∀ n ∈ y', sInf y < n) ∧
      ∀ s : Finset ℕ, (∀ t ∈ s, t ≤ sInf y) → basicOpen s y' ∩ C = ∅ := by
  have hy0 : (y \ Iic (sInf y)).Infinite := hy.sdiff (Set.finite_Iic _)
  obtain ⟨y', hy'sub, hy'inf, hy'⟩ :=
    exists_subset_avoiding_finite hnull (sInf y + 1) (Finset.range (sInf y + 1)).powerset
      (fun s hs t ht => Finset.mem_range.1 (Finset.mem_powerset.1 hs ht))
      (y \ Iic (sInf y)) hy0 (fun n hn => by
        have h1 := hn.2
        simp only [Set.mem_Iic, not_le] at h1
        omega)
  refine ⟨y', hy'sub.trans Set.sdiff_subset, hy'inf, fun n hn => ?_, fun s hs => ?_⟩
  · have h1 := (hy'sub hn).2
    simp only [Set.mem_Iic, not_le] at h1
    exact h1
  · refine hy' s (Finset.mem_powerset.2 fun t ht => Finset.mem_range.2 ?_)
    have := hs t ht
    omega

/-- Halbeisen 10.0. If a set `C` of infinite subsets of `ω` is completely Ramsey-null, then every infinite
`x ⊆ ω` has an infinite subset `y ⊆ x` such that no infinite member of `C` is almost contained in `y`. -/
theorem exists_infinite_subset_avoiding_of_isCompletelyRamseyNull {C : Set (Set ℕ)}
    (hC : C ⊆ infSubsets (univ : Set ℕ)) (hnull : IsCompletelyRamseyNull C) :
    ∀ x ∈ infSubsets (univ : Set ℕ),
      ∃ y ∈ infSubsets x, ¬ ∃ z ∈ C, z.Infinite ∧ AlmostSubset z y := by
  -- the standing restriction `C ⊆ [ω]^ω` is not needed by the argument below; it is kept in the statement only
  have _hCsub := hC
  intro x hx
  have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
  -- one fusion stage, chosen once and for all as a function of the current set
  choose! T hTsub hTinf hTgt hTnull using exists_fusion_step hnull
  -- the stages: `Y n` is the set after `n` steps, starting from `x`
  obtain ⟨Y, hY0, hYs⟩ : ∃ Y : ℕ → Set ℕ, Y 0 = x ∧ ∀ n, Y (n + 1) = T (Y n) :=
    ⟨fun n => T^[n] x, rfl, fun n => Function.iterate_succ_apply' T n x⟩
  have hYinf : ∀ n, (Y n).Infinite ∧ Y n ⊆ x := by
    intro n
    induction n with
    | zero => exact ⟨by rw [hY0]; exact hxinf, by simp [hY0]⟩
    | succ n ih =>
      rw [hYs]
      exact ⟨hTinf _ ih.1, (hTsub _ ih.1).trans ih.2⟩
  have hanti : Antitone Y := antitone_nat_of_succ_le (fun n => by
    rw [hYs]
    exact hTsub _ (hYinf n).1)
  -- the least elements of the stages
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ℕ, ∀ n, a n = sInf (Y n) := ⟨fun n => sInf (Y n), fun n => rfl⟩
  have haY : ∀ n, a n ∈ Y n := fun n => by
    rw [ha n]
    exact Nat.sInf_mem (hYinf n).1.nonempty
  have hastrict : StrictMono a := strictMono_nat_of_lt_succ (fun n => by
    have h1 : a (n + 1) ∈ T (Y n) := by
      rw [← hYs]
      exact haY (n + 1)
    rw [ha n]
    exact hTgt _ (hYinf n).1 _ h1)
  -- after stage `n`, every pattern below `a n` avoids `C` on the basic open set of the next stage
  have hinv : ∀ n, ∀ s : Finset ℕ, (∀ t ∈ s, t ≤ a n) → basicOpen s (Y (n + 1)) ∩ C = ∅ := by
    intro n s hs
    rw [hYs]
    exact hTnull _ (hYinf n).1 s (fun t ht => by
      have h1 := hs t ht
      rw [ha n] at h1
      exact h1)
  refine ⟨Set.range a, (mem_infSubsets_nat _ _).2 ⟨?_, Set.infinite_range_of_injective hastrict.injective⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hYinf n).2 (haY n)
  · rintro ⟨z, hzC, hzinf, hzalm⟩
    have hfin : (z \ Set.range a).Finite := hzalm
    obtain ⟨N, hN⟩ := hfin.bddAbove
    -- infinitely many points of `z` lie in `y`, so pick one beyond `N`
    have hzy : (z ∩ Set.range a).Infinite := by
      have hEq : z ∩ Set.range a = z \ (z \ Set.range a) := by
        ext m
        simp only [Set.mem_inter_iff, Set.mem_sdiff]
        tauto
      rw [hEq]
      exact hzinf.sdiff hfin
    obtain ⟨k, hk, hkN⟩ := hzy.exists_gt N
    obtain ⟨n, hn⟩ := hk.2
    have hfinite : (z ∩ Set.Iic k).Finite := (Set.finite_Iic k).subset Set.inter_subset_right
    obtain ⟨s, hs⟩ : ∃ s : Finset ℕ, ∀ t, t ∈ s ↔ t ∈ z ∩ Set.Iic k :=
      ⟨hfinite.toFinset, fun t => hfinite.mem_toFinset⟩
    have hbad := hinv n s (fun t ht => by
      rw [hn]
      exact ((hs t).1 ht).2)
    -- `z` is a member of the basic open set `[s, Y (n+1)]^ω`, which is impossible
    have hmem : z ∈ basicOpen s (Y (n + 1)) := by
      refine ⟨(mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hzinf⟩,
        fun t ht => ((hs t).1 (Finset.mem_coe.1 ht)).1, ?_⟩
      intro m hm
      by_cases hmk : m ≤ k
      · exact Set.mem_union_left _ (Finset.mem_coe.2 ((hs m).2 ⟨hm, hmk⟩))
      · by_cases hmy : m ∈ Set.range a
        · obtain ⟨j, hj⟩ := hmy
          have hlt : n < j := hastrict.lt_iff_lt.1 (show a n < a j by rw [hn, hj]; omega)
          have hsub : Y j ⊆ Y (n + 1) := hanti (show n + 1 ≤ j by omega)
          have hmj : m ∈ Y j := by
            rw [← hj]
            exact haY j
          exact Set.mem_union_right _ (hsub hmj)
        · exfalso
          have := hN (show m ∈ z \ Set.range a from ⟨hm, hmy⟩)
          omega
    have hcontra : z ∈ basicOpen s (Y (n + 1)) ∩ C := ⟨hmem, hzC⟩
    rw [hbad] at hcontra
    simp at hcontra

end Halbeisen
