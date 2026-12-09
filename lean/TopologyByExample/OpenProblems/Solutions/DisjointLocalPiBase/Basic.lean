/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Basic

/-!
# Disjoint local `π`-bases

A point `x` of a space `X` has a *disjoint local `π`-base* (`HasDisjointLocalPiBase`) if some
local `π`-base at `x` (`TopologyByExample.Sapirovskii.IsLocalPiBase`: nonempty open sets, one
inside every neighbourhood of `x`) consists of pairwise disjoint sets.

* `not_isCellularCompact_compl_singleton`: if `X` is Hausdorff, `p` is not isolated and `p`
  has a disjoint local `π`-base, then `X \ {p}` is not cellular-compact. This is the half of
  Theorem 5.53(f) of V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
  Topology 41 (2023) (statement read; it is credited there to Tkachuk and Wilson, Acta Math.
  Hungarica 159 (2019), which was not read) needed here. The proof is the agents' own.
* `hasDisjointLocalPiBase_of_piNetwork`: in a compact space, let `F i` (`i` in a countable
  well-ordered set `I`) be continuous real functions and let `zSet F i` be the set where
  `F j = 0` for `j ≤ i` and `F j = 1` for `i < j`. If every `zSet F i` is nonempty and every
  neighbourhood of `x` contains one of them, then `x` has a disjoint local `π`-base. This plays
  the role of Proposition 3.1 of H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
  local `π`-bases* (preprint dated July 22, 2025; read in full), which treats `ω`-indexed free
  sequences of closed `G_δ` sets. The route here is the agents' own: the sets `zSet F i` are the
  fibres of `y ↦ (F j y)_j` over the points `e i` of the metrizable cube `I → ℝ`, these points
  form a discrete set, and disjoint balls around them are pulled back
  (`hasDisjointLocalPiBase_of_isolated`).

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.DisjointLocalPiBase

variable {X : Type*} [TopologicalSpace X]

/-- A point `x` has a *disjoint local `π`-base*: a local `π`-base at `x` (a family of nonempty
open sets with a member inside every open neighbourhood of `x`) whose members are pairwise
disjoint. -/
def HasDisjointLocalPiBase (x : X) : Prop :=
  ∃ 𝒰 : Set (Set X), Sapirovskii.IsLocalPiBase x 𝒰 ∧ 𝒰.PairwiseDisjoint id

/-- In a Hausdorff space, no member of a disjoint local `π`-base at a non-isolated point `p`
contains `p`. -/
theorem not_mem_of_hasDisjointLocalPiBase [T2Space X] {p : X} (hp : ¬ IsOpen ({p} : Set X))
    {𝒰 : Set (Set X)} (hU : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) (hdisj : 𝒰.PairwiseDisjoint id)
    (hbase : ∀ W, IsOpen W → p ∈ W → ∃ U ∈ 𝒰, U ⊆ W) {U : Set X} (hU𝒰 : U ∈ 𝒰) : p ∉ U := by
  intro hpU
  apply hp
  have hUp : U = {p} := by
    ext q
    refine ⟨fun hq ↦ ?_, fun hq ↦ (mem_singleton_iff.1 hq) ▸ hpU⟩
    by_contra hqp
    have hpq : p ∈ ({q}ᶜ : Set X) := fun h ↦ hqp (mem_singleton_iff.2 (h.symm))
    obtain ⟨V, hV𝒰, hVW⟩ := hbase (U ∩ {q}ᶜ) ((hU U hU𝒰).1.inter isOpen_compl_singleton)
      ⟨hpU, hpq⟩
    have hVU : V = U := by
      by_contra hne
      obtain ⟨z, hz⟩ := (hU V hV𝒰).2
      exact Set.disjoint_left.1 (hdisj hV𝒰 hU𝒰 hne) hz (hVW hz).1
    exact (hVW (hVU ▸ hq)).2 rfl
  exact hUp ▸ (hU U hU𝒰).1

/-- If `p` is a non-isolated point of a Hausdorff space with a disjoint local `π`-base, then
`X \ {p}` is not cellular-compact (one half of Tkachuk–Wilson's Theorem 5.53(f)). -/
theorem not_isCellularCompact_compl_singleton {X : Type} [TopologicalSpace X] [T2Space X]
    {p : X} (hp : ¬ IsOpen ({p} : Set X)) (h : HasDisjointLocalPiBase p) :
    ¬ OpenProblems.QagtPartQ3.IsCellularCompact ({p}ᶜ : Set X) := by
  obtain ⟨𝒰, ⟨hU, hbase⟩, hdisj⟩ := h
  have hnot := fun U (hU𝒰 : U ∈ 𝒰) ↦ not_mem_of_hasDisjointLocalPiBase hp hU hdisj hbase hU𝒰
  let 𝒱 : Set (Set ({p}ᶜ : Set X)) := (fun U ↦ Subtype.val ⁻¹' U) '' 𝒰
  have h𝒱 : ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty := by
    rintro _ ⟨U, hU𝒰, rfl⟩
    refine ⟨(hU U hU𝒰).1.preimage continuous_subtypeVal, ?_⟩
    obtain ⟨z, hz⟩ := (hU U hU𝒰).2
    exact ⟨⟨z, fun h ↦ hnot U hU𝒰 ((mem_singleton_iff.1 h) ▸ hz)⟩, hz⟩
  have h𝒱d : 𝒱.PairwiseDisjoint id := by
    rintro _ ⟨U, hU𝒰, rfl⟩ _ ⟨V, hV𝒰, rfl⟩ hne
    have hUV : U ≠ V := by rintro rfl; exact hne rfl
    exact (hdisj hU𝒰 hV𝒰 hUV).preimage _
  intro hcc
  obtain ⟨K, hK, hKmeets⟩ := hcc 𝒱 h𝒱 h𝒱d
  have hK' : IsCompact (Subtype.val '' K) := hK.image continuous_subtypeVal
  obtain ⟨U, hU𝒰, hUsub⟩ := hbase _ hK'.isClosed.isOpen_compl
    (by rintro ⟨y, _, hy⟩; exact y.property hy)
  obtain ⟨y, hyK, hyU⟩ := hKmeets _ ⟨U, hU𝒰, rfl⟩
  exact hUsub hyU ⟨y, hyK, rfl⟩

/-- Around one fibre `Φ ⁻¹' {c}` of a continuous map to a metric space: a pairwise disjoint
family of nonempty open sets inside `Φ ⁻¹' ball c r` such that every `Φ ⁻¹' ball c δ` contains
a member. Either a small ball pulls back into the fibre, or the pull-backs of shrinking
annuli are used. -/
theorem exists_family_near_fibre {M : Type*} [MetricSpace M] {Φ : X → M} (hΦ : Continuous Φ)
    {c : M} {r : ℝ} (hr : 0 < r) (hne : (Φ ⁻¹' {c}).Nonempty) :
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty ∧ V ⊆ Φ ⁻¹' ball c r) ∧
      𝒱.PairwiseDisjoint id ∧ ∀ δ > 0, ∃ V ∈ 𝒱, V ⊆ Φ ⁻¹' ball c δ := by
  obtain ⟨z, hz⟩ := hne
  have hzc : Φ z = c := hz
  by_cases hA : ∃ t, 0 < t ∧ t ≤ r ∧ Φ ⁻¹' ball c t ⊆ Φ ⁻¹' {c}
  · obtain ⟨t, ht, htr, hsub⟩ := hA
    refine ⟨{Φ ⁻¹' ball c t}, ?_, pairwiseDisjoint_singleton _ _, ?_⟩
    · rintro V rfl
      refine ⟨isOpen_ball.preimage hΦ, ⟨z, ?_⟩, preimage_mono (ball_subset_ball htr)⟩
      simp [mem_ball, hzc, ht]
    · intro δ hδ
      refine ⟨_, rfl, fun y hy ↦ ?_⟩
      have : Φ y = c := hsub hy
      simp [mem_ball, this, hδ]
  push Not at hA
  have hB : ∀ t, 0 < t → t ≤ r → ∃ y, 0 < dist (Φ y) c ∧ dist (Φ y) c < t := by
    intro t ht htr
    obtain ⟨y, hy, hyc⟩ := not_subset.1 (hA t ht htr)
    exact ⟨y, dist_pos.2 hyc, hy⟩
  have : Nonempty X := ⟨z⟩
  choose! pick hpick using hB
  let q : ℕ → X := fun m ↦ Nat.rec (pick (r / 2)) (fun _ y ↦ pick (dist (Φ y) c / 2)) m
  let s : ℕ → ℝ := fun m ↦ dist (Φ (q m)) c
  have hs : ∀ m, 0 < s m ∧ s m < r / 2 ^ (m + 1) := by
    intro m
    induction m with
    | zero =>
      have := hpick (r / 2) (half_pos hr) (half_le_self hr.le)
      simpa [s, q] using this
    | succ m ih =>
      have hle : s m / 2 ≤ r := by
        have : r / 2 ^ (m + 1) ≤ r := div_le_self hr.le (one_le_pow₀ (by norm_num))
        linarith [ih.1]
      have := hpick (s m / 2) (half_pos ih.1) hle
      refine ⟨this.1, this.2.trans_le ?_⟩
      rw [pow_succ]
      have := ih.2
      rw [lt_div_iff₀ (by positivity)] at this
      rw [le_div_iff₀ (by positivity)]
      nlinarith
  have hstep : ∀ m, s (m + 1) < s m / 2 := by
    intro m
    have hle : s m / 2 ≤ r := by
      have : r / 2 ^ (m + 1) ≤ r := div_le_self hr.le (one_le_pow₀ (by norm_num))
      linarith [(hs m).1, (hs m).2]
    exact (hpick (s m / 2) (half_pos (hs m).1) hle).2
  have hanti : StrictAnti s := strictAnti_nat_of_succ_lt fun m ↦ by
    linarith [hstep m, (hs m).1]
  let A : ℕ → Set X := fun m ↦ Φ ⁻¹' (ball c (2 * s m) \ closedBall c (2 * s (m + 1)))
  refine ⟨range A, ?_, ?_, ?_⟩
  · rintro _ ⟨m, rfl⟩
    refine ⟨(isOpen_ball.sdiff isClosed_closedBall).preimage hΦ, ⟨q m, ?_⟩, ?_⟩
    · simp only [A, mem_preimage, mem_sdiff, mem_ball, mem_closedBall, not_le]
      exact ⟨by linarith [(hs m).1], by linarith [hstep m]⟩
    · intro y hy
      simp only [A, mem_preimage, mem_sdiff, mem_ball] at hy ⊢
      have h2 : 2 * s m ≤ r := by
        have h := (hs m).2
        have : r / 2 ^ (m + 1) ≤ r / 2 :=
          div_le_div_of_nonneg_left hr.le (by norm_num) (by
            calc (2 : ℝ) = 2 ^ 1 := by norm_num
              _ ≤ 2 ^ (m + 1) := pow_le_pow_right₀ (by norm_num) (by omega))
        linarith
      linarith [hy.1]
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : m ≠ n := by rintro rfl; exact hne rfl
    refine Set.disjoint_left.2 fun y hym hyn ↦ ?_
    replace hym : dist (Φ y) c < 2 * s m ∧ 2 * s (m + 1) < dist (Φ y) c := by
      simpa [A] using hym
    replace hyn : dist (Φ y) c < 2 * s n ∧ 2 * s (n + 1) < dist (Φ y) c := by
      simpa [A] using hyn
    rcases lt_or_gt_of_ne hmn with h | h
    · have : s n ≤ s (m + 1) := hanti.antitone (show m + 1 ≤ n by omega)
      linarith [hym.2, hyn.1]
    · have : s m ≤ s (n + 1) := hanti.antitone (show n + 1 ≤ m by omega)
      linarith [hym.1, hyn.2]
  · intro δ hδ
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (div_pos hδ hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨A m, mem_range_self m, fun y hy ↦ ?_⟩
    simp only [A, mem_preimage, mem_sdiff, mem_ball] at hy ⊢
    have h1 := (hs m).2
    have h2 : 2 * (r / 2 ^ (m + 1)) = r * (1 / 2) ^ m := by
      rw [one_div_pow, pow_succ]; field_simp
    have h3 : r * (1 / 2) ^ m < δ := by
      rwa [lt_div_iff₀ hr, mul_comm] at hm
    linarith [hy.1]

/-- Pulling back disjoint balls: if `Φ : X → M` is continuous on a compact space, the points
`e i` are isolated from each other, every fibre `Φ ⁻¹' {e i}` is nonempty, and every
neighbourhood of `x` contains one of these fibres, then `x` has a disjoint local `π`-base. -/
theorem hasDisjointLocalPiBase_of_isolated [CompactSpace X] {M : Type*} [MetricSpace M]
    {I : Type*} {Φ : X → M} (hΦ : Continuous Φ) (e : I → M)
    (hiso : ∀ i, ∃ ε > 0, ∀ j, j ≠ i → ε ≤ dist (e j) (e i))
    (hne : ∀ i, (Φ ⁻¹' {e i}).Nonempty) {x : X}
    (hnet : ∀ W, IsOpen W → x ∈ W → ∃ i, Φ ⁻¹' {e i} ⊆ W) : HasDisjointLocalPiBase x := by
  choose ε hε hεd using hiso
  have hfam := fun i ↦ exists_family_near_fibre hΦ (half_pos (hε i)) (hne i)
  choose 𝒱 h𝒱 h𝒱d h𝒱c using hfam
  refine ⟨⋃ i, 𝒱 i, ⟨?_, ?_⟩, ?_⟩
  · intro U hU
    obtain ⟨i, hU⟩ := mem_iUnion.1 hU
    exact ⟨(h𝒱 i U hU).1, (h𝒱 i U hU).2.1⟩
  · intro W hW hxW
    obtain ⟨i, hi⟩ := hnet W hW hxW
    have hK : IsCompact (Φ '' Wᶜ) := hW.isClosed_compl.isCompact.image hΦ
    have hc : e i ∉ Φ '' Wᶜ := by
      rintro ⟨y, hy, hye⟩
      exact hy (hi hye)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl (e i) hc
    obtain ⟨V, hV, hVsub⟩ := h𝒱c i δ hδ
    refine ⟨V, mem_iUnion.2 ⟨i, hV⟩, fun y hy ↦ ?_⟩
    by_contra hyW
    exact hball (hVsub hy) ⟨y, hyW, rfl⟩
  · intro U hU V hV hUV
    obtain ⟨i, hU⟩ := mem_iUnion.1 hU
    obtain ⟨j, hV⟩ := mem_iUnion.1 hV
    by_cases hij : i = j
    · subst hij
      exact h𝒱d i hU hV hUV
    · refine Set.disjoint_left.2 fun z hzU hzV ↦ ?_
      have h1 := (h𝒱 i U hU).2.2 hzU
      have h2 := (h𝒱 j V hV).2.2 hzV
      have h3 := hεd i j (Ne.symm hij)
      have h4 := hεd j i hij
      simp only [mem_preimage, mem_ball] at h1 h2
      have h5 := dist_triangle (e j) (Φ z) (e i)
      linarith [dist_comm (e i) (e j), dist_comm (e j) (Φ z)]

/-- The set where `F j = 0` for `j ≤ i` and `F j = 1` for `i < j`. -/
def zSet {I : Type*} [LinearOrder I] (F : I → X → ℝ) (i : I) : Set X :=
  {y | ∀ j, (j ≤ i → F j y = 0) ∧ (i < j → F j y = 1)}

/-- In a compact space, if the sets `zSet F i` (for a countable well-ordered index set and
continuous `F j`) are nonempty and form a local `π`-network at `x`, then `x` has a disjoint
local `π`-base. -/
theorem hasDisjointLocalPiBase_of_piNetwork [CompactSpace X] {I : Type*} [LinearOrder I]
    [WellFoundedLT I] [Countable I] (F : I → X → ℝ) (hF : ∀ i, Continuous (F i)) {x : X}
    (hne : ∀ i, (zSet F i).Nonempty) (hnet : ∀ W, IsOpen W → x ∈ W → ∃ i, zSet F i ⊆ W) :
    HasDisjointLocalPiBase x := by
  let _ : MetricSpace (I → ℝ) := TopologicalSpace.metrizableSpaceMetric (I → ℝ)
  let Φ : X → I → ℝ := fun y j ↦ F j y
  have hΦ : Continuous Φ := continuous_pi hF
  let e : I → I → ℝ := fun i j ↦ if j ≤ i then 0 else 1
  have hz : ∀ i, zSet F i = Φ ⁻¹' {e i} := by
    intro i
    ext y
    simp only [zSet, mem_ofPred_eq, mem_preimage, mem_singleton_iff, funext_iff, Φ, e]
    refine forall_congr' fun j ↦ ?_
    by_cases hj : j ≤ i
    · simp [hj, not_lt.2 hj]
    · simp [hj, not_le.1 hj]
  refine hasDisjointLocalPiBase_of_isolated hΦ e (fun i ↦ ?_) (fun i ↦ hz i ▸ hne i)
    (fun W hW hxW ↦ by simpa [hz] using hnet W hW hxW)
  -- an open set around `e i` containing no other `e j`
  obtain ⟨N, hNo, hiN, hN⟩ : ∃ N : Set (I → ℝ), IsOpen N ∧ e i ∈ N ∧
      ∀ j, e j ∈ N → j = i := by
    have h0 : IsOpen {v : I → ℝ | v i < 1 / 2} := isOpen_lt (continuous_apply i)
      continuous_const
    by_cases hk : ∃ k, i < k
    · obtain ⟨k, hik, hkmin⟩ := WellFounded.has_min wellFounded_lt {k | i < k} hk
      refine ⟨{v | v i < 1 / 2} ∩ {v | 1 / 2 < v k},
        h0.inter (isOpen_lt continuous_const (continuous_apply k)), ?_, ?_⟩
      · simp [e, not_le.2 hik]; norm_num
      · intro j hj
        simp only [mem_inter_iff, mem_ofPred_eq, e] at hj
        rcases lt_trichotomy j i with h | h | h
        · rw [ite_eq_right (not_le.2 h)] at hj; norm_num at hj
        · exact h
        · have hkj : k ≤ j := not_lt.1 (hkmin j h)
          rw [ite_eq_left hkj] at hj; norm_num at hj
    · push Not at hk
      refine ⟨{v | v i < 1 / 2}, h0, by simp [e], fun j hj ↦ ?_⟩
      simp only [mem_ofPred_eq, e] at hj
      rcases lt_or_ge j i with h | h
      · rw [ite_eq_right (not_le.2 h)] at hj; norm_num at hj
      · exact le_antisymm (hk j) h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hNo (e i) hiN
  refine ⟨ε, hε, fun j hji ↦ ?_⟩
  by_contra hlt
  exact hji (hN j (hball (mem_ball.2 (not_le.1 hlt))))

end TopologyByExample.DisjointLocalPiBase
