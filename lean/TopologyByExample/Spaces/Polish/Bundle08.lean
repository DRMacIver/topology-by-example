/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Polish.Bundle04
import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.Polish.Bundle08`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BucketHandle
section _Consolidated_001

/-!
# The bucket-handle continuum

The carrier is the inverse limit of unit intervals under the tent map.
Its indecomposability follows from the two-subcontinuum bonding criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.BucketHandle

/-- The midpoint of the unit interval. -/
def midpoint : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The full tent map on the unit interval. -/
def tent : C(unitInterval, unitInterval) where
  toFun x := ⟨min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)), by
    constructor
    · apply le_min <;> have := x.property.1 <;> have := x.property.2 <;> linarith
    · rcases le_total (x : ℝ) (1 / 2) with h | h
      · exact (min_le_left _ _).trans (by linarith)
      · exact (min_le_right _ _).trans (by linarith)⟩
  continuous_toFun := by fun_prop

/-- The tent map rises linearly on the left half. -/
theorem tent_of_le_half (x : unitInterval) (hx : (x : ℝ) ≤ 1 / 2) :
    (tent x : ℝ) = 2 * (x : ℝ) := by
  change min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)) = 2 * (x : ℝ)
  exact min_eq_left (by linarith)

/-- The tent map falls linearly on the right half. -/
theorem tent_of_half_le (x : unitInterval) (hx : 1 / 2 ≤ (x : ℝ)) :
    (tent x : ℝ) = 2 - 2 * (x : ℝ) := by
  change min (2 * (x : ℝ)) (2 - 2 * (x : ℝ)) = 2 - 2 * (x : ℝ)
  exact min_eq_right (by linarith)

/-- A connected subset containing zero and the midpoint covers the tent's range. -/
theorem tent_image_eq_univ_of_left {A : Set unitInterval} (hA : IsPreconnected A)
    (h₀ : 0 ∈ A) (hm : midpoint ∈ A) : tent '' A = univ := by
  apply eq_univ_of_forall
  intro y
  let x : unitInterval := ⟨(y : ℝ) / 2, by
    have := y.property.1; have := y.property.2; constructor <;> linarith⟩
  have hxm : x ≤ midpoint := by
    change (y : ℝ) / 2 ≤ 1 / 2
    have := y.property.2
    linarith
  refine ⟨x, hA.Icc_subset h₀ hm ⟨bot_le, hxm⟩, ?_⟩
  apply Subtype.ext
  rw [tent_of_le_half x hxm]
  dsimp [x]
  ring

/-- A connected subset containing the midpoint and one covers the tent's range. -/
theorem tent_image_eq_univ_of_right {A : Set unitInterval} (hA : IsPreconnected A)
    (hm : midpoint ∈ A) (h₁ : 1 ∈ A) : tent '' A = univ := by
  apply eq_univ_of_forall
  intro y
  let x : unitInterval := ⟨1 - (y : ℝ) / 2, by
    have := y.property.1; have := y.property.2; constructor <;> linarith⟩
  have hmx : midpoint ≤ x := by
    change 1 / 2 ≤ 1 - (y : ℝ) / 2
    have := y.property.2
    linarith
  refine ⟨x, hA.Icc_subset hm h₁ ⟨hmx, le_top⟩, ?_⟩
  apply Subtype.ext
  rw [tent_of_half_le x hmx]
  dsimp [x]
  ring

/-- The tent map is onto. -/
theorem surjective_tent : Function.Surjective tent := by
  have h := tent_image_eq_univ_of_left isPreconnected_univ (mem_univ 0) (mem_univ midpoint)
  simpa only [image_univ, Set.range_eq_univ] using h

/-- In a two-connected-set cover, one member has full image under the tent map. -/
theorem tent_cover {A B : Set unitInterval} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hcover : A ∪ B = univ) : tent '' A = univ ∨ tent '' B = univ := by
  have h₀ : (0 : unitInterval) ∈ A ∪ B := hcover ▸ mem_univ 0
  have hm : midpoint ∈ A ∪ B := hcover ▸ mem_univ midpoint
  have h₁ : (1 : unitInterval) ∈ A ∪ B := hcover ▸ mem_univ 1
  rcases h₀ with h₀ | h₀ <;> rcases hm with hm | hm <;> rcases h₁ with h₁ | h₁
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ hm)
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ hm)
  · exact Or.inl (tent_image_eq_univ_of_left hA h₀ (hA.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩))
  · exact Or.inr (tent_image_eq_univ_of_right hB hm h₁)
  · exact Or.inl (tent_image_eq_univ_of_right hA hm h₁)
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ (hB.Icc_subset h₀ h₁ ⟨bot_le, le_top⟩))
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ hm)
  · exact Or.inr (tent_image_eq_univ_of_left hB h₀ hm)

/-- The bucket-handle is the actual tent-map inverse limit. -/
abbrev Space := Limit (X := fun _ ↦ unitInterval) (fun _ : ℕ ↦ tent)

/-- Every coordinate projection of the bucket-handle is onto. -/
theorem surjective_projection (n : ℕ) :
    Function.Surjective
      (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) n) :=
  SequentialInverseLimit.surjective_projection (X := fun _ ↦ unitInterval) _
    (fun _ ↦ surjective_tent) n

instance : Nontrivial Space := by
  obtain ⟨x, hx⟩ := surjective_projection 0 0
  obtain ⟨y, hy⟩ := surjective_projection 0 1
  refine ⟨⟨x, y, ?_⟩⟩
  intro h
  have he := hx.symm.trans ((congrArg
    (SequentialInverseLimit.projection (X := fun _ ↦ unitInterval) (fun _ ↦ tent) 0) h).trans hy)
  exact zero_ne_one he

/-- The tent-map inverse limit is indecomposable. -/
theorem indecomposable : IndecomposableSpace Space :=
  SequentialInverseLimit.indecomposableSpace (X := fun _ ↦ unitInterval) (fun _ ↦ tent)
    (fun _ ↦ surjective_tent)
    (fun _ _ _ _ hA _ hB hcover ↦ tent_cover hA hB hcover)

end TopologyByExample.BucketHandle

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

-- Source: TopologyByExample.Spaces.CompleteErdosHomeomorphisms
section _Consolidated_003

/-!
# Compact-open inversion on the two Erdős spaces

Neither Erdős space nor complete Erdős space has a compact-open topological homeomorphism
group.

Erdős space is homogeneous by translation and meagre in itself, so it is not locally compact;
a homogeneous totally separated space whose compact-open homeomorphism group is a topological
group must be locally compact.

For complete Erdős space it suffices to find one orbit escaping compact sets in every
neighbourhood. Take a point of infinite support. Swapping one small nonzero coordinate with
arbitrarily far coordinates gives an infinite uniformly separated sequence as close to the
point as desired. All these points lie in one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample

open HomeoGroups

/-- Erdős space does not have a compact-open topological homeomorphism group. -/
theorem ErdosSpace.not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup ErdosSpace := by
  intro h
  have : HomogeneousSpace ErdosSpace := ⟨fun x y ↦
    ⟨Homeomorph.addRight (y - x), show x + (y - x) = y by abel⟩⟩
  have : LocallyCompactSpace ErdosSpace :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty ErdosSpace.isMeagre_univ

namespace CompleteErdos

private def exchange (i j : ℕ) (x : CompleteErdos) : Ambient :=
  x.val + lp.single 2 i (x.val j - x.val i) + lp.single 2 j (x.val i - x.val j)

private theorem exchange_apply (i j : ℕ) (x : CompleteErdos) (k : ℕ) :
    exchange i j x k = x.val (Equiv.swap i j k) := by
  by_cases hij : i = j
  · subst j
    simp [exchange]
  by_cases hki : k = i
  · subst k
    simp [exchange, lp.single_apply, hij]
  by_cases hkj : k = j
  · subst k
    simp [exchange, lp.single_apply, Ne.symm hij]
  rw [Equiv.swap_apply_of_ne_of_ne hki hkj]
  simp [exchange, lp.single_apply, hki, hkj]

private def permute (i j : ℕ) (x : CompleteErdos) : CompleteErdos :=
  ⟨exchange i j x, fun k ↦ by rw [exchange_apply]; exact x.property _⟩

private theorem continuous_permute (i j : ℕ) : Continuous (permute i j) := by
  apply Continuous.subtype_mk
  exact (continuous_subtypeVal.add ((lp.isometry_single (p := 2) i).continuous.comp
    ((continuous_coordinate j).sub (continuous_coordinate i)))).add
    ((lp.isometry_single (p := 2) j).continuous.comp
      ((continuous_coordinate i).sub (continuous_coordinate j)))

private theorem involutive_permute (i j : ℕ) : Function.Involutive (permute i j) := by
  intro x
  apply Subtype.ext
  apply lp.ext
  funext k
  simp [permute, exchange_apply]

/-- The homeomorphism of complete Erdős space exchanging the coordinates `i` and `j`. -/
def swapCoordinates (i j : ℕ) : CompleteErdos ≃ₜ CompleteErdos :=
  ⟨⟨permute i j, permute i j, involutive_permute i j, involutive_permute i j⟩,
    continuous_permute i j, continuous_permute i j⟩

private theorem small_tail (x : CompleteErdos) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n ≥ N, |x.val n| < ε := by
  obtain ⟨N, hN⟩ := ((tendsto_truncate x).eventually
    (Metric.ball_mem_nhds x hε)).exists
  refine ⟨N, fun n hn ↦ ?_⟩
  have h := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
    (x.val - (truncate x N).val) n
  rw [lp.coeFn_sub, Pi.sub_apply, truncate_mem_finiteStage x N n hn, sub_zero,
    Real.norm_eq_abs] at h
  rw [dist_comm, Subtype.dist_eq, dist_eq_norm] at hN
  exact h.trans_lt hN

/-- Complete Erdős space has a point with infinitely many nonzero coordinates. -/
theorem exists_infinite_support : ∃ x : CompleteErdos, ∀ N, ∃ i ≥ N, x.val i ≠ 0 := by
  by_contra! h
  have hc : (univ : Set CompleteErdos).Countable := by
    apply (countable_iUnion countable_finiteStage).mono
    intro x _
    obtain ⟨N, hN⟩ := h x
    exact mem_iUnion.mpr ⟨N, hN⟩
  have hm := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
  rw [cardinal_mk] at hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

/-- Exchanging two coordinates moves a point by at most twice the sum of their sizes. -/
theorem dist_swapCoordinates_le (x : CompleteErdos) (i j : ℕ) :
    dist (swapCoordinates i j x) x ≤ 2 * (|x.val i| + |x.val j|) := by
  rw [Subtype.dist_eq, dist_eq_norm]
  change ‖exchange i j x - x.val‖ ≤ _
  unfold exchange
  rw [add_assoc, add_sub_cancel_left]
  apply (norm_add_le _ _).trans
  rw [lp.norm_single (by norm_num), lp.norm_single (by norm_num), Real.norm_eq_abs,
    Real.norm_eq_abs]
  linarith [abs_sub (x.val i) (x.val j), abs_sub (x.val j) (x.val i)]

private theorem escape (x : CompleteErdos) (hx : ∀ N, ∃ i ≥ N, x.val i ≠ 0)
    {K V : Set CompleteErdos} (hK : IsCompact K) (hV : IsOpen V) (hxV : x ∈ V) :
    ∃ f : CompleteErdos ≃ₜ CompleteErdos, f x ∈ V ∧ f x ∉ K := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV x hxV
  obtain ⟨N, hN⟩ := small_tail x (show 0 < ε / 4 by positivity)
  obtain ⟨i, hi, hi'⟩ := hx N
  have hi0 := abs_pos.mpr hi'
  obtain ⟨M, hM⟩ := small_tail x (show 0 < |x.val i| / 2 by positivity)
  let j (n : ℕ) := M + i + 1 + n
  let u (n : ℕ) := swapCoordinates i (j n) x
  by_contra! h
  have hu (n : ℕ) : u n ∈ K := by
    apply h
    apply hball
    rw [Metric.mem_ball]
    exact (dist_swapCoordinates_le x i (j n)).trans_lt
      (by linarith [hN i hi, hN (j n) (by unfold j; omega)])
  refine no_compact_separated_sequence hK u hu (|x.val i| / 2) (by positivity) ?_
  intro n m hnm
  have h1 : (u n).val (j n) = x.val i := by
    change exchange _ _ _ _ = _
    rw [exchange_apply, Equiv.swap_apply_right]
  have h2 : (u m).val (j n) = x.val (j n) := by
    change exchange _ _ _ _ = _
    rw [exchange_apply, Equiv.swap_apply_of_ne_of_ne (by unfold j; omega) (by unfold j; omega)]
  have hle := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
    ((u n).val - (u m).val) (j n)
  rw [lp.coeFn_sub, Pi.sub_apply, h1, h2, Real.norm_eq_abs] at hle
  rw [Subtype.dist_eq, dist_eq_norm]
  apply le_trans _ hle
  linarith [hM (j n) (by unfold j; omega), abs_sub_abs_le_abs_sub (x.val i) (x.val (j n))]

/-- Complete Erdős space does not have a compact-open topological homeomorphism group. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup CompleteErdos := by
  obtain ⟨x, hx⟩ := exists_infinite_support
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit x
  rintro z ⟨g, rfl⟩ K V hK hV hz
  obtain ⟨f, hf, hf'⟩ := escape x hx (hK.image g.symm.continuous)
    (hV.preimage g.continuous) hz
  exact ⟨g (f x), hf, fun hn ↦ hf' ⟨_, hn, g.symm_apply_apply _⟩, f.trans g, rfl⟩

end CompleteErdos

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.PolBaire
section _Consolidated_004

/-!
# A closed copy of Baire space in Pol's space

Prepending omega to each sequence makes membership in every extra subbasic open set
independent of the sequence. A coordinatewise retraction then gives a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Pol

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance : TopologicalSpace Level := ⊥
local instance : DiscreteTopology Level := ⟨rfl⟩

/-- The first infinite ordinal in the coordinate set. -/
def bound : Level := Ordinal.ToType.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩

/-- The finite ordinal attached to a natural number. -/
def digit (n : ℕ) : Level :=
  Ordinal.ToType.mk ⟨n, (Ordinal.natCast_lt_omega0 n).trans Ordinal.omega0_lt_omega_one⟩

private theorem digit_lt (n : ℕ) : digit n < bound :=
  Ordinal.ToType.mk.strictMono (Subtype.mk_lt_mk.mpr (Ordinal.natCast_lt_omega0 n))

private theorem digit_injective : Injective digit := by
  intro m n h
  have he : (m : Ordinal.{0}) = n :=
    congrArg Subtype.val (Ordinal.ToType.mk.injective h)
  exact Nat.cast_injective he

/-- Place the first infinite ordinal before a sequence of finite ordinals. -/
def baire (f : ℕ → ℕ) : Space :=
  ⟨fun n ↦ Nat.casesOn n bound (fun k ↦ digit (f k))⟩

private theorem continuous_baire : Continuous baire := by
  refine continuous_inf_rng.mpr ⟨continuous_induced_rng.mpr ?_, continuous_generateFrom_iff.mpr ?_⟩
  · apply continuous_pi
    rintro (_ | n)
    · exact continuous_const
    · change Continuous (fun f : ℕ → ℕ ↦ digit (f n))
      exact (continuous_of_discreteTopology (f := digit)).comp
        (show Continuous (fun f : ℕ → ℕ ↦ f n) from continuous_apply n)
  · rintro _ ⟨a, rfl⟩
    by_cases h : bound < a
    · have he : baire ⁻¹' initial a = univ := by
        apply eq_univ_of_forall
        intro f
        rintro (_ | n)
        · exact h
        · exact (digit_lt (f n)).trans h
      rw [he]
      exact isOpen_univ
    · have he : baire ⁻¹' initial a = ∅ := eq_empty_of_forall_notMem fun _ hf ↦ h (hf 0)
      rw [he]
      exact isOpen_empty

/-- The copy of Baire space with initial coordinate omega is closed. -/
theorem isClosedEmbedding_baire : IsClosedEmbedding baire := by
  have : SubmetrizableSpace Space := submetrizable
  let r : Space → ℕ → ℕ := fun x n ↦ invFun digit (x.coord (n + 1))
  have hr : Continuous r := by
    have hc : Continuous Space.coord :=
      continuous_inf_dom_left (t₂ := generateFrom (Set.range initial))
        (continuous_induced_dom (f := Space.coord) (t := inferInstance))
    apply continuous_pi
    intro n
    exact (continuous_of_discreteTopology (f := invFun digit)).comp
      ((continuous_apply (n + 1)).comp hc)
  have hi : LeftInverse r baire :=
    fun f ↦ funext fun n ↦ leftInverse_invFun digit_injective (f n)
  exact hi.isClosedEmbedding hr continuous_baire

/-- A closed subspace would inherit weak local compactness. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space :=
  fun _ ↦ BaireSpace.not_weaklyLocallyCompactSpace
    isClosedEmbedding_baire.weaklyLocallyCompactSpace

/-- Baire space cannot be a subspace of a scattered space. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Space := by
  intro h
  have hs := scatteredSpace_of_continuous_of_finite_preimage continuous_baire
    fun y ↦ (finite_singleton y).preimage isClosedEmbedding_baire.injective.injOn
  exact not_subsingleton ℕ (scatteredSpace_pi_nat_iff.mp hs)

/-- Local countability would make the Lindelöf copy of Baire space countable. -/
theorem not_locallyCountableSpace : ¬ LocallyCountableSpace Space := by
  intro h
  have := LocallyCountableSpace.of_embedding isClosedEmbedding_baire.isEmbedding
  have hle := Cardinal.mk_le_aleph0_iff.mpr (LocallyCountableSpace.countable (X := ℕ → ℕ))
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
    Cardinal.aleph0_power_aleph0] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

end
end TopologyByExample.Pol

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
section _Consolidated_005

/-!
# A rigid nowhere locally compact Polish space

From the product of Baire space with a rigid continuum, delete one point above each
member of a countable dense set of base points. Give the deleted points distinct
second coordinates. Each horizontal slice misses at most one base point, so the
projection is open. A compact neighbourhood in the product subspace would give a
compact neighbourhood in Baire space.

A homeomorphism between two full vertical fibers fixes the second coordinate by
rigidity. Baire category makes the points lying on full fibers, with images also on
full fibers, dense. Continuity now gives vertical-coordinate preservation everywhere.
The induced homeomorphism of the base preserves each deleted point's unique second
coordinate. It therefore fixes a dense set of base points.

Dijkstra, *A rigid space whose square is the Hilbert space*, Proc. Amer. Math. Soc.
93 (1985), 118–120, gives another example: a compact neighbourhood in his space
would yield one in its square. The proof here uses the project's rigid dendrite.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
noncomputable section

/-- Baire space `ℕ → ℕ`. -/
public abbrev B := ℕ → ℕ
variable {D : Type} [TopologicalSpace D]
/-- Punctured product `(B × D) \ {(b n, d n) | n : ℕ}`. -/
public abbrev X (b : ℕ → B) (d : ℕ → D) := (range fun n ↦ (b n,d n))ᶜ
private abbrev first {b : ℕ → B} {d : ℕ → D} (x : X b d) := x.val.1
private abbrev second {b : ℕ → B} {d : ℕ → D} (x : X b d) := x.val.2

private theorem regularBase (b : ℕ → B) : Dense (range b)ᶜ := by
  have hn : NowhereLocallyCompactSpace B := PolishSpaces.piNat_nowhereLocallyCompact
    (X := ℕ) (fun h ↦ Infinite.not_finite <| finite_of_compact_of_discrete (X := ℕ))
  have hd (n : ℕ) : Dense ({b n}ᶜ : Set B) :=
    dense_compl_singleton_iff_not_open.2 fun ho ↦ by
      have he := hn.out _ (isCompact_singleton (x := b n))
      simp [ho.interior_eq] at he
  have h := dense_iInter_of_isOpen (fun n ↦ isOpen_compl_singleton (x := b n)) hd
  simpa only [← compl_iUnion, iUnion_singleton_eq_range] using h

private theorem open_first (b : ℕ → B) (d : ℕ → D) (hd : Injective d) :
    IsOpenMap (first (b := b) (d := d)) := by
  intro S hS
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hS
  obtain ⟨U,V,hU,_,h1,h2,hUV⟩ := isOpen_prod_iff.1 hW x.val.1 x.val.2 hx
  let F := {z : B | (z, x.val.2) ∈ range fun n ↦ (b n, d n)}
  have hF : F.Subsingleton := by
    rintro _ ⟨n, hn⟩ _ ⟨m, hm⟩
    have he := hd ((congrArg Prod.snd hn).trans (congrArg Prod.snd hm).symm)
    subst m
    exact (congrArg Prod.fst hn).symm.trans (congrArg Prod.fst hm)
  have hxo : x.val.1 ∈ Fᶜ := x.property
  apply mem_of_superset (inter_mem (hU.mem_nhds h1) (hF.finite.isClosed.isOpen_compl.mem_nhds hxo))
  rintro z ⟨hz, he⟩
  exact ⟨⟨(z,x.val.2), he⟩, hUV ⟨hz,h2⟩, rfl⟩

private def row {b : ℕ → B} {d : ℕ → D} (q : B) (hq : q ∉ range b) (z : D) : X b d :=
  ⟨(q,z), fun ⟨n, hn⟩ ↦ hq ⟨n, congrArg Prod.fst hn⟩⟩

private theorem row_cont {b : ℕ → B} {d : ℕ → D} (q : B) (hq : q ∉ range b) :
    Continuous (row (d := d) q hq) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

private def refPt {b : ℕ → B} {d : ℕ → D} (o : D) (ho : o ∉ range d) (q : B) : X b d :=
  ⟨(q,o), fun ⟨n, hn⟩ ↦ ho ⟨n, congrArg Prod.snd hn⟩⟩

private theorem ref_cont {b : ℕ → B} {d : ℕ → D} (o : D) (ho : o ∉ range d) :
    Continuous (refPt (b := b) o ho) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem preserve_base {b : ℕ → B} {d : ℕ → D} (hd : Injective d)
    [PreconnectedSpace D] (o : D) (ho : o ∉ range d) (h : X b d ≃ₜ X b d) :
    ∀ x : X b d, first (h x) = first (h (refPt o ho (first x))) := by
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  let C := first (b := b) (d := d) ⁻¹' (range b)ᶜ
  have hc : Dense C := (regularBase b).preimage (open_first b d hd)
  apply congrFun (Continuous.ext_on hc (hp.comp h.continuous)
    ((hp.comp h.continuous).comp ((ref_cont o ho).comp hp)) ?_)
  intro x hx
  exact TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.continuous).comp
    (row_cont (d := d) (first x) hx)) (second x) o

private theorem vertical_at {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D] [RigidSpace D]
    (h : X b d ≃ₜ X b d) (x : X b d)
    (a : first x ∉ range b) (a' : first (h x) ∉ range b) : second (h x) = second x := by
  let i := row (d := d) (first x) a
  let j := row (d := d) (first (h x)) a'
  have hi := row_cont (d := d) (first x) a
  have hj := row_cont (d := d) (first (h x)) a'
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hs : Continuous (second (b := b) (d := d)) := continuous_snd.comp continuous_subtypeVal
  let f (z : D) := second (h (i z))
  let g (z : D) := second (h.symm (j z))
  have ef (z : D) : j (f z) = h (i z) := by
    apply Subtype.ext
    refine Prod.ext ?_ rfl
    exact TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.continuous).comp hi) (second x) z
  have eg (z : D) : i (g z) = h.symm (j z) := by
    apply Subtype.ext
    refine Prod.ext ?_ rfl
    have e := TotallyDisconnectedSpace.eq_of_continuous _ ((hp.comp h.symm.continuous).comp hj)
      (second (h x)) z
    change first (h.symm (h x)) = _ at e
    change first x = first (h.symm (j z))
    rw [h.symm_apply_apply] at e
    exact e
  let H : D ≃ₜ D := {
    toFun := f, invFun := g
    left_inv := fun z ↦ by change second (h.symm (j (f z))) = z; rw [ef, h.symm_apply_apply]; rfl
    right_inv := fun z ↦ by change second (h (i (g z))) = z; rw [eg, h.apply_symm_apply]; rfl
    continuous_toFun := (hs.comp h.continuous).comp hi
    continuous_invFun := (hs.comp h.symm.continuous).comp hj }
  exact congrArg (fun e : D ≃ₜ D ↦ e (second x)) (RigidSpace.out H)

private theorem vertical {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D]
    [T2Space D] [RigidSpace D] [BaireSpace (X b d)] (hd : Injective d) (h : X b d ≃ₜ X b d) :
    ∀ x, second (h x) = second x := by
  let C := first (b := b) (d := d) ⁻¹' (range b)ᶜ
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hs : Continuous (second (b := b) (d := d)) := continuous_snd.comp continuous_subtypeVal
  have hc : Dense C := (regularBase b).preimage (open_first b d hd)
  have hg : IsGδ C := (countable_range b).isGδ_compl.preimage hp
  have H : Dense (C ∩ h ⁻¹' C) := Dense.inter_of_Gδ hg (hg.preimage h.continuous) hc
    (hc.preimage h.isOpenMap)
  exact congrFun (Continuous.ext_on H (hs.comp h.continuous) hs
    fun x hx ↦ vertical_at h x hx.1 hx.2)

private theorem rigid {b : ℕ → B} {d : ℕ → D} [PreconnectedSpace D] [T2Space D]
    [RigidSpace D] [BaireSpace (X b d)] (hd : Injective d) (hb : Dense (range b))
    (o : D) (ho : o ∉ range d) : RigidSpace (X b d) := by
  constructor
  intro h
  let k (h : X b d ≃ₜ X b d) (q : B) := first (h (refPt o ho q))
  have hp : Continuous (first (b := b) (d := d)) := continuous_fst.comp continuous_subtypeVal
  have hk (h : X b d ≃ₜ X b d) : Continuous (k h) := (hp.comp h.continuous).comp (ref_cont o ho)
  have hh (h : X b d ≃ₜ X b d) (x : X b d) : first (h x) = k h (first x) :=
    preserve_base hd o ho h x
  have hi (h : X b d ≃ₜ X b d) (q : B) : k h.symm (k h q) = q := by
    simpa [k, refPt] using (hh h.symm (h (refPt o ho q))).symm
  have fixed (n : ℕ) : k h (b n) = b n := by
    by_contra hn
    have hm : (k h (b n), d n) ∈ (X b d : Set (B × D)) := by
      rintro ⟨m, hm⟩
      obtain rfl : m = n := hd (congrArg Prod.snd hm)
      exact hn (congrArg Prod.fst hm).symm
    let z : X b d := ⟨_, hm⟩
    have h1 : first (h.symm z) = b n := (hh _ _).trans (hi _ _)
    have h2 : second (h.symm z) = d n := vertical hd h.symm z
    exact (h.symm z).property ⟨n, (Prod.ext h1 h2).symm⟩
  have H : k h = id := Continuous.ext_on hb (hk _) continuous_id
    (by rintro _ ⟨n,rfl⟩; exact fixed n)
  apply Homeomorph.ext
  intro x
  apply Subtype.ext
  exact Prod.ext ((hh _ _).trans (congrFun H _)) (vertical hd h x)

/-- Chosen injective sequence in `RigidDendrite` avoiding one point. -/
public noncomputable def fiberSeq : ℕ → RigidDendrite :=
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  fun n ↦ Infinite.natEmbedding RigidDendrite (n + 1)

private noncomputable def fiberAvoid : RigidDendrite :=
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  Infinite.natEmbedding RigidDendrite 0

private theorem fiberSeq_injective : Injective fiberSeq := by
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  exact (Infinite.natEmbedding RigidDendrite).injective.comp Nat.succ_injective

private theorem fiberAvoid_notMem : fiberAvoid ∉ range fiberSeq := by
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : Nontrivial RigidDendrite := RigidDendrite.nontrivial
  have : Infinite RigidDendrite := infinite_univ_iff.1
    (IsPreconnected.infinite_of_nontrivial isPreconnected_univ nontrivial_univ)
  rintro ⟨n, hn⟩
  exact Nat.succ_ne_zero n ((Infinite.natEmbedding RigidDendrite).injective hn)

private theorem exists_dense_baire_seq : ∃ b : ℕ → B, Dense (range b) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense B
  have : Countable S := hSc.to_subtype
  have : Infinite S := hSd.infinite.to_subtype
  obtain ⟨u⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ u, by simpa [range_comp, u.surjective.range_eq] using hSd⟩

/-- Chosen dense sequence in Baire space `ℕ → ℕ`. -/
public noncomputable def baseSeq : ℕ → B := exists_dense_baire_seq.choose

private theorem baseSeq_dense : Dense (range baseSeq) := exists_dense_baire_seq.choose_spec

/-- The product of Baire space and the rigid dendrite with one point deleted above each member
of a countable dense set of base points, at distinct vertical coordinates. -/
public abbrev Space : Type := X baseSeq fiberSeq

/-- `Space` is Polish. -/
public theorem polishSpace : PolishSpace Space := by
  have : PolishSpace RigidDendrite := RigidDendrite.polishSpace
  exact (countable_range _).isGδ_compl.polishSpace

/-- `Space` is separable. -/
public theorem separableSpace : SeparableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Space :=
  let := polishSpace; inferInstance

/-- `Space` is nowhere locally compact. -/
public theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace Space := by
  have hn := PolishSpaces.piNat_nowhereLocallyCompact (X := ℕ)
    (fun h ↦ Infinite.not_finite <| finite_of_compact_of_discrete (X := ℕ))
  constructor
  intro K hK
  have hp : Continuous (first (b := baseSeq) (d := fiberSeq)) :=
    continuous_fst.comp continuous_subtypeVal
  have hi := isOpenMap_iff_image_interior.1 (open_first baseSeq fiberSeq fiberSeq_injective) K
  rw [hn.out _ (hK.image hp)] at hi
  exact eq_empty_iff_forall_notMem.2 fun x hx ↦ hi (mem_image_of_mem _ hx)

/-- `Space` is rigid. -/
public theorem rigidSpace : RigidSpace Space := by
  have : PolishSpace Space := polishSpace
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  exact rigid fiberSeq_injective baseSeq_dense fiberAvoid fiberAvoid_notMem

/-- `Space` is nonempty. -/
public theorem nonemptySpace : Nonempty Space := ⟨refPt fiberAvoid fiberAvoid_notMem 0⟩

/-- `Space` is not discrete. -/
public theorem not_discreteTopology : ¬ DiscreteTopology Space := by
  intro hd
  obtain ⟨x⟩ := nonemptySpace
  have := nowhereLocallyCompactSpace
  exact (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := Space)).false x

/-- `Space` is not connected, because it projects onto Baire space. -/
public theorem not_preconnectedSpace : ¬ PreconnectedSpace Space := by
  intro h
  have : ConnectedSpace Space := ⟨nonemptySpace⟩
  let U : Set Space := {x | first x 0 = 0}
  have hUcl : IsClopen U :=
    (isClopen_discrete ({0} : Set ℕ)).preimage
      ((continuous_apply (0 : ℕ)).comp (continuous_fst.comp continuous_subtypeVal))
  have hne : U.Nonempty := ⟨refPt fiberAvoid fiberAvoid_notMem (fun _ ↦ 0), rfl⟩
  have hnu : U ≠ univ := fun hu ↦ by
    have h1 : refPt fiberAvoid fiberAvoid_notMem (fun _ ↦ 1) ∈ U := hu.symm ▸ trivial
    exact Nat.one_ne_zero h1
  exact hnu (IsClopen.eq_univ hUcl hne)

/-- A rigid, nowhere locally compact, nonempty Polish space. -/
public theorem exists_example : ∃ (T : Type) (_ : TopologicalSpace T),
    PolishSpace T ∧ NowhereLocallyCompactSpace T ∧ RigidSpace T ∧ Nonempty T :=
  ⟨Space, inferInstance, polishSpace, nowhereLocallyCompactSpace, rigidSpace, nonemptySpace⟩

end
end TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.SplitIntervalPseudoArc
section _Consolidated_006

/-!
# Copies of the pseudo-arc parametrized by the split interval

In the product of the split interval and the pseudo-arc, collapse the fibre
over the origin of the pseudo-arc to a point. Each copy of the pseudo-arc
meets that point, so the resulting compact Hausdorff space is connected.
Every path has constant height and is constant within its fibre. The other
fibres are copies of the split interval, which obstruct metrizability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
namespace TopologyByExample.SplitIntervalPseudoArc

open SuslinCantorCone

/-- The chosen height of the collapsed fibre is the origin of the planar pseudo-arc. -/
local instance origin : Bot PseudoArcConstruction.Space :=
  ⟨⟨(0, 0), PseudoArcConstruction.zero_mem_carrier⟩⟩

/-- The quotient of the split interval times the pseudo-arc by the fibre over the origin. -/
abbrev Space := Cone DoubleArrow PseudoArcConstruction.Space

private theorem height_surjective :
    Function.Surjective (height : Space → PseudoArcConstruction.Space) :=
  fun p ↦ ⟨collapse _ _ (Classical.arbitrary DoubleArrow, p), height_collapse _⟩

/-- The product of the split interval and the pseudo-arc maps onto the bouquet. -/
theorem separableSpace : SeparableSpace Space := by
  have h : Function.Surjective (collapse DoubleArrow PseudoArcConstruction.Space) :=
    ClosedSetCollapse.surjective ⟨(Classical.arbitrary DoubleArrow,
      (⊥ : PseudoArcConstruction.Space)), rfl⟩
  exact h.denseRange.separableSpace continuous_collapse

instance instNontrivial : Nontrivial Space := height_surjective.nontrivial

/-- A countable set misses some entire punctured copy of the pseudo-arc. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  rintro ⟨D, hc, hd⟩
  let index : Space → DoubleArrow :=
    OnePoint.rec (Classical.arbitrary DoubleArrow) (fun p ↦ p.val.1)
  obtain ⟨d, hd'⟩ : ∃ d, d ∉ index '' D := by
    by_contra! h
    exact DoubleArrow.not_countable (countable_univ_iff.mp
      ((hc.image index).mono fun i _ ↦ h i))
  let f : PseudoArcConstruction.Space → Space := fun p ↦ collapse _ _ (d, p)
  have ht : IsTotallyDisconnected ({⊥}ᶜ : Set PseudoArcConstruction.Space) := by
    intro S hS hconn
    have hsub : f '' S ⊆ Dᶜ := by
      rintro _ ⟨p, hp, rfl⟩ h
      let y : ↥(bottomFiber DoubleArrow PseudoArcConstruction.Space)ᶜ := ⟨(d, p), hS hp⟩
      have he : f p = (y : Space) := (ClosedSetCollapse.collapse_eq_coe_iff _ _ y).mpr rfl
      exact hd' ⟨f p, h, by rw [he]; rfl⟩
    have hs := hd _ hsub (hconn.image f (continuous_radial d).continuousOn)
    intro x hx y hy
    have e : f x = f y := hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    simpa only [f, height_collapse] using congrArg height e
  have : HasDispersionPoint PseudoArcConstruction.Space := { exists_point := ⟨⊥, ht⟩ }
  exact PseudoArcConstruction.not_biconnected inferInstance

instance instTotallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  let := PseudoArcConstruction.totallyPathDisconnectedSpace
  infer_instance

instance instPerfectlyNormalSpace : PerfectlyNormalSpace Space := by
  let : PerfectlyNormalSpace (PseudoArcConstruction.Space × DoubleArrow) :=
    perfectlyNormalSpace_prod
  exact perfectlyNormalSpace_image (continuous_collapse.comp continuous_swap)
    ((ClosedSetCollapse.surjective
      ⟨(Classical.arbitrary DoubleArrow, (⊥ : PseudoArcConstruction.Space)), rfl⟩).comp
      (Equiv.prodComm _ _).surjective)

/-- Local connectedness would descend along the quotient map onto the pseudo-arc. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  exact PseudoArcConstruction.not_locallyConnectedSpace
    (IsQuotientMap.of_surjective_continuous height_surjective
      continuous_height).isCoinducing.locallyConnectedSpace

/-- Each fibre away from the collapsed point contains an embedded split interval. -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := exists_ne (⊥ : PseudoArcConstruction.Space)
  let level (d : DoubleArrow) : ↥(bottomFiber DoubleArrow PseudoArcConstruction.Space)ᶜ :=
    ⟨(d, p), hp⟩
  have hc : Continuous level :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  have he := hc.isClosedEmbedding fun d e hde ↦ congrArg (fun z ↦ z.val.1) hde
  exact DoubleArrow.not_metrizableSpace
    (OnePoint.isOpenEmbedding_coe.isEmbedding.comp he.isEmbedding).metrizableSpace

end TopologyByExample.SplitIntervalPseudoArc

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.TopologistsSineCurveChain
section _Consolidated_007

/-!
# TBE-OP-4919: a locally compact noncompact Polish space with the fixed-point property

We disprove `FrontierMined.SharpnessPolishLocallyCompactNonCompactNotFppNoLc`: dropping local
connectedness, a noncompact locally compact Polish space can have the fixed-point property.

Join a sequence of closed topologist's sine curves end to end, inside the countable power of
the curve, choosing the graph endpoint as the left endpoint precisely at the square indices.
The two path components of each curve are asymmetric: the graph is dense and the vertical
interval is closed. Using the fixed-point property of each curve, a fixed-point-free self-map
would have to move every joint forward by an eventually constant number of blocks, and the
growing gaps between the squares rule out every such shift.

The construction and proof were proposed by OpenAI's Codex; no published source recording this
example was found. It is not claimed as new.

The countable dispersion set and nonopen orbit arguments were added by OpenAI Codex (GPT-6)
under the direction of Evgenii Pavlov.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/
public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.TopologistsSineCurveChain

/-- One closed topologist's sine curve block in the chain. -/
public abbrev Block := ClosedTopologistsSineCurve
private abbrev tip := ClosedTopologistsSineCurve.one
private abbrev foot := ClosedTopologistsSineCurve.origin

private theorem not_joined_ends : ¬ Joined tip foot := by
  rw [ClosedTopologistsSineCurve.joined_iff]
  simp [ClosedTopologistsSineCurve.one, ClosedTopologistsSineCurve.origin]

private theorem dense_graph : Dense {x : Block | Joined tip x} := by
  intro x
  apply closure_subtype.mpr
  have hsub : SineCurves.graph ⊆ Subtype.val '' {x : Block | Joined tip x} := by
    intro y hy
    refine ⟨⟨y, Or.inl hy⟩, (ClosedTopologistsSineCurve.joined_iff _ _).mpr ?_, rfl⟩
    have hpos := (SineCurves.of_mem_graph hy).1.1
    change ((1 : ℝ) = 0 ↔ y.1 = 0)
    simp [hpos.ne']
  apply closure_mono hsub
  rw [SineCurves.closure_graph]
  exact x.property

private def Square (n : ℕ) : Prop := ∃ r : ℕ, r * r = n

private def left (n : ℕ) : Block := by
  classical exact if Square n then tip else foot

private def right (n : ℕ) : Block := by
  classical exact if Square n then foot else tip

private theorem ends_not_joined (n : ℕ) : ¬ Joined (left n) (right n) := by
  by_cases h : Square n
  · simpa [left, right, h] using not_joined_ends
  · simpa [left, right, h] using fun hj : Joined foot tip ↦ not_joined_ends hj.symm

private theorem ends_ne (n : ℕ) : left n ≠ right n := fun he ↦
  ends_not_joined n (he ▸ Joined.refl _)

/-- Ambient countable product of closed topologist's sine curves. -/
public abbrev Ambient := ℕ → Block

/-- A coordinate still short of its right endpoint fixes every later coordinate on the left. -/
public def chain : Set Ambient :=
  {z | ∀ i j : ℕ, i < j → z i = right i ∨ z j = left j}

private theorem closed_chain : IsClosed chain := by
  simp only [chain, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

/-- Carrier of the sine-curve chain inside the countable product. -/
public def carrier : Set Ambient := chain ∩ {right}ᶜ
/-- A chain of closed topologist's sine curves joined end to end. -/
public abbrev Space := ↥carrier

public instance : IsCompletelyMetrizableSpace Space := by
  have : IsCompletelyMetrizableSpace Block := ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  exact (closed_chain.isGδ.inter isOpen_compl_singleton.isGδ).isCompletelyMetrizableSpace

public instance : LocallyCompactSpace Space :=
  (closed_chain.isLocallyClosed.inter isOpen_compl_singleton.isLocallyClosed).locallyCompactSpace

private def coord (n : ℕ) (z : Space) : Block := z.val n

private theorem continuous_coord (n : ℕ) : Continuous (coord n) :=
  (continuous_apply n).comp continuous_subtypeVal

private def insertAt (n : ℕ) (x : Block) (i : ℕ) : Block :=
  if i < n then right i else if i = n then x else left i

private def block (n : ℕ) (x : Block) : Space := by
  refine ⟨insertAt n x, fun i j hij ↦ ?_, ?_⟩
  · by_cases hi : i < n
    · exact Or.inl (ite_eq_left hi)
    · exact Or.inr (by simp [insertAt, show ¬ j < n by omega, show j ≠ n by omega])
  · intro he
    have h := congrFun (show insertAt n x = right from he) (n + 1)
    exact ends_ne _ (by simpa [insertAt] using h)

private theorem continuous_block (n : ℕ) : Continuous (block n) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  change Continuous fun x ↦ insertAt n x i
  rcases lt_trichotomy i n with h | rfl | h
  · simpa only [insertAt, h, ite_true] using
      (continuous_const : Continuous fun _ : Block ↦ right i)
  · simp only [insertAt, lt_self_iff_false, ite_false, ite_true]
    exact continuous_id
  · simpa [insertAt, h.not_gt, h.ne'] using
      (continuous_const : Continuous fun _ : Block ↦ left i)

private def joint (n : ℕ) := block n (left n)

private theorem joint_coord (n i : ℕ) : coord i (joint n) = if i < n then right i else left i := by
  change insertAt n (left n) i = _
  by_cases h : i = n <;> simp [insertAt, h]

private theorem block_right (n : ℕ) : block n (right n) = joint (n + 1) := by
  apply Subtype.ext
  funext i
  change insertAt n (right n) i = coord i (joint (n + 1))
  rw [joint_coord]
  rcases lt_trichotomy i n with h | rfl | h
  · simp [insertAt, h, h.le]
  · simp [insertAt]
  · simp [insertAt, h.not_gt, h.not_ge, h.ne']

private theorem coord_block (n : ℕ) (x : Block) : coord n (block n x) = x := by
  simp [coord, block, insertAt]

/-- The chain of sine curves is not compact. -/
public theorem not_compact : ¬ CompactSpace Space := by
  intro h
  have hc : IsClosed carrier := (isCompact_iff_compactSpace.mpr h).isClosed
  have ht : Tendsto (fun n ↦ (joint n).val) atTop (𝓝 right) := by
    refine tendsto_pi_nhds.mpr fun i ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (joint_coord n i).trans (ite_eq_left hn) |>.symm
  exact (hc.mem_of_tendsto ht (.of_forall fun n ↦ (joint n).property)).2 rfl

private theorem ordered {i j : ℕ} (z : Space) (hij : i < j) :
    coord i z = right i ∨ coord j z = left j := z.property.1 i j hij

private theorem exists_left_component (z : Space) : ∃ i, ¬ Joined (coord i z) (right i) := by
  by_contra! h
  apply z.property.2
  funext i
  exact (ordered z (Nat.lt_succ_self i)).resolve_right fun he ↦
    ends_not_joined _ (he ▸ h (i + 1))

/-- First coordinate outside the path component of its right endpoint. -/
private def label (z : Space) : ℕ := by
  classical exact Nat.find (exists_left_component z)

private theorem label_spec (z : Space) : ¬ Joined (coord (label z) z) (right (label z)) := by
  classical exact Nat.find_spec (exists_left_component z)

private theorem joined_of_lt_label {i : ℕ} {z : Space} (hi : i < label z) :
    Joined (coord i z) (right i) := by
  classical exact not_not.mp (Nat.find_min (exists_left_component z) hi)

private theorem coord_after {i : ℕ} {z : Space} (hi : label z < i) : coord i z = left i :=
  (ordered z hi).resolve_left fun he ↦ label_spec z (he ▸ Joined.refl _)

private theorem coord_before {i : ℕ} {z : Space} (hi : i + 1 < label z) :
    coord i z = right i :=
  (ordered z (Nat.lt_succ_self i)).resolve_right fun he ↦
    ends_not_joined _ (he ▸ joined_of_lt_label hi)

private theorem label_eq_of_joined {x y : Space} (h : Joined x y) : label x = label y := by
  have hcoord (i : ℕ) := h.map (continuous_coord i)
  rcases lt_trichotomy (label x) (label y) with hlt | hEq | hgt
  · exact (label_spec x ((hcoord _).trans (joined_of_lt_label hlt))).elim
  · exact hEq
  · exact (label_spec y ((hcoord _).symm.trans (joined_of_lt_label hgt))).elim

private theorem on_dense_component {g : Block → Space} (hg : Continuous g)
    (x : Block) (hx : Joined tip x) : label (g tip) = label (g x) :=
  label_eq_of_joined (hx.map hg)

private theorem image_coord_after {g : Block → Space} (hg : Continuous g) {i : ℕ}
    (hi : label (g tip) < i) (x : Block) : coord i (g x) = left i := by
  apply closure_minimal (s := {x : Block | Joined tip x}) _
    (isClosed_eq ((continuous_coord i).comp hg) continuous_const) (dense_graph x)
  exact fun y hy ↦ coord_after ((on_dense_component hg y hy) ▸ hi)

private theorem image_coord_before {g : Block → Space} (hg : Continuous g) {i : ℕ}
    (hi : i + 1 < label (g tip)) (x : Block) : coord i (g x) = right i := by
  apply closure_minimal (s := {x : Block | Joined tip x}) _
    (isClosed_eq ((continuous_coord i).comp hg) continuous_const) (dense_graph x)
  exact fun y hy ↦ coord_before ((on_dense_component hg y hy) ▸ hi)

/-- The graph is dense, so the coordinates fixed on its image stay fixed on the whole block.
Only a neighboring label can occur on the vertical segment. -/
private theorem image_label_bounds {g : Block → Space} (hg : Continuous g) (x : Block) :
    label (g x) ≤ label (g tip) + 1 ∧ label (g tip) ≤ label (g x) + 1 := by
  constructor
  · by_contra! h
    have he := image_coord_after hg (Nat.lt_succ_self (label (g tip))) x
    exact ends_not_joined _ (he ▸ joined_of_lt_label h)
  · by_contra! h
    have he := image_coord_before hg h x
    exact label_spec (g x) (he.symm ▸ Joined.refl _)

private theorem eq_block_of_interior {n : ℕ} {x : Block} {z : Space} (hx : coord n z = x)
    (hl : x ≠ left n) (hr : x ≠ right n) : z = block n x := by
  apply Subtype.ext
  funext i
  change coord i z = insertAt n x i
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa only [insertAt, hi, ite_true] using
      (ordered z hi).resolve_right (hx ▸ hl)
  · simpa [insertAt] using hx
  · simpa [insertAt, hi.not_gt, hi.ne'] using (ordered z hi).resolve_left (hx ▸ hr)

private theorem eq_joint {n : ℕ} {z : Space} (hbefore : ∀ i < n, coord i z = right i)
    (hat : coord n z = left n) : z = joint n := by
  apply Subtype.ext
  funext i
  change coord i z = coord i (joint n)
  rw [joint_coord]
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa [hi] using hbefore i hi
  · simpa using hat
  · simpa [hi.not_gt] using (ordered z hi).resolve_left (hat ▸ ends_ne n)

/-- A fixed-point-free map must send each joint strictly past itself. The fixed point of the
coordinate self-map of one block can only be its right endpoint. -/
private theorem moves_forward {f : Space → Space} (hf : Continuous f) (hm : ∀ z, f z ≠ z)
    (n : ℕ) : coord n (f (joint n)) ≠ left n := by
  induction n with
  | zero =>
    exact fun h ↦ hm _ (eq_joint (fun i hi ↦ (Nat.not_lt_zero i hi).elim) h)
  | succ n ih =>
    let g := f ∘ block n
    have hg : Continuous g := hf.comp (continuous_block n)
    obtain ⟨x, hx⟩ := PolishSpaces.closedSineCurve_fixedPointProperty.out (coord n ∘ g)
      ((continuous_coord n).comp hg)
    change coord n (g x) = x at hx
    have hl : x ≠ left n := by
      rintro rfl
      exact ih hx
    have hr : x = right n := by
      by_contra h
      exact hm _ (eq_block_of_interior hx hl h)
    have hprev : coord n (f (joint (n + 1))) = right n := by
      simpa only [hr, g, Function.comp_apply, block_right] using hx
    intro hat
    apply hm _
    refine eq_joint ?_ hat
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
    · exact (ordered _ hlt).resolve_right (hprev ▸ (ends_ne n).symm)
    · exact hprev

private theorem label_step {f : Space → Space} (hf : Continuous f) (n : ℕ) :
    label (f (joint (n + 1))) ≤ label (f (joint n)) + 1 := by
  let g := f ∘ block n
  have hg : Continuous g := hf.comp (continuous_block n)
  change label (f (joint (n + 1))) ≤ label (g (left n)) + 1
  rw [← block_right]
  change label (g (right n)) ≤ label (g (left n)) + 1
  by_cases hn : Square n
  · simpa only [left, hn, ite_true] using (image_label_bounds hg (right n)).1
  · simpa only [right, hn, ite_false] using (image_label_bounds hg (left n)).2

/-- If c(n) ≥ n and c(n+1) ≤ c(n)+1, then c(n) − n is eventually constant. -/
private theorem eventually_shift {c : ℕ → ℕ} (hl : ∀ n, n ≤ c n)
    (hs : ∀ n, c (n + 1) ≤ c n + 1) : ∃ N k, ∀ n ≥ N, c n = n + k := by
  let d (n : ℕ) := c n - n
  have hd : Antitone d := antitone_nat_of_succ_le fun n ↦ by
    dsimp [d]
    have := hs n
    omega
  obtain ⟨N, hN⟩ := Nat.sInf_mem (range_nonempty d)
  refine ⟨N, d N, fun n hn ↦ ?_⟩
  have hle : d N ≤ d n := hN ▸ Nat.sInf_le (mem_range_self n)
  have he := hle.antisymm (hd hn)
  have hcn := hl n
  dsimp [d] at he ⊢
  omega

private theorem not_square_add {m k : ℕ} (hk : 0 < k) (hkm : k ≤ m) :
    ¬ Square (m * m + k) := by
  rintro ⟨r, hr⟩
  by_cases h : r ≤ m
  · have hle := Nat.mul_le_mul h h
    omega
  · have hle := Nat.mul_le_mul (show m + 1 ≤ r by omega) (show m + 1 ≤ r by omega)
    nlinarith

private theorem not_joined_tip_iff (x : Block) : ¬ Joined x tip ↔ x.val.1 = 0 := by
  simp [ClosedTopologistsSineCurve.joined_iff, ClosedTopologistsSineCurve.one]

/-- The chain of sine curves has the fixed-point property. -/
public theorem fixedPoint : FixedPointProperty Space := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! hm
  have hmove := moves_forward hf hm
  let c (n : ℕ) := label (f (joint n))
  have hle (n : ℕ) : n ≤ c n := by
    by_contra! hn
    exact hmove n (coord_after hn)
  obtain ⟨N, k, hshift⟩ := eventually_shift hle (label_step hf)
  let m := N + k + 1
  let n := m * m
  have hn : N ≤ n := by
    have h := Nat.le_mul_self m
    dsimp [n, m] at *
    omega
  have hs : Square n := ⟨m, rfl⟩
  let g := f ∘ block n
  have hg : Continuous g := hf.comp (continuous_block n)
  have htip : g tip = f (joint n) := by simp [g, joint, left, hs]
  have hend : g (right n) = f (joint (n + 1)) := by simp [g, block_right]
  have hc : label (g tip) = n + k := htip ▸ hshift n hn
  cases k with
  | zero =>
    have hi : label (g tip) < n + 1 := by omega
    have h := image_coord_after hg hi (right n)
    exact hmove (n + 1) (hend ▸ h)
  | succ k =>
    let j := n + (k + 1)
    have hj : ¬ Square j := not_square_add (Nat.succ_pos _) (by dsimp [m]; omega)
    have hright : right j = tip := by simp [right, hj]
    have haxis (x : Block) (hx : Joined tip x) : (coord j (g x)).val.1 = 0 := by
      have he : label (g x) = j := (on_dense_component hg x hx).symm.trans hc
      have h := label_spec (g x)
      rw [he, hright] at h
      exact (not_joined_tip_iff _).mp h
    have hall (x : Block) : (coord j (g x)).val.1 = 0 := by
      apply closure_minimal (s := {x : Block | Joined tip x}) _
        (isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp
          ((continuous_coord j).comp hg))) continuous_const) (dense_graph x)
      exact fun y hy ↦ haxis y hy
    have hnext : j < label (g (right n)) := by
      rw [hend]
      change j < c (n + 1)
      rw [hshift _ (by omega)]
      dsimp [j]
      omega
    have hjr := joined_of_lt_label hnext
    rw [hright] at hjr
    exact (not_joined_tip_iff _).mpr (hall (right n)) hjr

/-- The chain of sine curves is separable. -/
public theorem separableSpace : SeparableSpace Space := inferInstance

/-- The chain of sine curves is not path-connected, because its zeroth coordinate projects onto
the closed topologist's sine curve. -/
public theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace Space := by
  intro h
  obtain ⟨γ⟩ := h.joined (block 0 tip) (block 0 foot)
  have hjb : Joined tip foot :=
    ⟨(γ.map (continuous_coord 0)).cast (by simp [coord, block, insertAt])
      (by simp [coord, block, insertAt])⟩
  exact (not_joined_tip_iff foot).mpr (by simp [foot, ClosedTopologistsSineCurve.origin]) hjb.symm

private theorem block_of_ne_ends {x : Space} {n : ℕ}
    (hl : coord n x ≠ left n) (hr : coord n x ≠ right n) :
    block n (coord n x) = x := by
  apply Subtype.ext
  funext i
  change insertAt n (coord n x) i = coord i x
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa [insertAt, hi] using ((ordered x hi).resolve_right hl).symm
  · simp [insertAt]
  · simpa [insertAt, hi.not_gt, hi.ne'] using ((ordered x hi).resolve_left hr).symm

private theorem blocks_cover (x : Space) : ∃ n, x ∈ range (block n) := by
  classical
  have ex : ∃ n, coord n x ≠ right n := by
    by_contra! h
    exact x.property.2 (funext h)
  let n := Nat.find ex
  have hn : coord n x ≠ right n := Nat.find_spec ex
  refine ⟨n, coord n x, Subtype.ext (funext fun i ↦ ?_)⟩
  change insertAt n (coord n x) i = coord i x
  rcases lt_trichotomy i n with hi | rfl | hi
  · simpa [insertAt, hi] using (not_not.mp (Nat.find_min ex hi)).symm
  · simp [insertAt]
  · simpa [insertAt, hi.not_gt, hi.ne'] using ((ordered x hi).resolve_left hn).symm

/-- Removing the joints and a countable dispersion set from each block totally
disconnects the chain. Any connected set left over must stay in one block. -/
public theorem hasCountableDispersionSet : HasCountableDispersionSet Space := by
  obtain ⟨D, hc, hd⟩ := PolishSpaces.closedSineCurve_hasCountableDispersionSet.exists_set
  let E (n : ℕ) : Set Block := insert (left n) (insert (right n) D)
  let S := ⋃ n, block n '' E n
  refine ⟨S, countable_iUnion fun n ↦ ((hc.insert (right n)).insert (left n)).image _,
    fun s hs hconn x hx y hy ↦ ?_⟩
  obtain ⟨n, t, ht⟩ := blocks_cover x
  let U : Set Space := {z | coord n z ≠ left n ∧ coord n z ≠ right n}
  have hU : IsOpen U := (isOpen_ne_fun (continuous_coord n) continuous_const).inter
    (isOpen_ne_fun (continuous_coord n) continuous_const)
  have outside {z : Space} (hz : z ∈ s) {b : Block} (hb : block n b = z) : b ∉ E n := by
    intro h
    exact hs hz (mem_iUnion.mpr ⟨n, b, h, hb⟩)
  have interior_of_mem {z : Space} (hz : z ∈ s) (hb : z ∈ range (block n)) : z ∈ U := by
    obtain ⟨b, rfl⟩ := hb
    have hn := outside hz rfl
    simpa [U, E, coord_block] using (show b ≠ left n ∧ b ≠ right n from
      ⟨fun h ↦ hn (Or.inl h), fun h ↦ hn (Or.inr (Or.inl h))⟩)
  have closedBlock : IsClosed (range (block n)) := (isCompact_range (continuous_block n)).isClosed
  have hstay : s ⊆ U := hconn.subset_left_of_subset_union hU closedBlock.isOpen_compl
    (Set.disjoint_left.mpr fun z hz hn ↦ hn ⟨_, block_of_ne_ends hz.1 hz.2⟩)
    (fun z hz ↦ (em (z ∈ range (block n))).imp (interior_of_mem hz) id)
    ⟨x, hx, interior_of_mem hx ⟨t, ht⟩⟩
  have him : coord n '' s ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hD
    have hi := hstay hz
    exact outside hz (block_of_ne_ends hi.1 hi.2) (Or.inr (Or.inr hD))
  have eq := hd _ him (hconn.image _ (continuous_coord n).continuousOn)
    ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  have h₁ := hstay hx
  have h₂ := hstay hy
  exact (block_of_ne_ends h₁.1 h₁.2).symm.trans
    ((congrArg (block n) eq).trans (block_of_ne_ends h₂.1 h₂.2))

/-- The orbit of the foot of the first block is not open. Every neighbourhood of the foot
meets the open graph branch, but the foot cannot be joined to any point of that branch. -/
public theorem exists_nonopen_orbit :
    ∃ p : Space, ¬IsOpen {z : Space | ∃ e : Space ≃ₜ Space, e p = z} := by
  let p := block 0 foot
  let q := block 0 tip
  let U : Set Space := {z | 0 < (coord 0 z).val.1}
  have hU : IsOpen U := isOpen_lt continuous_const
    (continuous_fst.comp (continuous_subtypeVal.comp (continuous_coord 0)))
  have hright : right 0 = foot := by simp [right, Square]
  have hbranch {z : Space} (hz : z ∈ U) : Joined q z := by
    change 0 < (coord 0 z).val.1 at hz
    have hr : coord 0 z ≠ right 0 := by
      rw [hright]
      intro he
      simp [he, foot, ClosedTopologistsSineCurve.origin] at hz
    have he : z = block 0 (coord 0 z) := by
      apply Subtype.ext
      funext i
      change coord i z = insertAt 0 (coord 0 z) i
      cases i with
      | zero => simp [insertAt]
      | succ i => simpa [insertAt] using (ordered z (Nat.zero_lt_succ i)).resolve_left hr
    have hj : Joined tip (coord 0 z) := (ClosedTopologistsSineCurve.joined_iff _ _).mpr (by
      simp [tip, ClosedTopologistsSineCurve.one, hz.ne'])
    exact he ▸ hj.map (continuous_block 0)
  have hpq : ¬ Joined q p := by
    intro hj
    apply not_joined_ends
    simpa only [q, p, coord_block] using hj.map (continuous_coord 0)
  have hcl : p ∈ closure U := by
    have him : block 0 '' {x : Block | Joined tip x} ⊆ U := by
      rintro _ ⟨x, hx, rfl⟩
      change 0 < (coord 0 (block 0 x)).val.1
      rw [coord_block]
      have hx0 : x.val.1 ≠ 0 := by
        have he := (ClosedTopologistsSineCurve.joined_iff _ _).mp hx
        simpa [tip, ClosedTopologistsSineCurve.one] using he
      exact lt_of_le_of_ne (ClosedTopologistsSineCurve.fst_nonneg x.property) hx0.symm
    exact closure_mono him (mem_closure_image (continuous_block 0).continuousAt (dense_graph foot))
  refine ⟨p, fun hopen ↦ ?_⟩
  obtain ⟨z, ⟨e, he⟩, hz⟩ := mem_closure_iff.mp hcl _ hopen ⟨Homeomorph.refl _, rfl⟩
  obtain ⟨w, hw, hwU⟩ := mem_closure_iff.mp hcl (e ⁻¹' U) (hU.preimage e.continuous)
    (show e p ∈ U from he ▸ hz)
  have hj : Joined (e p) (e w) := (hbranch (he ▸ hz)).symm.trans (hbranch hw)
  have hpw : Joined p w := by simpa using hj.map e.symm.continuous
  exact hpq ((hbranch hwU).trans hpw.symm)

end TopologyByExample.Spaces.TopologistsSineCurveChain

end

end _Consolidated_007
