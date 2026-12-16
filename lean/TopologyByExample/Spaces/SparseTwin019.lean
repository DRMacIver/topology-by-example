/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.IndecomposableInverseLimits

/-!
# `TopologyByExample.Spaces.SparseTwin019`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Spaces.DyadicSolenoid
section _Consolidated_002

/-!
# The dyadic solenoid

The carrier is the inverse limit of complex unit circles under squaring, also
realized as a closed subgroup of the product. The circle bonding criterion
proves indecomposability; group translations prove homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.DyadicSolenoid

/-- The degree-two bonding map of the circle. -/
def square : C(Circle, Circle) where
  toFun z := z ^ 2
  continuous_toFun := by fun_prop

/-- Every circle point has a square root on the circle. -/
theorem surjective_square : Function.Surjective square := by
  intro z
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  refine ⟨Circle.exp (t / 2), ?_⟩
  change Circle.exp (t / 2) ^ 2 = Circle.exp t
  rw [← Circle.exp_natCast_mul]
  congr 1
  ring

/-- Negating a point preserves its square. -/
theorem square_neg (z : Circle) : square (-z) = square z := by
  apply Circle.ext
  simp [square]

/-- A circle point with zero imaginary part is one of the two real endpoints. -/
theorem eq_one_or_neg_one_of_im_zero {z : Circle} (hz : (z : ℂ).im = 0) :
    z = 1 ∨ z = -1 := by
  have hn := Circle.normSq_coe z
  rw [Complex.normSq_apply, hz] at hn
  have hp : ((z : ℂ).re - 1) * ((z : ℂ).re + 1) = 0 := by nlinarith
  rcases mul_eq_zero.mp hp with h | h
  · left
    apply Circle.ext
    apply Complex.ext <;> simp_all
    linarith
  · right
    apply Circle.ext
    apply Complex.ext <;> simp_all
    linarith

/-- Rotation relative to a circle point, followed by the imaginary coordinate. -/
def sideCoordinate (u z : Circle) : ℝ := ((z / u : Circle) : ℂ).im

/-- The side coordinate is continuous. -/
theorem continuous_sideCoordinate (u : Circle) : Continuous (sideCoordinate u) := by
  unfold sideCoordinate
  fun_prop

/-- Negation exchanges the two sides of a diameter. -/
theorem sideCoordinate_neg (u z : Circle) : sideCoordinate u (-z) = -sideCoordinate u z := by
  simp [sideCoordinate, neg_div]

/-- Missing a square value excludes the two endpoints of the corresponding diameter. -/
theorem sideCoordinate_ne_zero {u z : Circle} (hz : square z ≠ square u) :
    sideCoordinate u z ≠ 0 := by
  intro he
  have h : (z / u) ^ 2 = 1 := by
    rcases eq_one_or_neg_one_of_im_zero he with h | h <;> simp [h]
  rw [div_pow, div_eq_one] at h
  exact hz h

/-- Every square fiber has representatives on both closed sides of any diameter. -/
theorem square_fiber_both_sides (u y : Circle) :
    ∃ r s : Circle, square r = y ∧ square s = y ∧
      sideCoordinate u r ≤ 0 ∧ 0 ≤ sideCoordinate u s := by
  obtain ⟨z, hz⟩ := surjective_square y
  by_cases h : sideCoordinate u z ≤ 0
  · exact ⟨z, -z, hz, (square_neg z).trans hz, h, by rw [sideCoordinate_neg]; linarith⟩
  · exact ⟨-z, z, (square_neg z).trans hz, hz, by rw [sideCoordinate_neg]; linarith,
      (not_le.mp h).le⟩

/-- In a two-connected-set cover of the circle, one square image is the whole circle. -/
theorem square_cover {A B : Set Circle} (hA : IsPreconnected A)
    (hcover : A ∪ B = univ) : square '' A = univ ∨ square '' B = univ := by
  classical
  by_cases hfull : square '' A = univ
  · exact Or.inl hfull
  right
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hfull
  obtain ⟨u, hu⟩ := surjective_square a
  have hnonzero (z : Circle) (hz : z ∈ A) : sideCoordinate u z ≠ 0 := by
    apply sideCoordinate_ne_zero
    intro he
    exact ha ⟨z, hz, he.trans hu⟩
  have hsides : A ⊆ {z | 0 < sideCoordinate u z} ∨ A ⊆ {z | sideCoordinate u z < 0} :=
    hA.mapsTo_Ioi_or_Iio (continuous_sideCoordinate u).continuousOn hnonzero
  apply eq_univ_of_forall
  intro y
  obtain ⟨r, s, hr, hs, hrl, hsr⟩ := square_fiber_both_sides u y
  rcases hsides with hpos | hneg
  · refine ⟨r, ?_, hr⟩
    have hc : r ∈ A ∪ B := hcover ▸ mem_univ r
    exact hc.resolve_left fun hA ↦ (not_lt_of_ge hrl) (hpos hA)
  · refine ⟨s, ?_, hs⟩
    have hc : s ∈ A ∪ B := hcover ▸ mem_univ s
    exact hc.resolve_left fun hA ↦ (not_lt_of_ge hsr) (hneg hA)

/-- The compatible sequences form a subgroup of the product of circles. -/
def subgroup : Subgroup (ℕ → Circle) where
  carrier := SequentialInverseLimit.carrier (X := fun _ ↦ Circle) (fun _ ↦ square)
  one_mem' n := by simp [square]
  mul_mem' {x y} hx hy n := by
    have hx' : x (n + 1) ^ 2 = x n := hx n
    have hy' : y (n + 1) ^ 2 = y n := hy n
    change (x (n + 1) * y (n + 1)) ^ 2 = x n * y n
    rw [mul_pow, hx', hy']
  inv_mem' {x} hx n := by
    have hx' : x (n + 1) ^ 2 = x n := hx n
    change (x (n + 1))⁻¹ ^ 2 = (x n)⁻¹
    rw [inv_pow, hx']

/-- The dyadic solenoid as the actual subgroup of compatible circle coordinates. -/
abbrev Space : Type := subgroup

instance : CompactSpace Space :=
  inferInstanceAs (CompactSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : ConnectedSpace Space :=
  inferInstanceAs (ConnectedSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : TopologicalSpace.MetrizableSpace Space :=
  inferInstanceAs
    (TopologicalSpace.MetrizableSpace (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

instance : SecondCountableTopology Space :=
  inferInstanceAs
    (SecondCountableTopology (Limit (X := fun _ ↦ Circle) (fun _ : ℕ ↦ square)))

/-- Every solenoid coordinate projection is onto. -/
theorem surjective_projection (n : ℕ) :
    Function.Surjective
      (SequentialInverseLimit.projection (X := fun _ ↦ Circle) (fun _ ↦ square) n) :=
  SequentialInverseLimit.surjective_projection (X := fun _ ↦ Circle) _
    (fun _ ↦ surjective_square) n

instance : Nontrivial Space := by
  obtain ⟨x, hx⟩ := surjective_projection 0 (Circle.exp Real.pi)
  obtain ⟨y, hy⟩ := surjective_projection 0 1
  refine ⟨⟨x, y, ?_⟩⟩
  intro h
  have he := hx.symm.trans ((congrArg
    (SequentialInverseLimit.projection (X := fun _ ↦ Circle) (fun _ ↦ square) 0) h).trans hy)
  exact Circle.exp_pi_ne_one he

/-- The degree-two circle inverse limit is indecomposable. -/
theorem indecomposable : IndecomposableSpace Space :=
  SequentialInverseLimit.indecomposableSpace (X := fun _ ↦ Circle) (fun _ ↦ square)
    (fun _ ↦ surjective_square) (fun _ _ _ _ hA _ _ hcover ↦ square_cover hA hcover)

/-- Group translations carry any chosen solenoid point to any other. -/
theorem homogeneous (x y : Space) : ∃ h : Space ≃ₜ Space, h x = y := by
  refine ⟨Homeomorph.mulLeft (y * x⁻¹), ?_⟩
  simp

end TopologyByExample.DyadicSolenoid

end
end
end _Consolidated_002
