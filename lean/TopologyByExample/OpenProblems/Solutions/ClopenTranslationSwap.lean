/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.InductiveDimension.Classes

/-!
# Swapping a clopen piece, and a coordinate swap against a one-coordinate twist

Two general facts about homeomorphism groups, used for power spaces.

* In a Hausdorff zero-dimensional space in which every point can be carried to every other point
  by a homeomorphism, every open set `W` has the property that the homeomorphisms supported in
  `W` act transitively on `W`. Given `a ≠ b` in `W` and a homeomorphism `τ` with `τ a = b`, pick
  a clopen set `A ∋ a` inside `W` so small that `A` and `τ '' A` are disjoint and lie in `W`;
  the map equal to `τ` on `A`, to `τ⁻¹` on `τ '' A` and to the identity elsewhere is a
  homeomorphism supported in `W` sending `a` to `b`. Hence such a space is strongly locally
  homogeneous.
* If a power `ι → Y` has two distinct indices and `Y` has a homeomorphism moving some point,
  then the homeomorphism group of `ι → Y` is not abelian: the swap of the two coordinates does
  not commute with the map applying the homeomorphism in one coordinate only.

Short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

open Topology Set

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphism equal to `τ` on a clopen set `A`, to `τ⁻¹` on the clopen set `τ '' A`
(assumed disjoint from `A`) and to the identity elsewhere. -/
noncomputable def clopenSwap (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) : X ≃ₜ X := by
  classical
  have hB : IsClopen (τ.symm ⁻¹' A) := hA.preimage τ.symm.continuous
  let f : X → X := fun z ↦ if z ∈ A then τ z else if τ.symm z ∈ A then τ.symm z else z
  have hinv : ∀ z, f (f z) = z := by
    intro z
    by_cases hz : z ∈ A
    · have h1 : τ z ∉ A := hdisj z hz
      simp [f, hz, h1]
    · by_cases hz' : τ.symm z ∈ A
      · simp [f, hz, hz']
      · simp [f, hz, hz']
  have hcont : Continuous f := by
    refine Continuous.if (fun z hz ↦ ?_) τ.continuous ?_
    · simp [hA.frontier_eq] at hz
    · refine Continuous.if (fun z hz ↦ ?_) τ.symm.continuous continuous_id
      have hfr : frontier {a | τ.symm a ∈ A} = ∅ := hB.frontier_eq
      simp [hfr] at hz
  exact
    { toFun := f
      invFun := f
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }

/-- On `A`, `clopenSwap` acts as `τ`. -/
theorem clopenSwap_apply_of_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∈ A) : clopenSwap τ A hA hdisj z = τ z := by
  simp [clopenSwap, hz]

/-- Off `A` and `τ '' A`, `clopenSwap` is the identity. -/
theorem clopenSwap_apply_of_not_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∉ A) (hz' : τ.symm z ∉ A) :
    clopenSwap τ A hA hdisj z = z := by
  simp [clopenSwap, hz, hz']

/-- A Hausdorff zero-dimensional space whose homeomorphism group acts transitively is strongly
locally homogeneous; in fact every open set can serve as its own neighbourhood `U`. -/
theorem stronglyLocallyHomogeneousSpace_of_zeroDimensional [T2Space X]
    [ZeroDimensionalSpace X] (htrans : ∀ a b : X, ∃ τ : X ≃ₜ X, τ a = b) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ⟨W, hW, hxW, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := htrans a b
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hab
  have hN : IsOpen (P ∩ W ∩ τ ⁻¹' (W ∩ Q)) :=
    (hP.inter hW).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ :=
    exists_isClopen_mem_of_isOpen hN ⟨⟨haP, ha⟩, by simpa [hτ] using ⟨hb, hbQ⟩⟩
  have hAP : ∀ z ∈ A, z ∈ P := fun z hz ↦ (hAN hz).1.1
  have hAW : ∀ z ∈ A, z ∈ W := fun z hz ↦ (hAN hz).1.2
  have hτW : ∀ z ∈ A, τ z ∈ W ∧ τ z ∈ Q := fun z hz ↦ (hAN hz).2
  have hdisj : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hAP _ hz') (hτW z hz).2 rfl
  refine ⟨clopenSwap τ A hA hdisj, ?_, fun z hz ↦ ?_⟩
  · rw [clopenSwap_apply_of_mem _ _ _ _ haA, hτ]
  · have hzA : z ∉ A := fun h ↦ hz (hAW z h)
    have hzA' : τ.symm z ∉ A := fun h ↦ hz (by simpa using (hτW _ h).1)
    exact clopenSwap_apply_of_not_mem _ _ _ _ hzA hzA'

/-- A product of zero-dimensional spaces is zero-dimensional. -/
theorem zeroDimensionalSpace_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, ZeroDimensionalSpace (Y i)] : ZeroDimensionalSpace (∀ i, Y i) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen)
  rintro _ ⟨s, I, hs, rfl⟩
  rw [Set.pi_def]
  exact isClopen_biInter_finset fun i hi ↦ (hs i hi).preimage (continuous_apply i)

/-- In a product of homogeneous spaces the homeomorphism group acts transitively. -/
theorem pi_transitive {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, ∀ a b : Y i, ∃ τ : Y i ≃ₜ Y i, τ a = b) (x y : ∀ i, Y i) :
    ∃ τ : (∀ i, Y i) ≃ₜ (∀ i, Y i), τ x = y := by
  choose τ hτ using fun i ↦ h i (x i) (y i)
  exact ⟨Homeomorph.piCongrRight τ, funext fun i ↦ hτ i⟩

/-- If `ι` has two distinct indices and `Y` has a homeomorphism moving a point, then the
homeomorphism group of `ι → Y` is not abelian. -/
theorem not_abelianHomeomorphismGroup_pi {ι Y : Type*} [TopologicalSpace Y] {i j : ι}
    (hij : i ≠ j) (φ : Y ≃ₜ Y) {y₀ : Y} (hy : φ y₀ ≠ y₀) :
    ¬ AbelianHomeomorphismGroup (ι → Y) := by
  classical
  intro h
  let S : (ι → Y) ≃ₜ (ι → Y) :=
    { toFun := fun z k ↦ z (Equiv.swap i j k)
      invFun := fun z k ↦ z (Equiv.swap i j k)
      left_inv := fun z ↦ funext fun k ↦ by simp
      right_inv := fun z ↦ funext fun k ↦ by simp
      continuous_toFun := continuous_pi fun k ↦ continuous_apply _
      continuous_invFun := continuous_pi fun k ↦ continuous_apply _ }
  let T : (ι → Y) ≃ₜ (ι → Y) :=
    Homeomorph.piCongrRight fun k ↦ if k = i then φ else Homeomorph.refl Y
  have hT (z : ι → Y) (k : ι) : T z k = if k = i then φ (z k) else z k := by
    by_cases hk : k = i <;> simp [T, hk]
  have he := congrFun (congrArg (fun f : (ι → Y) ≃ₜ (ι → Y) ↦ (f : (ι → Y) → ι → Y))
    (h.out S T)) fun _ ↦ y₀
  have hj := congrFun he j
  simp only [Homeomorph.trans_apply, hT] at hj
  simp only [hij.symm, ↓reduceIte, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
    Equiv.swap_apply_right, S, hT] at hj
  exact hy hj.symm

end TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap
