/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.Algebra.Group.CompactOpen
public import Mathlib.Topology.Algebra.PontryaginDual

/-!
# The character group of a compact abelian group is discrete

Write `H` for the open right half-plane `Re z > 0`, viewed as an open subset of the unit circle.
The basic estimate of this file is that a point `z` of the circle with `z ^ j ∈ H` for every
`1 ≤ j ≤ m` satisfies `‖z - 1‖ ≤ π / (2 m)`: writing `z = exp (i θ)` with `θ ∈ (-π, π]`, if
`|θ| > π / (2 m)` then the least `j` with `j |θ| ≥ π / 2` is at most `m` and has
`j |θ| < 3π / 2`, so that `Re (z ^ j) = cos (j θ) ≤ 0`. In particular a subgroup of the circle
contained in `H` is trivial.

Consequently, if a topological abelian group `X` contains a compact set `K` such that the only
continuous character mapping `K` into `H` is the trivial one, then the set of characters mapping
`K` into `H` is an open set of the compact-open topology equal to the singleton of the trivial
character, and the character group is discrete. For a compact group one may take `K` to be the
whole group, so the character group of a compact abelian group is discrete (for
`ContinuousMonoidHom G Circle` this is Mathlib's instance for `PontryaginDual`; here it is
transferred to the catalogue's `CharDual`). These are standard facts of Pontryagin duality; the
arguments here are elementary and written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real
open TopologyByExample.OpenProblems

/-- The points of the unit circle in the open right half-plane `Re z > 0`. -/
def halfPlane : Set Circle := {z | 0 < (z : ℂ).re}

/-- The open right half-plane is open in the circle. -/
theorem isOpen_halfPlane : IsOpen halfPlane :=
  isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)

/-- `1` lies in the open right half-plane. -/
theorem one_mem_halfPlane : (1 : Circle) ∈ halfPlane := by
  simp [halfPlane]

/-- If `z ^ j` lies in the open right half-plane for every `1 ≤ j ≤ m`, then
`‖z - 1‖ ≤ π / (2 m)`. -/
theorem norm_sub_one_le_of_pow_mem_halfPlane (z : Circle) {m : ℕ} (hm : 1 ≤ m)
    (h : ∀ j : ℕ, 1 ≤ j → j ≤ m → z ^ j ∈ halfPlane) :
    ‖(z : ℂ) - 1‖ ≤ π / (2 * m) := by
  set θ := Complex.arg (z : ℂ) with hθ
  have hz : Circle.exp θ = z := Circle.exp_arg z
  have hθpi : |θ| ≤ π := abs_le.2 ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hnorm : ‖(z : ℂ) - 1‖ ≤ |θ| := by
    rw [← hz, Circle.coe_exp, mul_comm]
    exact Real.norm_exp_I_mul_ofReal_sub_one_le
  refine hnorm.trans ?_
  by_contra hlt
  push Not at hlt
  have hpos : 0 < |θ| := lt_trans (by positivity) hlt
  set a : ℝ := π / (2 * |θ|) with ha
  have ha0 : 0 < a := by positivity
  set j : ℕ := ⌈a⌉₊ with hj
  have hj1 : 1 ≤ j := Nat.one_le_iff_ne_zero.2 (Nat.ceil_pos.2 ha0).ne'
  have ham : a ≤ m := by
    rw [ha, div_le_iff₀ (by positivity)]
    rw [div_lt_iff₀ (by positivity)] at hlt
    linarith
  have hjm : j ≤ m := Nat.ceil_le.2 ham
  have hle : a ≤ j := Nat.le_ceil a
  have hlt' : (j : ℝ) < a + 1 := Nat.ceil_lt_add_one ha0.le
  have h1 : π / 2 ≤ j * |θ| := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have h2 : j * |θ| ≤ π + π / 2 := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have hre : ((z ^ j : Circle) : ℂ).re = Real.cos (j * |θ|) := by
    rw [← hz, ← Circle.exp_natCast_mul, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    rcases abs_choice θ with h | h <;> rw [h]
    rw [mul_neg, Real.cos_neg]
  have := h j hj1 hjm
  simp only [halfPlane, mem_ofPred_eq, hre] at this
  linarith [Real.cos_nonpos_of_pi_div_two_le_of_le h1 h2]

/-- A point of the circle all of whose positive powers lie in the open right half-plane is
`1`. -/
theorem eq_one_of_forall_pow_mem_halfPlane (z : Circle)
    (h : ∀ j : ℕ, 1 ≤ j → z ^ j ∈ halfPlane) : z = 1 := by
  by_contra hne
  have hc : 0 < ‖(z : ℂ) - 1‖ := by
    rw [norm_pos_iff, sub_ne_zero]
    exact fun h' => hne (Circle.coe_eq_one.1 h')
  obtain ⟨m, hm⟩ := exists_nat_gt (π / (2 * ‖(z : ℂ) - 1‖))
  have hm1 : 1 ≤ m := by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp only [CharP.cast_eq_zero] at hm
      exact absurd hm (not_lt.2 (by positivity))
    · exact h0
  have hle := norm_sub_one_le_of_pow_mem_halfPlane z hm1 (fun j hj _ => h j hj)
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm1
  rw [div_lt_iff₀ (by positivity)] at hm
  rw [le_div_iff₀ (by positivity)] at hle
  linarith

/-- A homomorphism into the circle whose image lies in the open right half-plane is trivial. -/
theorem eq_one_of_forall_mem_halfPlane {X F : Type*} [Monoid X] [FunLike F X Circle]
    [MonoidHomClass F X Circle] (f : F) (h : ∀ x, f x ∈ halfPlane) (x : X) : f x = 1 :=
  eq_one_of_forall_pow_mem_halfPlane (f x) fun j _ => by
    rw [← map_pow]
    exact h _

/-- The continuous characters of `X` are discrete in the compact-open topology as soon as some
compact set `K` has the property that the trivial character is the only one mapping `K` into the
open right half-plane. -/
theorem discreteTopology_continuousMonoidHom_of_isCompact {X : Type*} [Monoid X]
    [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    (h : ∀ φ : ContinuousMonoidHom X Circle, MapsTo φ K halfPlane → φ = 1) :
    DiscreteTopology (ContinuousMonoidHom X Circle) := by
  apply discreteTopology_of_isOpen_singleton_one
  have hset : ({1} : Set (ContinuousMonoidHom X Circle)) =
      ContinuousMonoidHom.toContinuousMap ⁻¹' {f : C(X, Circle) | MapsTo f K halfPlane} := by
    ext φ
    simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
    constructor
    · rintro rfl x _
      exact one_mem_halfPlane
    · exact h φ
  rw [hset]
  exact (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous.isOpen_preimage _
    (ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_halfPlane)

/-- An element of the catalogue's character group `CharDual X`, as a continuous monoid
homomorphism. -/
def charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : Opit2Ch38To55.CharDual X) : ContinuousMonoidHom X Circle where
  toFun := χ.val
  map_one' := by
    have h := χ.property 1 1
    rw [mul_one] at h
    exact (mul_eq_left.1 h.symm)
  map_mul' := χ.property
  continuous_toFun := χ.val.continuous

/-- Evaluation of `charDualToHom`. -/
@[simp]
theorem charDualToHom_apply {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : Opit2Ch38To55.CharDual X) (x : X) : charDualToHom χ x = χ.val x :=
  rfl

/-- `charDualToHom` is continuous. -/
theorem continuous_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Continuous (charDualToHom (X := X)) :=
  (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous_iff.2
    continuous_subtypeVal

/-- `charDualToHom` is injective. -/
theorem injective_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Function.Injective (charDualToHom (X := X)) := by
  intro χ ψ h
  apply Subtype.ext
  ext x
  exact congrArg (fun φ : ContinuousMonoidHom X Circle => (φ x : ℂ)) h

/-- If the continuous characters of `X` are discrete, so is the catalogue's `CharDual X`. -/
theorem discreteTopology_charDual_of_discrete {X : Type*} [CommGroup X] [TopologicalSpace X]
    [DiscreteTopology (ContinuousMonoidHom X Circle)] :
    DiscreteTopology (Opit2Ch38To55.CharDual X) := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro χ
  have : ({χ} : Set (Opit2Ch38To55.CharDual X)) = charDualToHom ⁻¹' {charDualToHom χ} := by
    ext ψ
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h => h ▸ rfl, fun h => injective_charDualToHom h⟩
  rw [this]
  exact continuous_charDualToHom.isOpen_preimage _ (isOpen_discrete _)

/-- The continuous characters of a compact group form a discrete group (Mathlib's instance for
`PontryaginDual`). -/
theorem discreteTopology_continuousMonoidHom_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (ContinuousMonoidHom G Circle) :=
  inferInstanceAs (DiscreteTopology (PontryaginDual G))

/-- The character group `CharDual G` of a compact abelian group, with the compact-open topology,
is discrete. -/
theorem discreteTopology_charDual_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (Opit2Ch38To55.CharDual G) :=
  haveI := discreteTopology_continuousMonoidHom_of_compactSpace G
  discreteTopology_charDual_of_discrete

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
