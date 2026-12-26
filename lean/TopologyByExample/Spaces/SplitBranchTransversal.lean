/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchStep
import all TopologyByExample.Spaces.SplitBranchStep
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Transversals of the cut-zero branches

A countable almost disjoint family of branches can be extended by one branch
meeting all its cut-zero members. Number the earlier branches injectively
and choose one point on each cut-zero member avoiding branches with smaller
numbers. Every old branch meets just finitely many of the selected points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] {S : Set (Branch X)} {K : Set X}

/-- Removing a set which is not positive leaves a positive set. -/
theorem positive_compl (h : ¬Positive S K) : Positive S Kᶜ := by
  classical
  unfold Positive at h
  simp only [not_forall, not_exists, not_and] at h
  obtain ⟨a, ha, s, _, h⟩ := h
  intro b hb t _
  obtain ⟨x, hx, hx', _, hav⟩ := fresh le_rfl (lt_min ha hb) (s ∪ t) ∅
  exact ⟨x, fun e ↦ h x e hx (lt_min_iff.mp hx').1
    (fun B hB ↦ hav B (Finset.mem_union_left _ hB)), hx, (lt_min_iff.mp hx').2,
    fun B hB ↦ hav B (Finset.mem_union_right _ hB)⟩

/-- Inside any positive set choose a cut-zero branch with no lower points. -/
theorem low_branch (hc : S.Countable) (h : Positive S K) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧
      B.cut = 0 ∧ B.support ⊆ K := by
  obtain ⟨s, hs, hs'⟩ := exhaust hc
  let d (i : ℕ) := 1 / (i + 1 : ℝ)
  have hd : Tendsto d atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  choose f hf hlo hhi ha using fun i ↦ h (d i) (by unfold d; positivity) (s i) (hs i)
  have ht : Tendsto (height ∘ f) atTop (𝓝 0) := tendsto_of_tendsto_of_tendsto_of_le_of_le
    tendsto_const_nhds hd (fun i ↦ (hlo i).le) (fun i ↦ (hhi i).le)
  let B : Branch X := {
    lower := ∅
    upper := range f
    cut := 0
    disjoint := (disjoint_empty _).symm
    upper_infinite := infinite_of_tendsto ht fun i ↦ (hlo i).ne'
    countable := countable_empty.union (countable_range _)
    positive := by
      rintro _ (h | ⟨i, rfl⟩)
      · exact h.elim
      exact hlo i
    above := by rintro _ ⟨i, rfl⟩; exact hlo i
    approach := by simpa only [empty_union] using approach_of_tendsto ht }
  have he : B.support = range f := empty_union _
  refine ⟨B, fun C hC ↦ ?_, rfl, he ▸ range_subset_iff.mpr hf⟩
  rw [he]
  exact finite_inter ((hs' C hC).mono fun i hi ↦ ha i C hi)

private theorem low_point {B R : Branch X} {n : ℕ} {f : Branch X → ℕ}
    (had : AlmostDisjoint S) (hr : ∀ C ∈ S, (R.support ∩ C.support).Finite)
    (hf : InjOn f S) (hB : B ∈ S) (ht : B.cut = 0) (hn : f B = n) :
    ∃ x ∈ B.upper, height x < 1 / (n + 1 : ℝ) ∧ x ∉ R.support ∧
      ∀ C ∈ S, f C < n → x ∉ C.support := by
  let D := {C ∈ S | f C < n}
  have hd : D.Finite :=
    (finite_Iio n).of_injOn (f := f) (fun _ hx ↦ hx.2) (hf.mono fun _ hx ↦ hx.1)
  have hd' : (⋃ C ∈ D, B.support ∩ C.support).Finite := hd.biUnion fun C hC ↦
    had hB hC.1 (fun e ↦ hC.2.ne (e ▸ hn))
  have hhi := B.approach (-1) (by rw [ht]; exact neg_lt_zero.mpr zero_lt_one)
    (1 / (n + 1 : ℝ)) (by rw [ht]; positivity)
  obtain ⟨x, hx, hx'⟩ := B.upper_infinite.exists_notMem_finite
    ((hhi.union (hr B hB)).union hd')
  have hxB : x ∈ B.support := .inr hx
  refine ⟨x, hx, ?_, fun h ↦ hx' (.inl (.inr ⟨h, hxB⟩)), fun C hC hlt h ↦
    hx' (.inr (mem_iUnion₂.mpr ⟨C, ⟨hC, hlt⟩, hxB, h⟩))⟩
  exact (show height x ∈ Ioo (-1) (1 / (n + 1 : ℝ)) from
    by_contra fun h ↦ hx' (.inl (.inl ⟨hxB, h⟩))).2

/-- A new branch almost disjoint from the given countable family which
nevertheless meets every cut-zero member of that family. -/
theorem transversal (hc : S.Countable) (had : AlmostDisjoint S) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧
      ∀ C ∈ S, C.cut = 0 → (B.support ∩ C.support).Nonempty := by
  classical
  have hp : Positive S univ := by
    intro b hb s _
    obtain ⟨x, hx, hx', _, ha⟩ := fresh le_rfl hb s ∅
    exact ⟨x, trivial, hx, hx', ha⟩
  obtain ⟨R, hr, ht, _⟩ := low_branch hc hp
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hc
  let D := {B ∈ S | B.cut = 0}
  have hd : D.Countable := hc.mono fun _ h ↦ h.1
  let := hd.to_subtype
  choose x hx hx' hr' ha using fun C : D ↦ low_point had hr hf C.property.1 C.property.2 rfl
  let g (C : D) := f C.val
  have hg : Function.Injective g := fun C E he ↦ Subtype.ext
    (hf C.property.1 E.property.1 he)
  have hpos (C : D) : 0 < height (x C) := C.val.positive _ (.inr (hx C))
  have hlim (a : ℝ) (ha : a < 0) (b : ℝ) (hb : 0 < b) :
      {y ∈ range x | height y ∉ Ioo a b}.Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hb)
    apply (((finite_Iio N).preimage hg.injOn).image x).subset
    rintro _ ⟨⟨C, rfl⟩, he⟩
    exact ⟨C, show g C < N from lt_of_not_ge fun hn ↦
      he ⟨ha.trans (hpos C), (hx' C).trans (hN (g C) hn)⟩, rfl⟩
  let B : Branch X := {
    lower := range x
    upper := R.upper
    cut := 0
    disjoint := by
      apply disjoint_left.mpr
      rintro _ ⟨C, rfl⟩ h
      exact hr' C (.inr h)
    upper_infinite := R.upper_infinite
    countable := (countable_range _).union (R.countable.mono subset_union_right)
    positive := by
      rintro y (⟨C, rfl⟩ | hy)
      · exact hpos C
      exact R.positive y (.inr hy)
    above := fun y hy ↦ R.positive y (.inr hy)
    approach := by
      intro a ha b hb
      have h := R.approach a (ha.trans_eq ht.symm) b (ht.trans_lt hb)
      apply ((hlim a ha b hb).union h).subset
      rintro y ⟨hy | hy, hn⟩
      · exact .inl ⟨hy, hn⟩
      exact .inr ⟨.inr hy, hn⟩ }
  refine ⟨B, fun C hC ↦ ?_, fun C hC h0 ↦ ?_⟩
  · have hf' := ((finite_Iic (f C)).preimage hg.injOn).image x
    apply (hf'.union (hr C hC)).subset
    rintro y ⟨(⟨E, rfl⟩ | hy), he⟩
    · exact .inl ⟨E, show g E ≤ f C from le_of_not_gt fun h ↦ ha E C hC h he, rfl⟩
    exact .inr ⟨.inr hy, he⟩
  let E : D := ⟨C, hC, h0⟩
  exact ⟨x E, .inl (mem_range_self _), .inr (hx E)⟩

end TopologyByExample.SplitBranch
