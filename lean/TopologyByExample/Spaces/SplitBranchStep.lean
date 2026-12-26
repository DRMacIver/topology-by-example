/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranch
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# Adding a branch for a given bounded set

The cut is the least height at which points outside the set are available
arbitrarily close from above, despite any finite list of earlier branches.
At the cut there is also an unlimited supply of points inside the set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] {S : Set (Branch X)} {K : Set X}

private def available (S : Set (Branch X)) (K : Set X) : Set ℝ :=
  {t | 0 ≤ t ∧ ∀ b > t, ∀ s : Finset (Branch X), ↑s ⊆ S →
    ∃ x ∈ Kᶜ, t < height x ∧ height x < b ∧ Avoids s x}

private theorem least_available (S : Set (Branch X)) (hK : ∃ a, ∀ x ∈ K, height x < a) :
    ∃ t, IsLeast (available S K) t := by
  obtain ⟨a, ha⟩ := hK
  have hne : (available S K).Nonempty := by
    refine ⟨max 0 a, le_max_left _ _, fun b hb s _ ↦ ?_⟩
    obtain ⟨x, hx, hx', _, hav⟩ := fresh (le_max_left _ _) hb s ∅
    exact ⟨x, fun h ↦ (ha x h).not_ge ((le_max_right _ _).trans hx.le), hx, hx', hav⟩
  have hbd : 0 ∈ lowerBounds (available S K) := fun _ ht ↦ ht.1
  refine ⟨sInf (available S K), ⟨le_csInf hne hbd, ?_⟩, fun _ ht ↦ csInf_le ⟨0, hbd⟩ ht⟩
  intro b hb s hs
  obtain ⟨t, ht, htb⟩ := exists_lt_of_csInf_lt hne hb
  obtain ⟨x, hx, hx', hxb, hav⟩ := ht.2 b htb s hs
  exact ⟨x, hx, (csInf_le ⟨0, hbd⟩ ht).trans_lt hx', hxb, hav⟩

private theorem inside {t : ℝ} (ht : IsLeast (available S K) t) (hK : Positive S K)
    {a b : ℝ} (ha : a < t) (hb : t < b) {s : Finset (Branch X)} (hs : ↑s ⊆ S) :
    ∃ x ∈ K, 0 < height x ∧ height x ≠ t ∧ height x ∈ Ioo a b ∧ Avoids s x := by
  classical
  rcases ht.1.1.eq_or_lt with h | h
  · subst t
    obtain ⟨x, hx, hpos, hxb, hav⟩ := hK b hb s hs
    exact ⟨x, hx, hpos, hpos.ne', ⟨ha.trans hpos, hxb⟩, hav⟩
  obtain ⟨d, hd, hdt⟩ := exists_between (max_lt h ha)
  obtain ⟨hd0, had⟩ := max_lt_iff.mp hd
  have hne : d ∉ available S K := fun hd ↦ hdt.not_ge (ht.2 hd)
  unfold available at hne
  simp only [mem_ofPred_eq, not_and, not_forall, not_exists, mem_compl_iff] at hne
  obtain ⟨e, he, u, _, h⟩ := hne hd0.le
  obtain ⟨x, hx, hx', _, hav⟩ := fresh hd0.le (lt_min he hdt) (s ∪ u) ∅
  obtain ⟨hxe, hxt⟩ := lt_min_iff.mp hx'
  have hmem : x ∈ K := by
    by_contra hn
    exact h x hn hx hxe fun B hB ↦ hav B (Finset.mem_union_right _ hB)
  exact ⟨x, hmem, hd0.trans hx, hxt.ne, ⟨had.trans hx, hxt.trans hb⟩,
    fun B hB ↦ hav B (Finset.mem_union_left _ hB)⟩

/-- A convergent height sequence has just finitely many values outside any interval
containing its limit. -/
theorem approach_of_tendsto {f : ℕ → X} {t : ℝ} (h : Tendsto (height ∘ f) atTop (𝓝 t))
    (a : ℝ) (ha : a < t) (b : ℝ) (hb : t < b) :
    {x ∈ range f | height x ∉ Ioo a b}.Finite := by
  have he := h.eventually (Ioo_mem_nhds ha hb)
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at he
  refine (he.image f).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, hi, rfl⟩

/-- A sequence whose heights converge without attaining their limit has infinite range. -/
theorem infinite_of_tendsto {f : ℕ → X} {t : ℝ} (h : Tendsto (height ∘ f) atTop (𝓝 t))
    (hn : ∀ i, height (f i) ≠ t) : (range f).Infinite := by
  intro hf
  obtain ⟨_, ⟨i, rfl⟩, he⟩ := (hf.image height).isClosed.mem_of_tendsto h
    (Eventually.of_forall fun i ↦ mem_image_of_mem height (mem_range_self _))
  exact hn i he

private theorem exhaust (hc : S.Countable) : ∃ s : ℕ → Finset (Branch X),
    (∀ i, ↑(s i) ⊆ S) ∧ ∀ B ∈ S, ∀ᶠ i in atTop, B ∈ s i := by
  classical
  let := hc.to_subtype
  obtain ⟨u, hu⟩ := (atTop : Filter (Finset S)).exists_seq_tendsto
  refine ⟨fun i ↦ (u i).image Subtype.val, fun i B hB ↦ ?_, fun B hB ↦ ?_⟩
  · obtain ⟨C, _, rfl⟩ := Finset.mem_image.mp hB
    exact C.property
  filter_upwards [hu.eventually (eventually_finset_mem_atTop (⟨B, hB⟩ : S))] with i hi
  exact Finset.mem_image_of_mem _ hi

private theorem finite_inter {f : ℕ → X} {B : Branch X}
    (h : ∀ᶠ i in atTop, f i ∉ B.support) : (range f ∩ B.support).Finite := by
  rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at h
  refine (h.image f).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, fun hn ↦ hn hi, rfl⟩

/-- A countable family of earlier branches leaves room to add a branch detecting
a positive set of bounded height. -/
theorem add_branch (hc : S.Countable) (hb : ∃ a, ∀ x ∈ K, height x < a) (hp : Positive S K) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧
      B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ := by
  obtain ⟨t, ht⟩ := least_available S hb
  obtain ⟨s, hs, hs'⟩ := exhaust hc
  let d (i : ℕ) := 1 / (i + 1 : ℝ)
  have hd : Tendsto d atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hpos (i) : 0 < d i := by unfold d; positivity
  have hlt (i) : t - d i < t := sub_lt_self _ (hpos i)
  have hgt (i) : t < t + d i := lt_add_of_pos_right _ (hpos i)
  choose l hl hlp hln hli hla using fun i ↦ inside ht hp (hlt i) (hgt i) (hs i)
  choose u hu hup hui hua using fun i ↦ ht.1.2 _ (hgt i) (s i) (hs i)
  have ht' : Tendsto (fun i ↦ t + d i) atTop (𝓝 t) := by
    simpa using (tendsto_const_nhds (x := t)).add hd
  have hl' : Tendsto (height ∘ l) atTop (𝓝 t) := by
    have h : Tendsto (fun i ↦ t - d i) atTop (𝓝 t) := by
      simpa using (tendsto_const_nhds (x := t)).sub hd
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le h ht'
      (fun i ↦ (hli i).1.le) (fun i ↦ (hli i).2.le)
  have hu' : Tendsto (height ∘ u) atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht'
      (fun i ↦ (hup i).le) (fun i ↦ (hui i).le)
  have hlK : range l ⊆ K := range_subset_iff.mpr hl
  have huK : range u ⊆ Kᶜ := range_subset_iff.mpr hu
  let B : Branch X := {
    lower := range l
    upper := range u
    cut := t
    disjoint := disjoint_left.mpr fun _ hx hy ↦ huK hy (hlK hx)
    upper_infinite := infinite_of_tendsto hu' fun i ↦ (hup i).ne'
    countable := (countable_range _).union (countable_range _)
    positive := by
      rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
      · exact hlp i
      exact ht.1.1.trans_lt (hup i)
    above := by rintro _ ⟨i, rfl⟩; exact hup i
    approach := by
      intro a ha b hb
      apply ((approach_of_tendsto hl' a ha b hb).union
        (approach_of_tendsto hu' a ha b hb)).subset
      rintro x ⟨h | h, h'⟩
      · exact .inl ⟨h, h'⟩
      exact .inr ⟨h, h'⟩ }
  refine ⟨B, fun C hC ↦ ?_, infinite_of_tendsto hl' hln, hlK, huK⟩
  change ((range l ∪ range u) ∩ C.support).Finite
  rw [union_inter_distrib_right]
  exact (finite_inter ((hs' C hC).mono fun i hi ↦ hla i C hi)).union
    (finite_inter ((hs' C hC).mono fun i hi ↦ hua i C hi))

end TopologyByExample.SplitBranch
