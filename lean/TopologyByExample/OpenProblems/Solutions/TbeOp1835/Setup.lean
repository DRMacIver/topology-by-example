/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.Sequences

/-!
# Point-set preliminaries for a non-Baire Wijsman hyperspace

* A space which is not Baire has a nonempty open set covered by countably many closed sets with
  empty interior (`exists_meagre_open`); such an open set has at least two points
  (`exists_ne_of_meagre`), and the closure of such an open set is not compact
  (`not_isCompact_closure`), as compact Hausdorff spaces are Baire.
* In a metric space, a closed set which is not compact contains an injective sequence with no
  accumulation point (`exists_discrete_seq`), and each of its points has a ball containing no
  other point of the sequence (`exists_isolating_radius`).
* The functions `cap F` (a truncated distance to `F`) and `bump q r b` (a peak of height `1` at
  `q`, equal to `-b` off the ball `B(q, r)`), used to build a new compatible metric.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Metric Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1835

variable {X : Type*}

section Top

variable [TopologicalSpace X]

/-- A space which is not Baire contains a nonempty open set covered by countably many closed sets
with empty interior. -/
theorem exists_meagre_open (h : ¬ BaireSpace X) :
    ∃ M : Set X, IsOpen M ∧ M.Nonempty ∧ ∃ H : ℕ → Set X, (∀ n, IsClosed (H n)) ∧
      (∀ n, interior (H n) = ∅) ∧ M ⊆ ⋃ n, H n := by
  by_contra hc
  refine h ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro M hM hMne
  by_contra hempty
  refine hc ⟨M, hM, hMne, fun n => (f n)ᶜ, fun n => (hfo n).isClosed_compl,
    fun n => interior_eq_empty_iff_dense_compl.2 (by rw [compl_compl]; exact hfd n), ?_⟩
  intro x hx
  by_contra hx'
  simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hx'
  exact hempty ⟨x, hx, mem_iInter.2 hx'⟩

/-- An open set covered by countably many sets with empty interior is not a singleton. -/
theorem exists_ne_of_meagre {M : Set X} (hM : IsOpen M) {H : ℕ → Set X}
    (hH : ∀ n, interior (H n) = ∅) (hMH : M ⊆ ⋃ n, H n) {u : X} (hu : u ∈ M) :
    ∃ v ∈ M, v ≠ u := by
  by_contra hc
  push Not at hc
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hMH hu)
  have hMu : M ⊆ H n := fun y hy => (hc y hy) ▸ hn
  have := interior_mono hMu
  rw [hH n, hM.interior_eq] at this
  exact this hu

/-- The closure of a nonempty open set covered by countably many closed sets with empty interior
is not compact. -/
theorem not_isCompact_closure [T2Space X] {W : Set X} (hW : IsOpen W) (hWne : W.Nonempty)
    {H : ℕ → Set X} (hHc : ∀ n, IsClosed (H n)) (hH : ∀ n, interior (H n) = ∅)
    (hWH : W ⊆ ⋃ n, H n) : ¬ IsCompact (closure W) := by
  intro hK
  have : CompactSpace (closure W) := isCompact_iff_compactSpace.1 hK
  let f : ℕ → Set (closure W) := fun n => ((↑) ⁻¹' H n)ᶜ
  have hfo : ∀ n, IsOpen (f n) := fun n =>
    ((hHc n).preimage continuous_subtypeVal).isOpen_compl
  have hfd : ∀ n, Dense (f n) := by
    intro n
    rw [dense_iff_inter_open]
    rintro G hG ⟨y, hy⟩
    obtain ⟨G', hG', rfl⟩ := isOpen_induced_iff.1 hG
    obtain ⟨w, hwG, hwW⟩ := mem_closure_iff.1 y.property G' hG' hy
    have hnot : ¬ G' ∩ W ⊆ H n := by
      intro hsub
      have := interior_mono hsub
      rw [hH n, (hG'.inter hW).interior_eq] at this
      exact this ⟨hwG, hwW⟩
    obtain ⟨z, hz, hzH⟩ := not_subset.1 hnot
    exact ⟨⟨z, subset_closure hz.2⟩, hz.1, hzH⟩
  have hd := dense_iInter_of_isOpen_nat hfo hfd
  obtain ⟨w, hw⟩ := hWne
  have hWo : IsOpen (((↑) : closure W → X) ⁻¹' W) := hW.preimage continuous_subtypeVal
  obtain ⟨z, hzW, hz⟩ := hd.inter_open_nonempty _ hWo ⟨⟨w, subset_closure hw⟩, hw⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hWH hzW)
  exact mem_iInter.1 hz n hn

end Top

section Metric

variable [MetricSpace X]

/-- A closed set which is not compact in a metric space contains an injective sequence with no
accumulation point: every ball contains only finitely many of its terms. -/
theorem exists_discrete_seq {K : Set X} (hKc : IsClosed K) (hK : ¬ IsCompact K) :
    ∃ q : ℕ → X, Function.Injective q ∧ (∀ j, q j ∈ K) ∧
      ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite := by
  rw [isCompact_iff_isSeqCompact, IsSeqCompact] at hK
  push Not at hK
  obtain ⟨x, hxK, hx⟩ := hK
  have hloc : ∀ a : X, ∃ δ > 0, {j | x j ∈ ball a δ}.Finite := by
    intro a
    by_cases ha : a ∈ K
    · have hnc : ¬ MapClusterPt a atTop x := fun hc => by
        obtain ⟨φ, hφ, ht⟩ := hc.tendsto_subseq
        exact hx a ha φ hφ ht
      rw [mapClusterPt_iff_frequently] at hnc
      push Not at hnc
      obtain ⟨s, hs, hev⟩ := hnc
      obtain ⟨δ, hδ, hδs⟩ := Metric.mem_nhds_iff.1 hs
      refine ⟨δ, hδ, ?_⟩
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      refine (finite_lt_nat N).subset fun j hj => ?_
      by_contra hjN
      exact hN j (not_lt.1 hjN) (hδs hj)
    · obtain ⟨δ, hδ, hδK⟩ := Metric.isOpen_iff.1 hKc.isOpen_compl a ha
      refine ⟨δ, hδ, finite_empty.subset fun j hj => hδK hj (hxK j)⟩
  have hinf : (range x).Infinite := by
    intro hfin
    have : Finite (range x) := hfin.to_subtype
    obtain ⟨⟨y, _⟩, hy⟩ := Finite.exists_infinite_fiber (rangeFactorization x)
    obtain ⟨δ, hδ, hfin'⟩ := hloc y
    refine (Set.infinite_coe_iff.1 hy).mono ?_ hfin'
    intro j hj
    have hj' : x j = y := congrArg Subtype.val hj
    simp [hj', hδ]
  let e := hinf.natEmbedding
  refine ⟨fun j => (e j : X), fun i j h => e.injective (Subtype.ext h), fun j => ?_, fun a => ?_⟩
  · obtain ⟨i, hi⟩ := (e j).property
    change (e j : X) ∈ K
    rw [← hi]
    exact hxK i
  · obtain ⟨δ, hδ, hfin⟩ := hloc a
    refine ⟨δ, hδ, ((hfin.image x).preimage
      (fun i _ j _ h => e.injective (Subtype.ext h))).subset fun j hj => ?_⟩
    obtain ⟨i, hi⟩ := (e j).property
    exact ⟨i, by simpa [hi] using hj, hi⟩

/-- A point of an injective sequence with no accumulation point has a ball containing no other
term of the sequence. -/
theorem exists_isolating_radius {q : ℕ → X} (hq : Function.Injective q)
    (hloc : ∀ a : X, ∃ δ > 0, {j | q j ∈ ball a δ}.Finite) (j : ℕ) :
    ∃ ε > 0, ∀ i, q i ∈ ball (q j) ε → i = j := by
  obtain ⟨δ, hδ, hfin⟩ := hloc (q j)
  let G := q '' ({i | q i ∈ ball (q j) δ} \ {j})
  have hG : IsClosed G := ((hfin.sdiff).image q).isClosed
  have hqG : q j ∉ G := by
    rintro ⟨i, ⟨_, hij⟩, hqi⟩
    exact hij (hq hqi)
  obtain ⟨ε, hε, hεG⟩ := Metric.isOpen_iff.1 hG.isOpen_compl (q j) hqG
  refine ⟨min δ ε, lt_min hδ hε, fun i hi => ?_⟩
  by_contra hij
  exact hεG (ball_subset_ball (min_le_right _ _) hi)
    ⟨i, ⟨ball_subset_ball (min_le_left _ _) hi, hij⟩, rfl⟩

open scoped Classical in
/-- The distance to `F` truncated at `1 / 4`, or the constant `1 / 4` when `F` is empty. -/
noncomputable def cap (F : Set X) (x : X) : ℝ :=
  if F = ∅ then 1 / 4 else min (1 / 4) (infDist x F)

/-- The function `cap F` is nonnegative. -/
theorem cap_nonneg (F : Set X) (x : X) : 0 ≤ cap F x := by
  unfold cap
  split_ifs
  · norm_num
  · exact le_min (by norm_num) infDist_nonneg

/-- The function `cap F` is at most `1 / 4`. -/
theorem cap_le (F : Set X) (x : X) : cap F x ≤ 1 / 4 := by
  unfold cap
  split_ifs
  · exact le_rfl
  · exact min_le_left _ _

/-- The function `cap F` vanishes on `F`. -/
theorem cap_eq_zero {F : Set X} {x : X} (hx : x ∈ F) : cap F x = 0 := by
  have hF : F ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x, hx⟩
  simp [cap, hF, infDist_zero_of_mem hx]

/-- The function `cap F` is positive off a closed set `F`. -/
theorem cap_pos {F : Set X} (hF : IsClosed F) {x : X} (hx : x ∉ F) : 0 < cap F x := by
  unfold cap
  split_ifs with h
  · norm_num
  · exact lt_min (by norm_num) ((hF.notMem_iff_infDist_pos (Set.ne_empty_iff_nonempty.1 h)).1 hx)

/-- The function `cap F` is `1`-Lipschitz. -/
theorem dist_cap_le (F : Set X) (x y : X) : dist (cap F x) (cap F y) ≤ dist x y := by
  have hL : LipschitzWith 1 (cap F) := by
    unfold cap
    split_ifs
    · exact (LipschitzWith.const _).weaken (by norm_num)
    · exact (lipschitz_infDist_pt F).const_min _
  simpa using hL.dist_le_mul x y

/-- The function `cap F` is continuous. -/
theorem continuous_cap (F : Set X) : Continuous (cap F) :=
  continuous_iff_continuousAt.2 fun x =>
    Metric.tendsto_nhds.2 fun ε hε => Metric.eventually_nhds_iff.2
      ⟨ε, hε, fun y hy => (dist_cap_le F y x).trans_lt hy⟩

/-- A peak of height `1` at `q`, equal to `-b` outside the ball `B(q, r)` when `0 ≤ b ≤ 1 / 4`. -/
noncomputable def bump (q : X) (r : ℝ) (b : X → ℝ) (x : X) : ℝ :=
  max (1 - 5 / 4 / r * dist x q) (- b x)

/-- Outside the ball `B(q, r)`, `bump q r b` equals `-b` when `b ≤ 1 / 4`. -/
theorem bump_eq_of_le {q : X} {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb : b x ≤ 1 / 4)
    (h : r ≤ dist x q) : bump q r b x = - b x := by
  unfold bump
  refine max_eq_right ?_
  have : 5 / 4 ≤ 5 / 4 / r * dist x q := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hr]
    nlinarith
  linarith

/-- The function `bump q r b` takes the value `1` at `q` when `b q ≥ 0`. -/
theorem bump_self (q : X) (r : ℝ) {b : X → ℝ} (hb : 0 ≤ b q) : bump q r b q = 1 := by
  unfold bump
  rw [dist_self, mul_zero, sub_zero]
  exact max_eq_left (by linarith)

/-- The function `bump q r b` takes values in `[-1/4, 1]` when `0 ≤ b ≤ 1 / 4`. -/
theorem bump_mem (q : X) {r : ℝ} (hr : 0 < r) {b : X → ℝ} {x : X} (hb₀ : 0 ≤ b x)
    (hb₁ : b x ≤ 1 / 4) : - (1 / 4) ≤ bump q r b x ∧ bump q r b x ≤ 1 := by
  unfold bump
  refine ⟨le_max_of_le_right (by linarith), max_le ?_ (by linarith)⟩
  have : 0 ≤ 5 / 4 / r * dist x q := by positivity
  linarith

/-- The function `bump q r b` is continuous when `b` is. -/
theorem continuous_bump (q : X) (r : ℝ) {b : X → ℝ} (hb : Continuous b) :
    Continuous (bump q r b) :=
  (continuous_const.sub (continuous_const.mul (continuous_id.dist continuous_const))).max hb.neg

end Metric

end TopologyByExample.OpenProblems.Solutions.TbeOp1835
