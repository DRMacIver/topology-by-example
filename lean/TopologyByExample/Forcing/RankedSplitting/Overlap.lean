/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Section
import Mathlib.MeasureTheory.Measure.Real

/-!
# Overlap of two sections

Almost every point of a measurable set belongs to a section of positive measure. For two
sections with the same finite approximation, each of relative density at least `4/5`, the
overlap has relative density at least `3/5`. No later bit can be constant almost everywhere on
that overlap, since changing this bit preserves the finite approximation and the measure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel RandomColumns RandomAutomorphisms MeasureTheory Set

private abbrev Point := ZFSet.{u} → Bool

private theorem merge_merge (A : Set ZFSet.{u}) (x y z : Point) :
    merge A (merge A (x, y), z) = merge A (x, z) := by
  ext i
  by_cases hi : i ∈ A <;> simp [merge, hi]

/-- Almost every point in a measurable set has a section of positive measure in the
coordinates in `A`. -/
theorem ae_positive_section (A : Set ZFSet.{u}) {S : Set (ZFSet.{u} → Bool)}
    (hS : MeasurableSet S) :
    ∀ᵐ x ∂coinMeasure, x ∈ S → 0 < coinMeasure.real {z | merge A (x, z) ∈ S} := by
  let μ := coinMeasure.{u}
  let B : Set Point := {x | x ∈ S ∧ μ {z | merge A (x, z) ∈ S} = 0}
  have hm := measurePreserving_merge A
  have hB : MeasurableSet B :=
    hS.inter ((measurable_measure_prodMk_left (ν := μ) (hm.measurable hS))
      (measurableSet_singleton 0))
  have hzero : μ B = 0 := by
    change coinMeasure B = 0
    rw [← hm.map_eq, Measure.map_apply hm.measurable hB]
    refine (Measure.measure_prod_null (hm.measurable hB)).mpr
      (Filter.Eventually.of_forall fun x ↦ ?_)
    by_cases h : μ {z | merge A (x, z) ∈ S} = 0
    · exact measure_mono_null (fun z hz ↦ hz.1) h
    · have he : Prod.mk x ⁻¹' (merge A ⁻¹' B) = ∅ := by
        refine eq_empty_of_forall_notMem fun y hy ↦ h ?_
        have hy' : μ {z | merge A (merge A (x, y), z) ∈ S} = 0 := hy.2
        simpa only [merge_merge] using hy'
      change μ (Prod.mk x ⁻¹' (merge A ⁻¹' B)) = 0
      rw [he, measure_empty]
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp hzero] with x hx hxS
  exact ENNReal.toReal_pos (fun he ↦ hx ⟨hxS, he⟩) (measure_ne_top _ _)

/-- The common value on a homogeneous family cannot prescribe a bit past the shared
finite approximation. -/
theorem not_constant {a : ℕ → ZFSet.{u}} (ha : Function.Injective a)
    {T U : ZFSet.{u}} (hT : rndIsTree T) (hU : rndIsTree U) (hp : 0 < rndMeas T)
    {k n : ℕ} (hkn : k ≤ n) (he : lvl T (zfNat k) = lvl U (zfNat k))
    (hdT : 4 * rndDensity T k ≤ 5 * rndMeas T) (hdU : 4 * rndDensity U k ≤ 5 * rndMeas U)
    {P : Prop} (h : ∀ᵐ z ∂coinMeasure, z ∈ branches a T → z ∈ branches a U →
      (z (a n) = true ↔ P)) : False := by
  classical
  let μ := coinMeasure.{u}
  let A := branches a T ∩ branches a U
  let C : Set Point := {x | (fun i : Fin k ↦ x (a i)) ∈ rndLevelSet T k}
  have hk : rndLevelSet T k = rndLevelSet U k := by
    ext v
    have hdom := dom_eq_of_isFunc (rndOfFinBool_isFunc.{u} v)
    have he' : rndOfFinBool v ∈ lvl T (zfNat k) ↔ rndOfFinBool v ∈ lvl U (zfNat k) := by rw [he]
    simpa only [lvl, ZFSet.mem_sep, hdom, and_true, mem_rndLevelSet] using he'
  have hc : μ.real C = rndDensity T k :=
    coinMeasure_level (a := fun i : Fin k ↦ a i) (fun _ _ h ↦ Fin.ext (ha h)) _
  have hcu : μ.real C = rndDensity U k := by rw [hc, rndDensity, rndDensity, hk]
  have hs : branches a T ∪ branches a U ⊆ C := by
    rintro z (hz | hz)
    · exact mem_rndLevelSet.mpr (hz k)
    · change (fun i : Fin k ↦ z (a i)) ∈ rndLevelSet T k
      rw [hk]
      exact mem_rndLevelSet.mpr (hz k)
  have hA : μ.real C < 2 * μ.real A := by
    have h1 := measureReal_union_add_inter (μ := μ) (s := branches a T)
      (measurableSet_branches a U)
    have h2 := measureReal_mono (μ := μ) hs
    have h3 : μ.real (branches a T) = rndMeas T := coinMeasure_branches ha hT
    have h4 : μ.real (branches a U) = rndMeas U := coinMeasure_branches ha hU
    unfold A
    linarith only [hp, hdT, hdU, hc, hcu, h1, h2, h3, h4]
  let mask : ZFSet.{u} → Bool := fun i ↦ decide (i = a n)
  let f (x : Point) (i : ZFSet.{u}) := x i ^^ mask i
  have hmf : Measurable f := measurable_pi_iff.mpr fun i ↦
    (show Measurable fun b : Bool ↦ b ^^ mask i from .of_discrete).comp (measurable_pi_apply i)
  have hf : μ.map f = μ := map_xor mask
  have hflip : ∀ᵐ z ∂μ, f z ∈ branches a T → f z ∈ branches a U → (f z (a n) = true ↔ P) :=
    ae_of_ae_map hmf.aemeasurable (by rw [hf]; exact h)
  have hz : μ.real (A ∩ f ⁻¹' A) = 0 := by
    rw [measureReal_def, show μ (A ∩ f ⁻¹' A) = 0 from ?_, ENNReal.toReal_zero]
    refine measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [h, hflip] with z h₁ h₂ hz
    have heq := (h₁ hz.1.1 hz.1.2).trans (h₂ hz.2.1 hz.2.2).symm
    cases hb : z (a n) <;> simp [f, mask, hb] at heq
  have hmA : MeasurableSet A := (measurableSet_branches _ _).inter (measurableSet_branches _ _)
  have hpre : μ.real (f ⁻¹' A) = μ.real A := by
    rw [measureReal_def, ← Measure.map_apply hmf hmA, hf]
    rfl
  have hsub : A ∪ f ⁻¹' A ⊆ C := by
    rintro z (hz | hz)
    · exact hs (.inl hz.1)
    have hc' : f z ∈ C := hs (.inl hz.1)
    have heq : (fun i : Fin k ↦ f z (a i)) = fun i : Fin k ↦ z (a i) := by
      funext i
      simp [f, mask, ha.ne (i.isLt.trans_le hkn).ne]
    change (fun i : Fin k ↦ f z (a i)) ∈ rndLevelSet T k at hc'
    rw [heq] at hc'
    exact hc'
  have h1 := measureReal_union_add_inter (μ := μ) (s := A) (hmf hmA)
  rw [hz, hpre] at h1
  linarith only [hA, h1, measureReal_mono (μ := μ) hsub]

end TopologyByExample.Forcing.SplittingCompacta.Ranked
