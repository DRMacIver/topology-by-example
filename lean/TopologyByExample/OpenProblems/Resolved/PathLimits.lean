/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PathSpace
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Convergence of paths

We prove two criteria for convergence in the space of paths of a tree of sets of natural numbers.
Every sequence of distinct paths converges along every free ultrafilter, and we give a sufficient
condition for the convergence of a sequence of paths.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.PathSpace

variable {T : Set (Set ℕ)}

/-- The set of members of `T` which belong to almost all of the paths `c n`. -/
def limitPath (T : Set (Set ℕ)) (c : ℕ → Set (Set ℕ)) : Set (Set ℕ) :=
  {t ∈ T | ∀ᶠ n in hyperfilter ℕ, t ∈ c n}

theorem isPath_limitPath {c : ℕ → Set (Set ℕ)} (hc : ∀ n, IsPath T (c n)) :
    IsPath T (limitPath T c) where
  subset := sep_subset _ _
  chain s hs t ht := by
    obtain ⟨n, hns, hnt⟩ := (hs.2.and ht.2).exists
    exact (hc n).chain s hns t hnt
  up s hs t ht hst := ⟨ht, hs.2.mono fun n hn ↦ (hc n).up s hn t ht hst⟩

/-- If the limit has no countable cofinal subset then it is contained in almost all paths. -/
theorem eventually_limitPath_subset {c : ℕ → Set (Set ℕ)} (hc : ∀ n, IsPath T (c n))
    (hb : ¬ CountType (limitPath T c)) : ∀ᶠ n in hyperfilter ℕ, limitPath T c ⊆ c n := by
  by_contra hcon
  rw [← Ultrafilter.eventually_not] at hcon
  refine hb ?_
  have h1 (n) : ∃ t, ¬ limitPath T c ⊆ c n → t ∈ limitPath T c ∧ t ∉ c n := by
    by_cases h : limitPath T c ⊆ c n
    · exact ⟨∅, fun h' ↦ absurd h h'⟩
    · obtain ⟨t, ht⟩ := not_subset.1 h
      exact ⟨t, fun _ ↦ ht⟩
  choose f hf using h1
  refine ⟨f, fun t ht ↦ ?_⟩
  obtain ⟨n, hn, htn⟩ := (hcon.and ht.2).exists
  refine ⟨n, (hf n hn).1, ?_⟩
  rcases (isPath_limitPath hc).chain _ (hf n hn).1 t ht with h | h
  · exact h
  · exact absurd ((hc n).up t htn _ (hf n hn).1.1 h) (hf n hn).2

theorem eventually_hyperfilter_not {p : ℕ → Prop} (h : ∀ m n, m ≠ n → p m → ¬ p n) :
    ∀ᶠ n in hyperfilter ℕ, ¬ p n := by
  refine hyperfilter_le_cofinite ?_
  have h1 : {n | p n}.Finite := Subsingleton.finite fun m hm n hn ↦
    by_contra fun hmn ↦ h m n hmn hm hn
  simpa [mem_cofinite, compl_ofPred] using h1

theorem exists_child_of_ssubset (hT : IsTree T) {b c : Set (Set ℕ)} (hb : IsPath T b)
    (hc : IsPath T c) (hbc : b ⊆ c) (hne : b ≠ c) : ∃ s ∈ c, Child T b s := by
  obtain ⟨x, hx, hxb⟩ := not_subset.1 fun h ↦ hne (hbc.antisymm h)
  refine exists_child hT hb hc hx (fun t ht ↦ ?_) hxb
  rcases hc.chain x hx t (hbc ht) with h | h
  · exact h
  · exact absurd (hb.up t ht x (hc.subset hx) h) hxb

/-- A neighbourhood of the limit contains, for almost all `n`, the path `c n`, and also almost all
points of `u n` if `c n` is the path of all sets above `u n`. -/
theorem eventually_of_isNhd (hT : IsTree T) {c : ℕ → Set (Set ℕ)} (hc : ∀ n, IsPath T (c n))
    (hinj : ∀ m n, m ≠ n → c m ≠ c n) {U : Set (Space T)} (hU : IsNhd (limitPath T c) U) :
    (∀ᶠ n in hyperfilter ℕ, Space.path (c n) (hc n) ∈ U) ∧
      ∀ u : ℕ → Set ℕ, (∀ n, u n ∈ c n) → (∀ n, ∀ t ∈ c n, AlmostSub (u n) t) →
        (∀ m n, m ≠ n → (u m ∩ u n).Finite) →
        ∀ᶠ n in hyperfilter ℕ, AlmostSub (u n) {k | Space.nat k ∈ U} := by
  have hb := isPath_limitPath hc
  by_cases hct : CountType (limitPath T c)
  · obtain ⟨F, S, hF, hS, hFb, hSb, m, hm⟩ := hU.1 hct
    have h1 : ∀ᶠ n in hyperfilter ℕ, ∀ t ∈ F, t ∈ c n :=
      (eventually_all_finite hF).2 fun t ht ↦ (hFb ht).2
    have h2 : ∀ᶠ n in hyperfilter ℕ, ∀ s ∈ S, s ∉ c n :=
      (eventually_all_finite hS).2 fun s hs ↦ Ultrafilter.eventually_not.2 fun h ↦
        (hSb s hs).2 ⟨(hSb s hs).1, h⟩
    refine ⟨(h1.and h2).mono fun n hn ↦ hm ⟨hn.1, hn.2, fun k _ h ↦ nomatch h⟩,
      fun u hu hun hud ↦ ?_⟩
    have h3 : ∀ᶠ n in hyperfilter ℕ, ∀ s ∈ S, ¬ AlmostSub s (u n) := by
      refine (eventually_all_finite hS).2 fun s hs ↦ eventually_hyperfilter_not ?_
      intro i j hij hi hj
      refine hT.infinite s (hSb s hs).1 ((hi.union (hj.union (hud i j hij))).subset fun x hx ↦ ?_)
      by_cases hxi : x ∈ u i
      · by_cases hxj : x ∈ u j
        · exact Or.inr (Or.inr ⟨hxi, hxj⟩)
        · exact Or.inr (Or.inl ⟨hx, hxj⟩)
      · exact Or.inl ⟨hx, hxi⟩
    filter_upwards [h1, h2, h3] with n hn1 hn2 hn3
    have h4 : (⋃ t ∈ F, u n \ t).Finite := hF.biUnion fun t ht ↦ hun n t (hn1 t ht)
    have h5 : (⋃ s ∈ S, s ∩ u n).Finite := hS.biUnion fun s hs ↦ by
      have h6 : ¬ AlmostSub (u n) s := fun h ↦
        hn2 s hs ((hc n).up _ (hu n) s (hSb s hs).1 h)
      exact ((hT.nested s (hSb s hs).1 _ ((hc n).subset (hu n))).resolve_left
        (hn3 s hs)).resolve_left h6
    refine ((h4.union h5).union (finite_Iio m)).subset ?_
    rintro k ⟨hk, hkU⟩
    by_contra hcon
    simp only [mem_union, mem_iUnion, not_or, not_exists] at hcon
    refine hkU (hm ⟨fun t ht ↦ by_contra fun h ↦ hcon.1.1 t ht ⟨hk, h⟩,
      fun s hs h ↦ hcon.1.2 s hs ⟨h, hk⟩, fun l hl h ↦ hcon.2 ?_⟩)
    rw [Space.nat.inj h]
    exact hl
  · obtain ⟨S, hS, h1⟩ := hU.2 hct
    have h2 : ∀ᶠ n in hyperfilter ℕ, limitPath T c ≠ c n := eventually_hyperfilter_not
      fun m n hmn hm hn ↦ hinj m n hmn (hm.symm.trans hn)
    have h3 : ∀ᶠ n in hyperfilter ℕ, ∀ s ∈ S, Child T (limitPath T c) s → s ∉ c n := by
      refine (eventually_all_finite hS).2 fun s hs ↦ ?_
      by_cases h : Child T (limitPath T c) s
      · have h4 : ∀ᶠ n in hyperfilter ℕ, s ∉ c n := Ultrafilter.eventually_not.2 fun h' ↦
          h.notMem ⟨h.mem, h'⟩
        exact h4.mono fun n hn _ ↦ hn
      · exact Eventually.of_forall fun n h' ↦ absurd h' h
    have h5 : ∀ᶠ n in hyperfilter ℕ, ∃ s ∈ c n, Child T (limitPath T c) s ∧ s ∉ S := by
      filter_upwards [eventually_limitPath_subset hc hct, h2, h3] with n hn1 hn2 hn3
      obtain ⟨s, hs, hsb⟩ := exists_child_of_ssubset hT hb (hc n) hn1 hn2
      exact ⟨s, hs, hsb, fun h ↦ hn3 s h hsb hs⟩
    refine ⟨h5.mono fun n ⟨s, hs, hsb, hsS⟩ ↦ (h1 s hsb hsS).1 _ _ hs, fun u _ hun _ ↦
      h5.mono fun n ⟨s, hs, hsb, hsS⟩ ↦ (hun n s hs).trans (h1 s hsb hsS).2⟩

/-- Convergence of a sequence of paths `a n` to `b`: every member of `b` belongs to almost all of
them, and every immediate successor of `b` belongs to at most one of them. -/
theorem tendsto_path (hT : IsTree T) {b : Set (Set ℕ)} (hb : IsPath T b) {a : ℕ → Set (Set ℕ)}
    (ha : ∀ n, IsPath T (a n)) (h1 : ∀ s, Child T b s → ∀ m n, m ≠ n → s ∈ a m → s ∉ a n)
    (h2 : ∀ t ∈ b, ∀ᶠ n in cofinite, t ∈ a n) (h3 : CountType b ∨ ∀ n, b ⊆ a n ∧ b ≠ a n) :
    Tendsto (fun n ↦ Space.path (a n) (ha n)) cofinite (𝓝 (Space.path b hb)) := by
  have hfin (s) (hs : Child T b s) : ∀ᶠ n in cofinite, s ∉ a n := by
    have h : {n | s ∈ a n}.Finite := Subsingleton.finite fun m hm n hn ↦
      by_contra fun hmn ↦ h1 s hs m n hmn hm hn
    simpa [Filter.Eventually, mem_cofinite, compl_ofPred] using h
  refine tendsto_nhds.2 fun U hU hbU ↦ ?_
  by_cases hct : CountType b
  · obtain ⟨F, S, hF, hS, hFb, hSb, m, hm⟩ := (hU b hb hbU).1 hct
    have h4 : ∀ᶠ n in cofinite, ∀ t ∈ F, t ∈ a n :=
      (eventually_all_finite hF).2 fun t ht ↦ h2 t (hFb ht)
    have h5 : ∀ᶠ n in cofinite, ∀ s ∈ S, s ∉ a n := by
      refine (eventually_all_finite hS).2 fun s hs ↦ by_contra fun hcon ↦ ?_
      have h6 : ∃ᶠ n in cofinite, s ∈ a n := by simpa [Filter.Frequently] using hcon
      have h7 (t) (ht : t ∈ b) : AlmostSub s t := by
        obtain ⟨n, hns, hnt⟩ := (h6.and_eventually (h2 t ht)).exists
        rcases (ha n).chain s hns t hnt with h | h
        · exact h
        · exact absurd (hb.up t ht s (hSb s hs).1 h) (hSb s hs).2
      obtain ⟨s', hs', hs'b⟩ := exists_child hT hb (isPath_above hT (hSb s hs).1)
        ⟨(hSb s hs).1, .refl s⟩ h7 (hSb s hs).2
      obtain ⟨n, hns, hn⟩ := (h6.and_eventually (hfin s' hs'b)).exists
      exact hn ((ha n).up s hns s' hs'.1 hs'.2)
    exact (h4.and h5).mono fun n hn ↦ hm ⟨hn.1, hn.2, fun k _ h ↦ nomatch h⟩
  · obtain ⟨S, hS, h4⟩ := (hU b hb hbU).2 hct
    have h5 := h3.resolve_left hct
    have h6 : ∀ᶠ n in cofinite, ∀ s ∈ S, Child T b s → s ∉ a n := by
      refine (eventually_all_finite hS).2 fun s _ ↦ ?_
      by_cases h : Child T b s
      · exact (hfin s h).mono fun n hn _ ↦ hn
      · exact Eventually.of_forall fun n h' ↦ absurd h' h
    refine h6.mono fun n hn ↦ ?_
    obtain ⟨s, hs, hsb⟩ := exists_child_of_ssubset hT hb (ha n) (h5 n).1 (h5 n).2
    exact (h4 s hsb fun h ↦ hn s h hsb hs).1 _ _ hs

end TopologyByExample.OpenProblems.Resolved.PathSpace

end
