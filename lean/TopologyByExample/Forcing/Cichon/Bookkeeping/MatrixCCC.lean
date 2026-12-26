/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Schedule
public import TopologyByExample.Forcing.Cichon.Bookkeeping.Amalgamate
public import TopologyByExample.Forcing.Boolean.CCC

/-!
# The countable chain condition for a matrix schedule

Expose the last shared round of an uncountable family. A finite tuple of
colors witnesses linkedness at its shared coordinates. On an earlier window
we can decide these colors on a nonzero event for each assignment. The
countable chain condition there gives two assignments with matching colors
and compatible events. Their remaining supports are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L ι : Type u} [Zero L] {d : Layout I} {E : Engine d L}
variable {v t : Window d} {r : Set I}

/-- Close each linked class upwards to cover every label. -/
private theorem linked_cover {B : Type u} [CompleteBooleanAlgebra B] {S : Step L B}
    (h : S.Linked) :
    ∃ c : L → ℕ → B, (∀ a, (⨆ n, c a n) = ⊤) ∧
      ∀ a b n, c a n ⊓ c b n ≤ ⨆ l, S.rel l a ⊓ S.rel l b := by
  obtain ⟨d, hd, hp⟩ := h
  let c (a : L) (n : ℕ) := ⨆ b, S.rel b a ⊓ d b n
  refine ⟨c, fun a ↦ top_unique ?_, fun a b n ↦ ?_⟩
  · refine (hd a).ge.trans (iSup_le fun b ↦ ?_)
    rw [inf_iSup_eq]
    exact iSup_le fun n ↦ le_iSup_of_le n (le_iSup_of_le b le_rfl)
  · unfold c
    simp only [iSup_inf_eq]
    simp only [inf_iSup_eq]
    refine iSup_le fun x ↦ iSup_le fun y ↦ ?_
    have hxy := hp x y n
    rw [inf_inf_inf_comm]
    refine (inf_le_inf_left _ hxy).trans ?_
    rw [inf_iSup_eq]
    refine iSup_le fun l ↦ le_iSup_of_le l (le_inf ?_ ?_)
    · exact (le_inf (inf_le_right.trans inf_le_left)
        (inf_le_left.trans inf_le_left)).trans (S.trans l x a)
    · exact (le_inf (inf_le_right.trans inf_le_right)
        (inf_le_left.trans inf_le_right)).trans (S.trans l y b)

/-- In a ccc algebra an uncountable family of nonzero events bearing
countably many colors includes two compatible events of the same color. -/
private theorem pair_of_color {B γ : Type*} [BooleanAlgebra B] [Countable γ]
    (h : BooleanCCC B) (a : Set ι) (ha : ℵ₁ ≤ #a) (w : ι → B) (hw : ∀ i, w i ≠ ⊥)
    (c : ι → γ) :
    ∃ i ∈ a, ∃ j ∈ a, i ≠ j ∧ c i = c j ∧ w i ⊓ w j ≠ ⊥ := by
  by_contra! hh
  have hcount (b : γ) : {i ∈ a | c i = b}.Countable := by
    apply countable_of_injective_of_countable_image (f := w)
    · rintro i ⟨hi, hci⟩ j ⟨hj, hcj⟩ he
      by_contra hne
      exact hw i (by simpa only [← he, inf_idem] using hh i hi j hj hne (hci.trans hcj.symm))
    · apply h
      · rintro _ ⟨i, _, rfl⟩
        exact hw i
      · rintro _ ⟨i, ⟨hi, hci⟩, rfl⟩ _ ⟨j, ⟨hj, hcj⟩, rfl⟩ hne
        exact disjoint_iff.mpr (hh i hi j hj (fun he ↦ hne (congrArg w he)) (hci.trans hcj.symm))
  have hU : (⋃ b : γ, {i ∈ a | c i = b}).Countable := countable_iUnion hcount
  have hc : a.Countable := by
    apply hU.mono
    intro i hi
    simp only [mem_iUnion, mem_ofPred]
    exact ⟨c i, hi, rfl⟩
  exact (aleph_one_le_iff.mp ha).not_ge (le_aleph0_iff_set_countable.mpr hc)

private theorem band_pair (h : ∀ i, (E.atStep i).Linked) (hb : Band v t r)
    (hv : BooleanCCC (E.Val v)) (p : ι → Assignment I L) (a : Set ι)
    (ha : ℵ₁ ≤ #a) (hdis : Separated v t r p a) :
    ∃ i ∈ a, ∃ j ∈ a, i ≠ j ∧ ∃ z, E.Le t z (p i) ∧ E.Le t z (p j) := by
  classical
  choose c hc hp using fun i ↦ linked_cover (h i)
  let _ := hb.finite.fintype
  let F (j : ι) (i : r) (n : ℕ) := E.emb (hb.before i i.property) (c i (p j i) n)
  have hF (j : ι) (i : r) : (⨆ n, F j i n) = ⊤ := by
    unfold F
    rw [← map_iSup, hc, map_top]
  choose w hw hwp color hcolor using fun j ↦
    choose_finite Finset.univ (E.basic v (p j)) (E.basic_ne_bot _ _) (F j)
      (fun i _ ↦ le_top.trans (hF j i).ge)
  obtain ⟨j, hj, k, hk, hjk, he, hne⟩ := pair_of_color hv a ha w hw color
  have hh : E.basic v (p j) ⊓ (w j ⊓ w k) ≠ ⊥ := by
    rw [inf_eq_right.mpr (inf_le_left.trans (hwp j))]
    exact hne
  obtain ⟨y, hyj, hy⟩ := basic_refine hh
  have hky := hy.trans (inf_le_right.trans (hwp k))
  obtain ⟨u, huy, huk⟩ := RO.mem_principal_iff.mp (basic_le.mp hky) y le_rfl
  have huj := (Le.trans huy hyj)
  have hu := (Le.basic huy).trans hy
  have hroot (i : I) (hi : i ∈ r) (e : d.before i ≤ v) : E.basic v u ≤ E.emb e
      (⨆ l, (E.atStep i).rel l (p j i) ⊓ (E.atStep i).rel l (p k i)) := by
    have hj' := hcolor j ⟨i, hi⟩ (Finset.mem_univ _)
    rw [he] at hj'
    have hk' := hcolor k ⟨i, hi⟩ (Finset.mem_univ _)
    refine (hu.trans (inf_le_inf hj' hk')).trans ?_
    unfold F
    rw [← map_inf]
    exact OrderHomClass.mono _ (hp _ _ _ _)
  obtain ⟨z, _, hzj, hzk⟩ := merge_outside_le (s := v) (t := v) (v := t) hb.finite
    (fun i hi ↦ ⟨hb.here i hi, hb.outside i hi, hb.outside i hi, hb.before i hi⟩)
    (fun i hi hvi _ hri hji ↦ not_ne_iff.mp (hdis hj hk hjk i hi hvi hri hji))
    (le_sup.mpr ⟨huj, huj⟩) (le_sup.mpr ⟨huk, huk⟩) hroot
  exact ⟨j, hj, k, hk, hjk, z, hzj, hzk⟩

private theorem bottom_ccc (E : Engine d L) : BooleanCCC (E.Val ⊥) := by
  apply RO.ccc_iff.mpr
  intro a ha
  have hs : a.Subsingleton := by
    intro p hp q hq
    by_contra hne
    exact ha hp hq hne ⟨p, le_rfl, le_of_test fun _ hi ↦ False.elim hi⟩
  exact hs.countable

/-- Every window of a matrix schedule satisfies the countable chain
condition when each local step has a dense countable union of linked families. -/
theorem matrix_ccc {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
    {D : Schedule I A R} (E : Engine D.layout L) (h : ∀ i, (E.atStep i).Linked)
    (s : Window D.layout) : BooleanCCC (E.Val s) := by
  refine Schedule.window_induction (D := D) ⊥ (fun t ↦ BooleanCCC (E.Val t)) ?_ s bot_le
  intro t ht ih
  apply RO.ccc_iff.mpr
  intro u hu
  by_contra hn
  have hsize : ℵ₁ ≤ #u :=
    aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hn))
  let p (i : u) : Assignment I L := i.val
  obtain ⟨v, r, a, hv, halt, hb, ha, hdis⟩ :=
    Schedule.peel ht isRegular_aleph_one aleph0_lt_aleph_one hsize p
  have hccc : BooleanCCC (E.Val v) := by
    rcases halt with rfl | he
    · exact bottom_ccc E
    · exact ih v hv he
  obtain ⟨i, _, j, _, hij, z, hzi, hzj⟩ := band_pair h hb hccc p a ha hdis
  exact hu i.property j.property (fun he ↦ hij (Subtype.ext he)) ⟨z, hzi, hzj⟩

end TopologyByExample.Forcing.Preparation.Engine
