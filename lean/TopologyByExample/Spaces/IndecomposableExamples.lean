/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import TopologyByExample.Spaces.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.SparseTwin011

/-!
# `TopologyByExample.Spaces.IndecomposableExamples`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DyadicSolenoidArcs
section _Consolidated_001

/-!
# Proper subcontinua of the dyadic solenoid

A connected subset of the circle whose square image is proper lies in one
open semicircle, where squaring is injective. Every proper subcontinuum of
the solenoid therefore has an injective projection onto a proper circle
subset. A rotated argument coordinate makes every nondegenerate such
subcontinuum an arc.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.DyadicSolenoid

/-- Equal squares on the circle differ by at most a sign. -/
theorem eq_or_eq_neg_of_square_eq {z w : Circle} (h : square z = square w) :
    z = w ∨ z = -w := by
  have he : (z : ℂ) ^ 2 = (w : ℂ) ^ 2 := congrArg (fun a : Circle ↦ (a : ℂ)) h
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with he | he
  · exact Or.inl (Subtype.ext he)
  · exact Or.inr (Subtype.ext he)

/-- A connected circle subset with proper square image lies on one injective branch. -/
theorem injOn_square_of_image_ne_univ {A : Set Circle} (hA : IsPreconnected A)
    (hne : square '' A ≠ univ) : InjOn square A := by
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hne
  obtain ⟨u, hu⟩ := surjective_square a
  have hn (z : Circle) (hz : z ∈ A) : sideCoordinate u z ≠ 0 := by
    apply sideCoordinate_ne_zero
    intro he
    exact ha ⟨z, hz, he.trans hu⟩
  have hs : A ⊆ {z | 0 < sideCoordinate u z} ∨ A ⊆ {z | sideCoordinate u z < 0} :=
    hA.mapsTo_Ioi_or_Iio (continuous_sideCoordinate u).continuousOn hn
  intro z hz w hw he
  rcases eq_or_eq_neg_of_square_eq he with he | he
  · exact he
  · exfalso
    rcases hs with hs | hs
    · have hz' := hs hz
      have hw' := hs hw
      change 0 < sideCoordinate u z at hz'
      change 0 < sideCoordinate u w at hw'
      rw [he, sideCoordinate_neg] at hz'
      linarith
    · have hz' := hs hz
      have hw' := hs hw
      change sideCoordinate u z < 0 at hz'
      change sideCoordinate u w < 0 at hw'
      rw [he, sideCoordinate_neg] at hz'
      linarith

/-- A proper compact subset has a proper coordinate image. -/
theorem exists_projection_ne_univ {K : Set Space} (hK : IsCompact K) (hne : K ≠ univ) :
    ∃ n, projection (X := fun _ ↦ Circle) (fun _ ↦ square) n '' K ≠ univ := by
  by_contra h
  push Not at h
  exact hne (eq_univ_of_cofinally_full_projections (X := fun _ ↦ Circle)
    (fun _ ↦ square) hK (fun n ↦ ⟨n, le_rfl, h n⟩))

/-- Once a coordinate image is proper, all later coordinate images are proper. -/
theorem projection_ne_univ_of_le {K : Set Space} {n m : ℕ} (hnm : n ≤ m)
    (hn : projection (X := fun _ ↦ Circle) (fun _ ↦ square) n '' K ≠ univ) :
    projection (X := fun _ ↦ Circle) (fun _ ↦ square) m '' K ≠ univ := by
  intro hm
  apply hn
  apply eq_univ_of_forall
  intro z
  obtain ⟨x, hx⟩ := surjective_projection n z
  obtain ⟨y, hy, he⟩ := (show projection (X := fun _ ↦ Circle) (fun _ ↦ square) m x ∈
      projection (X := fun _ ↦ Circle) (fun _ ↦ square) m '' K by rw [hm]; trivial)
  exact ⟨y, hy, (projection_eq_of_le (X := fun _ ↦ Circle) (fun _ ↦ square) hnm he).trans hx⟩

/-- Every proper subcontinuum has a proper, injective coordinate projection. -/
theorem exists_injOn_projection {K : Set Space} (hK : IsCompact K)
    (hconn : IsPreconnected K) (hne : K ≠ univ) :
    ∃ n, InjOn (projection (X := fun _ ↦ Circle) (fun _ ↦ square) n) K ∧
      projection (X := fun _ ↦ Circle) (fun _ ↦ square) n '' K ≠ univ := by
  obtain ⟨n, hn⟩ := exists_projection_ne_univ hK hne
  refine ⟨n, injOn_projection_of_injOn_bonding (X := fun _ ↦ Circle)
    (fun _ ↦ square) n ?_, hn⟩
  intro m hnm
  apply injOn_square_of_image_ne_univ
    (hconn.image _ (projection
      (X := fun _ ↦ Circle) (fun _ ↦ square) (m + 1)).continuous.continuousOn)
  intro hfull
  exact projection_ne_univ_of_le hnm hn
    ((bonding_image_projection (X := fun _ ↦ Circle) (fun _ ↦ square) K m).symm.trans hfull)

/-- On the circle the principal argument is continuous away from minus one. -/
theorem mem_slitPlane_of_ne_neg_one {z : Circle} (hz : z ≠ -1) :
    (z : ℂ) ∈ Complex.slitPlane := by
  by_cases hi : (z : ℂ).im = 0
  · rcases eq_one_or_neg_one_of_im_zero hi with h | h
    · rw [h]
      exact Complex.one_mem_slitPlane
    · exact (hz h).elim
  · exact Complex.mem_slitPlane_iff.mpr (Or.inr hi)

/-- Every proper nondegenerate subcontinuum of the dyadic solenoid is an arc. -/
theorem proper_subcontinuum_is_arc {K : Set Space} (hK : IsCompact K)
    (hconn : IsConnected K) (hne : K ≠ univ) (hnt : K.Nontrivial) :
    Nonempty (K ≃ₜ unitInterval) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hconn
  let : Nontrivial K := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, fun h ↦ hxy (congrArg Subtype.val h)⟩⟩
  obtain ⟨n, hinj, hproper⟩ := exists_injOn_projection hK hconn.2 hne
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hproper
  let q : K → Circle := fun x ↦ x.val.val n / (-a)
  have hq : Continuous q :=
    ((projection (X := fun _ ↦ Circle) (fun _ ↦ square) n).continuous.comp
      continuous_subtypeVal).div_const (-a)
  have hqne (x : K) : q x ≠ -1 := by
    intro he
    have hx : x.val.val n = a := by
      have he' := (div_eq_iff_eq_mul).mp he
      simpa using he'
    exact ha ⟨x.val, x.property, hx⟩
  apply exists_homeomorph_unitInterval_of_injective_real
    (f := fun x : K ↦ Complex.arg (q x))
  · rw [continuous_iff_continuousAt]
    intro x
    exact ((Complex.continuousAt_arg (mem_slitPlane_of_ne_neg_one (hqne x))).comp
      continuous_subtypeVal.continuousAt).comp hq.continuousAt
  · intro x y he
    apply Subtype.ext
    apply hinj x.property y.property
    exact div_left_injective (Circle.injective_arg he)

end TopologyByExample.DyadicSolenoid

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BucketHandleArcs
section _Consolidated_002

/-!
# Proper subcontinua of the bucket-handle

In the bucket-handle every proper subcontinuum has an injective coordinate
projection: otherwise the tent's turning point occurs
cofinally, forcing every coordinate image to be the full interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

namespace BucketHandle

/-- The turning point maps to the top endpoint. -/
@[simp] theorem tent_midpoint : tent midpoint = 1 := by
  apply Subtype.ext
  norm_num [tent, midpoint]

/-- The top endpoint maps to the bottom endpoint. -/
@[simp] theorem tent_one : tent 1 = 0 := by
  apply Subtype.ext
  norm_num [tent]

/-- The bottom endpoint is fixed. -/
@[simp] theorem tent_zero : tent 0 = 0 := by
  apply Subtype.ext
  norm_num [tent]

/-- A zero coordinate forces all earlier coordinates to be zero. -/
theorem coordinate_zero_of_le {x : Space} {n m : ℕ} (hnm : n ≤ m)
    (hm : x.val m = 0) : x.val n = 0 := by
  induction m generalizing n with
  | zero =>
    have hn : n = 0 := Nat.eq_zero_of_le_zero hnm
    subst n
    exact hm
  | succ m ih =>
    rcases Nat.eq_or_lt_of_le hnm with h | h
    · subst n
      exact hm
    · apply ih (by omega)
      have hc := x.property m
      change tent (x.val (m + 1)) = x.val m at hc
      simpa [hm] using hc.symm

/-- Cofinal appearances of the turning point force every coordinate image to be full. -/
theorem eq_univ_of_cofinally_midpoint {K : Set Space} (hK : IsCompact K)
    (hconn : IsPreconnected K)
    (hm : ∀ n, ∃ m, n ≤ m ∧ midpoint ∈
      SequentialInverseLimit.projection
        (X := fun _ ↦ unitInterval) (fun _ ↦ tent) m '' K) : K = univ := by
  apply SequentialInverseLimit.eq_univ_of_cofinally_full_projections
    (X := fun _ ↦ unitInterval) (fun _ ↦ tent) hK
  intro n
  obtain ⟨m, hnm, x, hx, hxm⟩ := hm (n + 1)
  obtain ⟨k, hmk, y, hy, hyk⟩ := hm (m + 1)
  change x.val m = midpoint at hxm
  change y.val k = midpoint at hyk
  have hmpos : 0 < m := by omega
  have hkpos : 1 < k := by omega
  have hxone : x.val (m - 1) = 1 := by
    have hc := x.property (m - 1)
    change tent (x.val (m - 1 + 1)) = x.val (m - 1) at hc
    rw [Nat.sub_add_cancel (by omega), hxm, tent_midpoint] at hc
    exact hc.symm
  have hyzero : y.val (k - 2) = 0 := by
    have hc₁ := y.property (k - 1)
    have hc₂ := y.property (k - 2)
    change tent (y.val (k - 1 + 1)) = y.val (k - 1) at hc₁
    change tent (y.val (k - 2 + 1)) = y.val (k - 2) at hc₂
    rw [Nat.sub_add_cancel (by omega), hyk, tent_midpoint] at hc₁
    rw [show k - 2 + 1 = k - 1 by omega, ← hc₁, tent_one] at hc₂
    exact hc₂.symm
  refine ⟨m - 1, by omega, ?_⟩
  have hc := hconn.image
    (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) (m - 1))
    (SequentialInverseLimit.projection
      (X := fun _ ↦ unitInterval) (fun _ ↦ tent) (m - 1)).continuous.continuousOn
  apply eq_univ_of_forall
  intro t
  exact hc.Icc_subset ⟨y, hy, coordinate_zero_of_le (by omega) hyzero⟩
    ⟨x, hx, hxone⟩ ⟨bot_le, le_top⟩

/-- A connected subset avoiding the turning point lies on one linear branch. -/
theorem injOn_tent_of_midpoint_not_mem {A : Set unitInterval}
    (hA : IsPreconnected A) (hm : midpoint ∉ A) : InjOn tent A := by
  have hside : A ⊆ Iio midpoint ∨ A ⊆ Ioi midpoint := by
    by_cases h : ∃ x ∈ A, x < midpoint
    · obtain ⟨x, hx, hxm⟩ := h
      left
      intro y hy
      by_contra hmy
      exact hm (hA.Icc_subset hx hy ⟨hxm.le, not_lt.mp hmy⟩)
    · right
      intro y hy
      change midpoint < y
      exact lt_of_le_of_ne (le_of_not_gt fun hlt ↦ h ⟨y, hy, hlt⟩)
        (fun he ↦ hm (he ▸ hy))
  intro x hx y hy he
  apply Subtype.ext
  have he' := congrArg (fun t : unitInterval ↦ (t : ℝ)) he
  rcases hside with hleft | hright
  · rw [tent_of_le_half x (hleft hx).le, tent_of_le_half y (hleft hy).le] at he'
    linarith
  · rw [tent_of_half_le x (hright hx).le, tent_of_half_le y (hright hy).le] at he'
    linarith

/-- Every proper subcontinuum has an injective finite coordinate projection. -/
theorem exists_injOn_projection {K : Set Space} (hK : IsCompact K)
    (hconn : IsPreconnected K) (hne : K ≠ univ) :
    ∃ n, InjOn
      (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) n) K := by
  have hnot : ¬∀ n, ∃ m, n ≤ m ∧ midpoint ∈
      SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) m '' K :=
    fun h ↦ hne (eq_univ_of_cofinally_midpoint hK hconn h)
  push Not at hnot
  obtain ⟨n, hn⟩ := hnot
  refine ⟨n, SequentialInverseLimit.injOn_projection_of_injOn_bonding
    (X := fun _ ↦ unitInterval) (fun _ ↦ tent) n ?_⟩
  intro m hnm
  exact injOn_tent_of_midpoint_not_mem
    (hconn.image _ (SequentialInverseLimit.projection
      (X := fun _ ↦ unitInterval) (fun _ ↦ tent) (m + 1)).continuous.continuousOn)
    (hn (m + 1) (by omega))

/-- Every proper nondegenerate subcontinuum of the bucket-handle is an arc. -/
theorem proper_subcontinuum_is_arc {K : Set Space} (hK : IsCompact K)
    (hconn : IsConnected K) (hne : K ≠ univ) (hnt : K.Nontrivial) :
    Nonempty (K ≃ₜ unitInterval) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hconn
  let : Nontrivial K := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    exact ⟨⟨⟨x, hx⟩, ⟨y, hy⟩, fun h ↦ hxy (congrArg Subtype.val h)⟩⟩
  obtain ⟨n, hn⟩ := exists_injOn_projection hK hconn.2 hne
  apply exists_homeomorph_unitInterval_of_injective_real
    (f := fun x : K ↦ (x.val.val n : ℝ))
  · exact continuous_subtypeVal.comp
      ((SequentialInverseLimit.projection
        (X := fun _ ↦ unitInterval) (fun _ ↦ tent) n).continuous.comp
        continuous_subtypeVal)
  · intro x y he
    apply Subtype.ext
    apply hn x.property y.property
    exact Subtype.ext he

end BucketHandle
end TopologyByExample

end
end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.IndecomposableExamples
section _Consolidated_003

/-!
# Arcs and connectedness obstructions in the two inverse-limit examples

Explicit compatible coordinate maps embed an interval into each continuum.
The generic composant theory supplies the failures of local and path
connectedness, without mistaking either example for an arcless continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.BucketHandle

/-- Coordinates of a visible arc in the tent-map inverse limit. -/
def arcCoordinate (n : ℕ) : C(unitInterval, unitInterval) where
  toFun x := ⟨(x : ℝ) / (2 : ℝ) ^ n, by
    constructor
    · exact div_nonneg x.property.1 (by positivity)
    · apply (div_le_iff₀ (by positivity : (0 : ℝ) < 2 ^ n)).mpr
      simpa only [one_mul] using x.property.2.trans (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))⟩
  continuous_toFun := by fun_prop

/-- The halving coordinates obey the tent-map equations. -/
theorem bonding_arcCoordinate (n : ℕ) (x : unitInterval) :
    tent (arcCoordinate (n + 1) x) = arcCoordinate n x := by
  have hhalf : (arcCoordinate (n + 1) x : ℝ) ≤ 1 / 2 := by
    change (x : ℝ) / (2 : ℝ) ^ (n + 1) ≤ 1 / 2
    apply (div_le_iff₀ (by positivity)).mpr
    rw [pow_succ]
    have hpow := one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2) (n := n)
    have hx := x.property.2
    nlinarith
  apply Subtype.ext
  rw [tent_of_le_half _ hhalf]
  change 2 * ((x : ℝ) / (2 : ℝ) ^ (n + 1)) = (x : ℝ) / (2 : ℝ) ^ n
  rw [pow_succ]
  ring

/-- The compatible coordinates define an interval map into the bucket-handle. -/
def arcMap : C(unitInterval, Space) :=
  lift (X := fun _ ↦ unitInterval) (fun _ ↦ tent) arcCoordinate bonding_arcCoordinate

/-- The zeroth coordinate makes this interval map injective. -/
theorem injective_arcMap : Function.Injective arcMap := by
  intro x y he
  apply Subtype.ext
  have h := congrArg (fun z : Space ↦ (z.val 0 : ℝ)) he
  simpa [arcMap, lift, arcCoordinate] using h

/-- The bucket-handle contains a nonconstant path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  let p : Path (arcMap 0) (arcMap 1) :=
    { toFun := arcMap, continuous_toFun := arcMap.continuous, source' := rfl, target' := rfl }
  exact zero_ne_one (injective_arcMap (h.eq_of_joined _ _ ⟨p⟩))

/-- The bucket-handle is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space :=
  indecomposable.not_locallyConnectedSpace

/-- The bucket-handle is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Space :=
  indecomposable.not_pathPreconnectedSpace

/-- The bucket-handle is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := TopologicalSpace.metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

end TopologyByExample.BucketHandle

namespace TopologyByExample.DyadicSolenoid

/-- Coordinates of a one-parameter arc in the solenoid. -/
def arcCoordinate (n : ℕ) : C(unitInterval, Circle) where
  toFun x := Circle.exp ((x : ℝ) / (2 : ℝ) ^ n)
  continuous_toFun := by fun_prop

/-- The exponential coordinates obey the squaring equations. -/
theorem bonding_arcCoordinate (n : ℕ) (x : unitInterval) :
    square (arcCoordinate (n + 1) x) = arcCoordinate n x := by
  change Circle.exp ((x : ℝ) / (2 : ℝ) ^ (n + 1)) ^ 2 =
    Circle.exp ((x : ℝ) / (2 : ℝ) ^ n)
  rw [← Circle.exp_natCast_mul]
  congr 1
  rw [pow_succ]
  ring

/-- The compatible exponential coordinates give an interval map into the solenoid. -/
def arcMap : C(unitInterval, Space) :=
  lift (X := fun _ ↦ Circle) (fun _ ↦ square) arcCoordinate bonding_arcCoordinate

/-- The zeroth coordinate is injective on this short interval of angles. -/
theorem injective_arcMap : Function.Injective arcMap := by
  intro x y he
  apply Subtype.ext
  apply Circle.exp_injOn_Icc (a := 0) (b := 1)
    (by have := Real.two_le_pi; linarith) x.property y.property
  have h := congrArg (fun z : Space ↦ z.val 0) he
  change Circle.exp ((x : ℝ) / 2 ^ 0) = Circle.exp ((y : ℝ) / 2 ^ 0) at h
  simpa using h

/-- The solenoid contains a nonconstant path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  let p : Path (arcMap 0) (arcMap 1) :=
    { toFun := arcMap, continuous_toFun := arcMap.continuous, source' := rfl, target' := rfl }
  exact zero_ne_one (injective_arcMap (h.eq_of_joined _ _ ⟨p⟩))

/-- The solenoid is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space :=
  indecomposable.not_locallyConnectedSpace

/-- The solenoid is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace Space :=
  indecomposable.not_pathPreconnectedSpace

/-- The solenoid is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := TopologicalSpace.metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

end TopologyByExample.DyadicSolenoid

end
end
end _Consolidated_003
