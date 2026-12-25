/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Compactness.Compact
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Tactic.Linarith

/-!
# Orbits of maps of finite trees with finitely many periodic points

Let `f` be a continuous self-map of a compact Hausdorff space which is covered, up to one point, by
finitely many arcs `γ i` with height functions `h i`, all but finitely many fibres of which are
points. If `f` has only finitely many periodic points, then every orbit of `f^[N]`, where `N` is a
common period, converges to a periodic point (`exists_tendsto_orbit`).

The reason is that in an interval of an arc without periodic points all returns go in the same
direction, so that an orbit accumulates at no more than one point of the interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TreeMaps

variable {X : Type} [TopologicalSpace X] {f : X → X}

/-- In an interval without periodic points, all points move to the same side. -/
public theorem moves_same_side (hf : Continuous f) {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h)
    (hγ : Continuous γ) {S : Set ℝ} (hS : IsPreconnected S)
    (hfib : ∀ s ∈ S, ∀ w, h w = s → w = γ s) (hper : ∀ s ∈ S, ∀ n, 0 < n → f^[n] (γ s) ≠ γ s)
    {n : ℕ} (hn : 0 < n) {s t : ℝ} (hs : s ∈ S) (ht : t ∈ S) (h1 : s < h (f^[n] (γ s))) :
    t < h (f^[n] (γ t)) := by
  by_contra h2
  obtain ⟨u, hu, hu2⟩ := hS.intermediate_value₂ ht hs
    ((hh.comp ((hf.iterate n).comp hγ)).continuousOn) continuousOn_id (not_lt.1 h2) h1.le
  exact hper u hu n hn (hfib u hu _ hu2)

/-- If a point moves up inside the interval in `m` steps, all points move up in `k * m` steps. -/
theorem moves_up_mul (hf : Continuous f) {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h)
    (hγ : Continuous γ) {S : Set ℝ} (hS : IsPreconnected S)
    (hfib : ∀ s ∈ S, ∀ w, h w = s → w = γ s) (hper : ∀ s ∈ S, ∀ n, 0 < n → f^[n] (γ s) ≠ γ s)
    {m : ℕ} (hm : 0 < m) {s t : ℝ} (hs : s ∈ S) (ht : t ∈ S) (hst : s < t)
    (h1 : f^[m] (γ s) = γ t) (hhγ : h (γ t) = t) (k : ℕ) :
    ∀ u ∈ S, u < h (f^[(k + 1) * m] (γ u)) := by
  induction k with
  | zero =>
    intro u hu
    rw [zero_add, one_mul]
    exact moves_same_side hf hh hγ hS hfib hper hm hs hu (by rwa [h1, hhγ])
  | succ k ih =>
    intro u hu
    refine moves_same_side hf hh hγ hS hfib hper (Nat.mul_pos k.succ.succ_pos hm) hs hu ?_
    rw [Nat.succ_mul, Function.iterate_add_apply, h1]
    exact hst.trans (ih t ht)

/-- Returns in both directions are impossible. -/
theorem not_up_down (hf : Continuous f) {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h)
    (hγ : Continuous γ) {S : Set ℝ} (hS : IsPreconnected S)
    (hfib : ∀ s ∈ S, ∀ w, h w = s → w = γ s) (hper : ∀ s ∈ S, ∀ n, 0 < n → f^[n] (γ s) ≠ γ s)
    (hhγ : ∀ s ∈ S, h (γ s) = s) {m n : ℕ} (hm : 0 < m) (hn : 0 < n) {s t s' t' : ℝ}
    (hs : s ∈ S) (ht : t ∈ S) (hs' : s' ∈ S) (ht' : t' ∈ S) (hst : s < t) (hst' : t' < s')
    (h1 : f^[m] (γ s) = γ t) (h2 : f^[n] (γ s') = γ t') : False := by
  have h3 := moves_up_mul hf hh hγ hS hfib hper hm hs ht hst h1 (hhγ t ht) (n - 1) s hs
  have hh' : Continuous fun x ↦ -h x := hh.neg
  have hγ' : Continuous fun r : ℝ ↦ γ (-r) := hγ.comp continuous_neg
  have hS' : IsPreconnected (Neg.neg '' S) := hS.image _ continuous_neg.continuousOn
  have h4 := moves_up_mul (h := fun x ↦ -h x) (γ := fun r ↦ γ (-r)) hf hh' hγ' hS'
    (by
      rintro _ ⟨r, hr, rfl⟩ w hw
      rw [neg_neg]
      exact hfib r hr w (neg_injective hw))
    (by
      rintro _ ⟨r, hr, rfl⟩ k hk
      rw [neg_neg]
      exact hper r hr k hk) hn ⟨s', hs', rfl⟩ ⟨t', ht', rfl⟩ (neg_lt_neg hst')
    (by rw [neg_neg, neg_neg]; exact h2) (by rw [neg_neg, hhγ t' ht']) (m - 1) (-s) ⟨s, hs, rfl⟩
  rw [Nat.sub_add_cancel hn] at h3
  rw [Nat.sub_add_cancel hm, neg_neg, mul_comm m n] at h4
  linarith

/-- An orbit accumulates at only finitely many points of an arc. -/
theorem finite_cluster_arc (hf : Continuous f) {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h)
    (hγ : Continuous γ) {C : Set ℝ} (hC : C.Finite) (h0 : 0 ∈ C) (h1 : 1 ∈ C)
    (hhγ : ∀ s ∈ Icc (0 : ℝ) 1, h (γ s) = s)
    (hfib : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ C → ∀ w, h w = s → w = γ s)
    (hper : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ C → ∀ n, 0 < n → f^[n] (γ s) ≠ γ s) (x : X) :
    {s | s ∈ Icc (0 : ℝ) 1 ∧ s ∉ C ∧ MapClusterPt (γ s) atTop fun n ↦ f^[n] x}.Finite := by
  have key : ∀ s t, s < t → s ∈ Icc (0 : ℝ) 1 → t ∈ Icc (0 : ℝ) 1 → s ∉ C → t ∉ C →
      (MapClusterPt (γ s) atTop fun n ↦ f^[n] x) → (MapClusterPt (γ t) atTop fun n ↦ f^[n] x) →
      C ∩ Iio s ≠ C ∩ Iio t := by
    intro s t hst hs ht hsC htC hsc htc hEq
    have hno : ∀ c ∈ C, s ≤ c → c ≤ t → False := by
      intro c hc h2 h3
      have h4 : c ∈ C ∩ Iio t := ⟨hc, lt_of_le_of_ne h3 fun h ↦ htC (h ▸ hc)⟩
      rw [← hEq] at h4
      exact absurd h4.2 (not_lt.2 h2)
    obtain ⟨e₁, he₁, hb₁⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl s hsC
    obtain ⟨e₂, he₂, hb₂⟩ := Metric.isOpen_iff.1 hC.isClosed.isOpen_compl t htC
    obtain ⟨e, he, hee₁, hee₂, hest⟩ : ∃ e > 0, e ≤ e₁ ∧ e ≤ e₂ ∧ 2 * e ≤ t - s := by
      refine ⟨min (min e₁ e₂) ((t - s) / 2), lt_min (lt_min he₁ he₂) (by linarith),
        (min_le_left _ _).trans (min_le_left _ _), (min_le_left _ _).trans (min_le_right _ _), ?_⟩
      linarith [min_le_right (min e₁ e₂) ((t - s) / 2)]
    let S : Set ℝ := Ioo (s - e) (t + e)
    have hSC : ∀ r ∈ S, r ∉ C := by
      intro r hr hrC
      rcases lt_or_ge r s with h2 | h2
      · refine hb₁ (Metric.mem_ball.2 ?_) hrC
        rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hr.1]
      rcases le_or_gt r t with h3 | h3
      · exact hno r hrC h2 h3
      · refine hb₂ (Metric.mem_ball.2 ?_) hrC
        rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hr.2]
    have hS01 : ∀ r ∈ S, r ∈ Icc (0 : ℝ) 1 := by
      intro r hr
      constructor
      · by_contra h2
        exact hSC 0 ⟨hr.1.trans (not_le.1 h2), by linarith [ht.1]⟩ h0
      · by_contra h2
        exact hSC 1 ⟨by linarith [hs.2], (not_le.1 h2).trans hr.2⟩ h1
    have hvis : ∀ r ∈ Icc (0 : ℝ) 1, (MapClusterPt (γ r) atTop fun n ↦ f^[n] x) → ∀ k,
        ∃ n > k, |h (f^[n] x) - r| < e := by
      intro r hr hrc k
      have h2 : h ⁻¹' Metric.ball r e ∈ 𝓝 (γ r) := by
        refine hh.continuousAt.preimage_mem_nhds ?_
        rw [hhγ r hr]
        exact Metric.ball_mem_nhds r he
      obtain ⟨n, hn, hn2⟩ := (mapClusterPt_iff_frequently.1 hrc _ h2).forall_exists_of_atTop (k + 1)
      exact ⟨n, hn, by simpa [Real.dist_eq] using hn2⟩
    obtain ⟨i, -, hi⟩ := hvis s hs hsc 0
    obtain ⟨j, hj, hj2⟩ := hvis t ht htc i
    obtain ⟨k, hk, hk2⟩ := hvis s hs hsc j
    rw [abs_lt] at hi hj2 hk2
    have hSi : h (f^[i] x) ∈ S := ⟨by linarith, by linarith⟩
    have hSj : h (f^[j] x) ∈ S := ⟨by linarith, by linarith⟩
    have hSk : h (f^[k] x) ∈ S := ⟨by linarith, by linarith⟩
    have hpt : ∀ n, h (f^[n] x) ∈ S → γ (h (f^[n] x)) = f^[n] x := fun n hn ↦
      (hfib _ (hS01 _ hn) (hSC _ hn) _ rfl).symm
    refine not_up_down (S := S) hf hh hγ isPreconnected_Ioo
      (fun r hr ↦ hfib r (hS01 r hr) (hSC r hr)) (fun r hr ↦ hper r (hS01 r hr) (hSC r hr))
      (fun r hr ↦ hhγ r (hS01 r hr)) (Nat.sub_pos_of_lt hj) (Nat.sub_pos_of_lt hk) hSi hSj hSj hSk
      (by linarith) (by linarith) ?_ ?_
    · rw [hpt i hSi, hpt j hSj, ← Function.iterate_add_apply, Nat.sub_add_cancel hj.le]
    · rw [hpt j hSj, hpt k hSk, ← Function.iterate_add_apply, Nat.sub_add_cancel hk.le]
  refine Set.Finite.of_finite_image (f := fun s ↦ C ∩ Iio s)
    (hC.finite_subsets.subset ?_) ?_
  · rintro _ ⟨s, -, rfl⟩
    exact inter_subset_left
  · rintro s ⟨hs, hsC, hsc⟩ t ⟨ht, htC, htc⟩ hEq
    rcases lt_trichotomy s t with h2 | h2 | h2
    · exact absurd hEq (key s t h2 hs ht hsC htC hsc htc)
    · exact h2
    · exact absurd hEq.symm (key t s h2 ht hs htC hsC htc hsc)

/-- The set of cluster points of an orbit is mapped onto itself. -/
theorem exists_cluster_preimage [CompactSpace X] [T2Space X] (hf : Continuous f) {x y : X}
    (hy : MapClusterPt y atTop fun n ↦ f^[n] x) :
    ∃ z, (MapClusterPt z atTop fun n ↦ f^[n] x) ∧ f z = y := by
  obtain ⟨U, hU, hUy⟩ := mapClusterPt_iff_ultrafilter.1 hy
  have hV : Tendsto (fun n : ℕ ↦ n - 1) U atTop := (tendsto_sub_atTop_nat 1).mono_left hU
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds
    (U.map fun n ↦ f^[n - 1] x) (by simp)
  refine ⟨z, mapClusterPt_iff_ultrafilter.2 ⟨U.map fun n ↦ n - 1, hV, hz⟩, ?_⟩
  refine tendsto_nhds_unique (((hf.tendsto z).comp hz).congr' ?_) hUy
  filter_upwards [hU (Ici_mem_atTop 1)] with n hn
  change f (f^[n - 1] x) = f^[n] x
  rw [← Function.iterate_succ_apply' f, Nat.succ_eq_add_one, Nat.sub_add_cancel hn]

theorem cluster_map (hf : Continuous f) {x y : X}
    (hy : MapClusterPt y atTop fun n ↦ f^[n] x) : MapClusterPt (f y) atTop fun n ↦ f^[n] x := by
  obtain ⟨U, hU, hUy⟩ := mapClusterPt_iff_ultrafilter.1 hy
  refine mapClusterPt_iff_ultrafilter.2 ⟨U.map fun n ↦ n + 1,
    (tendsto_add_atTop_nat 1).mono_left hU, ?_⟩
  have h1 : Tendsto (fun n ↦ f^[n + 1] x) U (𝓝 (f y)) :=
    ((hf.tendsto y).comp hUy).congr fun n ↦ (Function.iterate_succ_apply' f n x).symm
  exact h1

/-- If an orbit has finitely many cluster points, they are periodic. -/
theorem cluster_periodic [CompactSpace X] [T2Space X] (hf : Continuous f) {x : X}
    (hfin : {y | MapClusterPt y atTop fun n ↦ f^[n] x}.Finite) {y : X}
    (hy : MapClusterPt y atTop fun n ↦ f^[n] x) : ∃ n, 0 < n ∧ f^[n] y = y := by
  let ω : Set X := {y | MapClusterPt y atTop fun n ↦ f^[n] x}
  have : Finite ω := hfin.to_subtype
  let F : ω → ω := fun z ↦ ⟨f z.val, cluster_map hf z.property⟩
  have hF : Function.Injective F := Finite.injective_iff_surjective.2 fun z ↦ by
    obtain ⟨w, hw, hwz⟩ := exists_cluster_preimage hf z.property
    exact ⟨⟨w, hw⟩, Subtype.ext hwz⟩
  obtain ⟨n, hn, h1⟩ := hF.mem_periodicPts ⟨y, hy⟩
  refine ⟨n, hn, ?_⟩
  have h2 : ∀ (k : ℕ) (z : ω), (F^[k] z).val = f^[k] z.val := by
    intro k
    induction k with
    | zero => exact fun z ↦ rfl
    | succ k ih =>
      exact fun z ↦ by rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply]
  rw [← h2 n ⟨y, hy⟩]
  exact congrArg Subtype.val h1

/-- An orbit with finitely many cluster points, all of them fixed, converges. -/
theorem tendsto_of_cluster_fixed [CompactSpace X] [T2Space X] (hf : Continuous f) {x : X}
    (hfin : {y | MapClusterPt y atTop fun n ↦ f^[n] x}.Finite)
    (hfix : ∀ y, (MapClusterPt y atTop fun n ↦ f^[n] x) → f y = y) :
    ∃ q, f q = q ∧ Tendsto (fun n ↦ f^[n] x) atTop (𝓝 q) := by
  obtain ⟨q, hq⟩ : ∃ q, MapClusterPt q atTop fun n ↦ f^[n] x := by
    obtain ⟨q, -, hq⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
      (u := fun n ↦ f^[n] x) (by simp)
    exact ⟨q, hq⟩
  refine ⟨q, hfix q hq, ?_⟩
  refine isCompact_univ.tendsto_nhds_of_unique_mapClusterPt
    (Eventually.of_forall fun _ ↦ mem_univ _) fun p _ hp ↦ ?_
  by_contra hpq
  -- a neighbourhood of `q` whose closure contains no other cluster point
  have h1 : (({y | MapClusterPt y atTop fun n ↦ f^[n] x} \ {q})ᶜ : Set X) ∈ 𝓝 q :=
    (hfin.sdiff).isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl
  obtain ⟨W, hW, hWc, hW2⟩ := exists_mem_nhds_isClosed_subset h1
  have h2 : ∃ᶠ n in atTop, f^[n] x ∈ interior W ∧ f^[n + 1] x ∉ interior W := by
    refine frequently_atTop.2 fun k ↦ ?_
    obtain ⟨i, hi, hi2⟩ := (mapClusterPt_iff_frequently.1 hq _
      (interior_mem_nhds.2 hW)).forall_exists_of_atTop k
    by_contra hcon
    push Not at hcon
    have h3 : ∀ j, f^[i + j] x ∈ interior W := by
      intro j
      induction j with
      | zero => exact hi2
      | succ j ih => exact hcon (i + j) (by omega) ih
    have h4 : Wᶜ ∈ 𝓝 p := hWc.isOpen_compl.mem_nhds fun h ↦ hW2 h ⟨hp, hpq⟩
    obtain ⟨j, hj, hj2⟩ := (mapClusterPt_iff_frequently.1 hp _ h4).forall_exists_of_atTop i
    refine hj2 (interior_subset ?_)
    have := h3 (j - i)
    rwa [Nat.add_sub_cancel' hj] at this
  have : NeBot (atTop ⊓ 𝓟 {n | f^[n] x ∈ interior W ∧ f^[n + 1] x ∉ interior W}) :=
    frequently_mem_iff_neBot.1 h2
  let U := Ultrafilter.of (atTop ⊓ 𝓟 {n | f^[n] x ∈ interior W ∧ f^[n + 1] x ∉ interior W})
  have hUle := Ultrafilter.of_le (atTop ⊓ 𝓟 {n | f^[n] x ∈ interior W ∧ f^[n + 1] x ∉ interior W})
  have hU : (U : Filter ℕ) ≤ atTop := hUle.trans inf_le_left
  have hUW : ∀ᶠ n in (U : Filter ℕ), f^[n] x ∈ interior W ∧ f^[n + 1] x ∉ interior W :=
    (hUle.trans inf_le_right) (mem_principal_self _)
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map fun n ↦ f^[n] x) (by simp)
  have hzc : MapClusterPt z atTop fun n ↦ f^[n] x := mapClusterPt_iff_ultrafilter.2 ⟨U, hU, hz⟩
  have hzW : z ∈ W := hWc.mem_of_tendsto hz (hUW.mono fun n hn ↦ interior_subset hn.1)
  have hzq : z = q := by
    by_contra h
    exact hW2 hzW ⟨hzc, h⟩
  have h5 : Tendsto (fun n ↦ f^[n + 1] x) U (𝓝 q) := by
    have := (hf.tendsto z).comp hz
    rw [hfix z hzc, hzq] at this
    exact this.congr fun n ↦ (Function.iterate_succ_apply' f n x).symm
  obtain ⟨n, hn, hn2⟩ := (hUW.and (h5 (interior_mem_nhds.2 hW))).exists
  exact hn.2 hn2

/-- Every orbit of a common power fixing the periodic points converges to one of them. -/
public theorem exists_tendsto_orbit [CompactSpace X] [T2Space X] (hf : Continuous f) {u : X}
    {ι : Type} [Finite ι] {h : ι → X → ℝ} {γ : ι → ℝ → X} {B : ι → Set ℝ}
    (hh : ∀ i, Continuous (h i)) (hγ : ∀ i, Continuous (γ i)) (hB : ∀ i, (B i).Finite)
    (h01 : ∀ i, 0 ∈ B i ∧ 1 ∈ B i) (hhγ : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, h i (γ i s) = s)
    (hfib : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, s ∉ B i → ∀ w, h i w = s → w = γ i s)
    (hcov : ∀ x, x ≠ u → ∃ i, ∃ s ∈ Icc (0 : ℝ) 1, x = γ i s)
    (hP : {x | ∃ n, 0 < n ∧ f^[n] x = x}.Finite) {N : ℕ}
    (hN : ∀ x, (∃ n, 0 < n ∧ f^[n] x = x) → f^[N] x = x) (hN0 : 0 < N) (x : X) :
    ∃ q, f^[N] q = q ∧ Tendsto (fun n ↦ f^[N]^[n] x) atTop (𝓝 q) := by
  have hg : Continuous f^[N] := hf.iterate N
  let C : ι → Set ℝ := fun i ↦ B i ∪ {s | s ∈ Icc (0 : ℝ) 1 ∧ ∃ n, 0 < n ∧ f^[n] (γ i s) = γ i s}
  have hC : ∀ i, (C i).Finite := by
    refine fun i ↦ (hB i).union (Set.Finite.of_finite_image (f := γ i) (hP.subset ?_) ?_)
    · rintro _ ⟨s, hs, rfl⟩
      exact hs.2
    · intro s hs t ht hst
      rw [← hhγ i s hs.1, ← hhγ i t ht.1, hst]
  have hper : ∀ y n, 0 < n → f^[N]^[n] y = y → ∃ m, 0 < m ∧ f^[m] y = y := by
    intro y n hn hy
    exact ⟨N * n, Nat.mul_pos hN0 hn, by rw [Function.iterate_mul]; exact hy⟩
  have hfin : {y | MapClusterPt y atTop fun n ↦ f^[N]^[n] x}.Finite := by
    refine ((finite_singleton u).union (finite_iUnion fun i ↦ ((hC i).image (γ i)).union
      ((finite_cluster_arc hg (hh i) (hγ i) (hC i) (Or.inl (h01 i).1) (Or.inl (h01 i).2) (hhγ i)
        (fun s hs hsC ↦ hfib i s hs fun h ↦ hsC (Or.inl h))
        (fun s hs hsC n hn h ↦ hsC (Or.inr ⟨hs, hper _ n hn h⟩)) x).image (γ i)))).subset ?_
    intro y hy
    by_cases hyu : y = u
    · exact Or.inl hyu
    obtain ⟨i, s, hs, rfl⟩ := hcov y hyu
    refine Or.inr (mem_iUnion.2 ⟨i, ?_⟩)
    by_cases hsC : s ∈ C i
    · exact Or.inl ⟨s, hsC, rfl⟩
    · exact Or.inr ⟨s, ⟨hs, hsC, hy⟩, rfl⟩
  refine tendsto_of_cluster_fixed hg hfin fun y hy ↦ ?_
  obtain ⟨n, hn, h1⟩ := cluster_periodic hg hfin hy
  exact hN y (hper y n hn h1)

end TopologyByExample.OpenProblems.Resolved.TreeMaps
