/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Real
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic

/-!
# Separators with nested subcontinua

Let `E` and `F` be disjoint closed subsets of a compact metrizable space `A`. We construct a closed
set `Z` with the following two properties. If two subcontinua of `Z` meet, one contains the other.
Every neighbourhood of `Z` contains a set `{|u| ≤ ε}`, where `u` is a continuous real function
which is negative on `E` and positive on `F`. So `Z` separates `E` from `F`. The existence of
hereditarily indecomposable separators goes back to R. H. Bing.

We construct a decreasing sequence of sets `{|uₙ| ≤ εₙ}`. Given `u = uₙ` and a function `v`, let
`uₙ₊₁` be a function of `u` and `v` whose zero set is a curve in the shape of the letter `Z`: it
goes up from `v = 0` to `v = 0.8` at `u = -δ`, down to `v = 0.2` at `u = 0`, and up to `v = 1` at
`u = δ`. A connected subset of `{|uₙ₊₁| ≤ εₙ₊₁}` which contains a point with `v = 0` and no point
with `v ≥ 0.7` stays in the first part. A connected subset with a point with `v = 1` and no point
with `v ≤ 0.35` stays in the last part, and so the two sets do not meet. In the limit there is one
such condition for each member `v` of a dense sequence of functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables

/-- A function whose zero set has the shape of the letter `Z`. -/
private noncomputable def bend (δ s t : ℝ) : ℝ :=
  min (s + δ) (min (max (0.8 - t) (s - δ)) (max (max (-s) (s - δ)) (0.2 - t)))

private theorem bend_le (δ s t : ℝ) : bend δ s t ≤ s + δ := min_le_left _ _

private theorem le_bend {δ s t : ℝ} (hδ : 0 < δ) : s - δ ≤ bend δ s t :=
  le_min (by linarith) (le_min (le_max_right _ _) ((le_max_right _ _).trans (le_max_left _ _)))

private theorem lt_bend_of_mid {δ s t r : ℝ} (hs : s = -(δ / 2)) (hr : r < δ / 2) (hr' : r < 0.05)
    (ht : t ≤ 0.7) : r < bend δ s t := by
  refine lt_min (by linarith) (lt_min (lt_max_of_lt_left ?_)
    (lt_max_of_lt_left (lt_max_of_lt_left (by linarith))))
  norm_num at *
  linarith

private theorem bend_lt_of_mid {δ s t r : ℝ} (hs : s = δ / 2) (hr : r < δ / 2) (hr' : r ≤ 0.05)
    (ht : 0.35 ≤ t) : bend δ s t < -r := by
  refine ((min_le_right _ _).trans (min_le_right _ _)).trans_lt ?_
  refine max_lt (max_lt (by linarith) (by linarith)) ?_
  norm_num at *
  linarith

private theorem lt_of_bend_le {δ s t r : ℝ} (hr : r ≤ 0.05) (ht : t ≤ 0.05)
    (h : bend δ s t ≤ r) : s ≤ r - δ := by
  by_contra! h1
  refine h.not_gt (lt_min (by linarith) (lt_min (lt_max_of_lt_left ?_) (lt_max_of_lt_right ?_))) <;>
  · norm_num at *
    linarith

private theorem lt_of_le_bend {δ s t r : ℝ} (hr : r ≤ 0.05) (ht : 0.95 ≤ t)
    (h : -r ≤ bend δ s t) : δ - r ≤ s := by
  by_contra! h1
  refine h.not_gt (((min_le_right _ _).trans (min_le_left _ _)).trans_lt (max_lt ?_ (by linarith)))
  norm_num at *
  linarith

private theorem abs_le_of_bend {δ s t : ℝ} (hδ : 0 < δ) (h : |bend δ s t| ≤ δ) :
    |s| ≤ 2 * δ := by
  have h1 := bend_le δ s t
  have h2 := le_bend (s := s) (t := t) hδ
  rw [abs_le] at *
  constructor <;> linarith [h.1, h.2]

variable {A : Type*} [TopologicalSpace A]

/-- A continuous function with a positive tolerance which separates two sets. -/
private structure Sep (E F : Set A) where
  u : C(A, ℝ)
  r : ℝ
  pos : 0 < r
  left : ∀ x ∈ E, u x < -r
  right : ∀ x ∈ F, r < u x

/-- The neighbourhood of the zero set given by the tolerance. -/
private def Sep.nhd {E F : Set A} (S : Sep E F) : Set A := {x | |S.u x| ≤ S.r}

/-- Certain connected sets do not meet. -/
private def Crooked (N : Set A) (v : A → ℝ) : Prop :=
  ∀ K L : Set A, K ⊆ N → L ⊆ N → IsPreconnected K → IsPreconnected L →
    ∀ x ∈ K, ∀ y ∈ L, v x ≤ 0.05 → 0.95 ≤ v y → (∀ z ∈ K, v z ≤ 0.7) → (∀ z ∈ L, 0.35 ≤ v z) →
      Disjoint K L

private theorem lt_of_preconnected {K : Set A} (hK : IsPreconnected K) {f : A → ℝ}
    (hf : Continuous f) {c : ℝ} (hc : ∀ z ∈ K, f z ≠ c) {x z : A} (hx : x ∈ K) (hz : z ∈ K)
    (hxc : f x < c) : f z < c := by
  by_contra! h
  obtain ⟨w, hw, hwc⟩ := (hK.image f hf.continuousOn).ordConnected.out ⟨x, hx, rfl⟩ ⟨z, hz, rfl⟩
    ⟨hxc.le, h⟩
  exact hc w hw hwc

private theorem Sep.exists_next {E F : Set A} (S : Sep E F) (v : C(A, ℝ)) :
    ∃ S' : Sep E F, S'.nhd ⊆ S.nhd ∧ Crooked S'.nhd v := by
  obtain ⟨u, r, hr, hE, hF⟩ := S
  obtain ⟨δ, rfl⟩ : ∃ δ, r = 2 * δ := ⟨r / 2, by ring⟩
  have hδ : 0 < δ := by linarith
  let r' : ℝ := min (δ / 4) 0.04
  have h1 : r' ≤ δ / 4 := min_le_left _ _
  have h2 : r' ≤ 0.04 := min_le_right _ _
  have h2' : r' < 0.05 := h2.trans_lt (by norm_num)
  have h3 : 0 < r' := lt_min (by linarith) (by norm_num)
  have hu : Continuous fun x ↦ bend δ (u x) (v x) := by
    unfold bend
    fun_prop
  refine ⟨⟨⟨_, hu⟩, r', h3, fun x hx ↦ ?_, fun x hx ↦ ?_⟩, fun x hx ↦ ?_, ?_⟩
  · exact (bend_le _ _ _).trans_lt (by linarith [hE x hx])
  · exact lt_of_lt_of_le (by linarith [hF x hx]) (le_bend hδ)
  · have hx : |bend δ (u x) (v x)| ≤ r' := hx
    exact abs_le_of_bend hδ (hx.trans (by linarith))
  · intro K L hK hL hKc hLc x hx y hy hvx hvy hvK hvL
    have hK (z) (hz : z ∈ K) : |bend δ (u z) (v z)| ≤ r' := hK hz
    have hL (z) (hz : z ∈ L) : |bend δ (u z) (v z)| ≤ r' := hL hz
    have h4 := lt_of_bend_le h2'.le hvx (abs_le.1 (hK x hx)).2
    have h5 := lt_of_le_bend h2'.le hvy (abs_le.1 (hL y hy)).1
    refine disjoint_left.2 fun z hzK hzL ↦ ?_
    have h6 : u z < -(δ / 2) := lt_of_preconnected hKc u.continuous (fun w hw h ↦
      (lt_bend_of_mid h (by linarith) h2' (hvK w hw)).not_ge (abs_le.1 (hK w hw)).2) hx hzK
      (by linarith)
    have h7 : -u z < -(δ / 2) := lt_of_preconnected (f := fun w ↦ -u w) hLc (by fun_prop)
      (fun w hw h ↦ (bend_lt_of_mid (neg_injective h) (by linarith) h2'.le (hvL w hw)).not_ge
        (abs_le.1 (hL w hw)).1) hy hzL (by linarith)
    linarith

/-- Two disjoint closed sets are separated by a closed set with nested subcontinua. -/
public theorem exists_nested_separator [CompactSpace A] [MetrizableSpace A] {E F : Set A}
    (hE : IsClosed E) (hF : IsClosed F) (hEF : Disjoint E F) :
    ∃ Z : Set A, IsClosed Z ∧
      (∀ K L : Set A, K ⊆ Z → L ⊆ Z → IsCompact K → IsCompact L → IsPreconnected K →
        IsPreconnected L → (K ∩ L).Nonempty → K ⊆ L ∨ L ⊆ K) ∧
      ∀ G : Set A, IsOpen G → Z ⊆ G → ∃ (u : C(A, ℝ)) (ε : ℝ), 0 < ε ∧ (∀ x ∈ E, u x < 0) ∧
        (∀ x ∈ F, 0 < u x) ∧ {x | |u x| ≤ ε} ⊆ G := by
  have hT : NormalSpace A := by
    let := metrizableSpaceMetric A
    infer_instance
  have hS : SecondCountableTopology A := by
    let := metrizableSpaceMetric A
    infer_instance
  -- the sequence
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hE hF hEF
  let S₀ : Sep E F := ⟨⟨fun x ↦ 2 * f x - 1, by fun_prop⟩, 1 / 2, by norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf0 hx, Pi.zero_apply]; norm_num, fun x hx ↦ by
    simp only [ContinuousMap.coe_mk, hf1 hx, Pi.one_apply]; norm_num⟩
  choose N hN hNc using fun (n : ℕ) (S : Sep E F) ↦ S.exists_next (denseSeq C(A, ℝ) n)
  let S (n : ℕ) : Sep E F := Nat.rec (motive := fun _ ↦ Sep E F) S₀ (fun n T ↦ N n T) n
  have hanti : Antitone fun n ↦ (S n).nhd := antitone_nat_of_succ_le fun n ↦ hN n (S n)
  have hcl (n) : IsClosed (S n).nhd := isClosed_le (by fun_prop) continuous_const
  refine ⟨⋂ n, (S n).nhd, isClosed_iInter hcl, ?_, fun G hG hZG ↦ ?_⟩
  · intro K L hK hL hKc hLc hKp hLp ⟨c, hcK, hcL⟩
    by_contra! h
    obtain ⟨⟨x, hxK, hxL⟩, ⟨y, hyL, hyK⟩⟩ := And.imp not_subset.1 not_subset.1 h
    obtain ⟨g₁, hg₁, hg₁', hg₁I⟩ := exists_continuous_zero_one_of_isClosed hLc.isClosed
      (isClosed_singleton (x := x)) (disjoint_singleton_right.2 hxL)
    obtain ⟨g₂, hg₂, hg₂', hg₂I⟩ := exists_continuous_zero_one_of_isClosed hKc.isClosed
      (isClosed_singleton (x := y)) (disjoint_singleton_right.2 hyK)
    let v : C(A, ℝ) := ⟨fun z ↦ 1 / 2 - g₁ z / 2 + g₂ z / 2, by fun_prop⟩
    obtain ⟨n, hw⟩ := (denseRange_denseSeq C(A, ℝ)).exists_dist_lt v
      (show (0 : ℝ) < 0.05 by norm_num)
    have hw (z) : |v z - denseSeq C(A, ℝ) n z| < 0.05 := by
      rw [← Real.dist_eq]
      exact (ContinuousMap.dist_apply_le_dist z).trans_lt hw
    refine disjoint_left.1 (hNc n (S n) K L (fun z hz ↦ mem_iInter.1 (hK hz) (n + 1))
      (fun z hz ↦ mem_iInter.1 (hL hz) (n + 1)) hKp hLp x hxK y hyL ?_ ?_ (fun z hz ↦ ?_)
      fun z hz ↦ ?_) hcK hcL
    · have h1 : g₁ x = 1 := hg₁' rfl
      have h2 : g₂ x = 0 := hg₂ hxK
      have h3 := (abs_lt.1 (hw x)).1
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      linarith
    · have h1 : g₁ y = 0 := hg₁ hyL
      have h2 : g₂ y = 1 := hg₂' rfl
      have h3 := (abs_lt.1 (hw y)).2
      simp only [v, ContinuousMap.coe_mk, h1, h2] at h3
      norm_num at *
      linarith
    · have h1 := (hg₁I z).1
      have h2 : g₂ z = 0 := hg₂ hz
      have h3 := (abs_lt.1 (hw z)).1
      simp only [v, ContinuousMap.coe_mk, h2] at h3
      norm_num at *
      linarith
    · have h1 : g₁ z = 0 := hg₁ hz
      have h2 := (hg₂I z).1
      have h3 := (abs_lt.1 (hw z)).2
      simp only [v, ContinuousMap.coe_mk, h1] at h3
      norm_num at *
      linarith
  · obtain ⟨n, hn⟩ : ∃ n, (S n).nhd ⊆ G := exists_subset_nhds_of_isCompact' hanti.directed_ge
      (fun n ↦ (hcl n).isCompact) hcl (hG.mem_nhdsSet.2 hZG)
    exact ⟨(S n).u, (S n).r, (S n).pos, fun x hx ↦ by linarith [(S n).left x hx, (S n).pos],
      fun x hx ↦ by linarith [(S n).right x hx, (S n).pos], hn⟩

end TopologyByExample.OpenProblems.Resolved.CoversOfHereditarilyIndecomposables
