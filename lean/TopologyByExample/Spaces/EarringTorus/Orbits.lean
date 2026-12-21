/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Lift
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.EarringTorus.Moves

/-!
# Orbits of the pinched earring over a simple closed loop

Reparametrize the height and angular variables independently, fixing both
ends of each interval. The angular change also acts along the base and on
the sheets. A simultaneous homeomorphism of the earring fixing its origin
then suffices to move points into a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

private structure Change where
  height : I ≃ₜ I
  angle : I ≃ₜ I
  ear : HawaiianEarring ≃ₜ HawaiianEarring
  height_zero : height 0 = 0
  height_one : height 1 = 1
  angle_zero : angle 0 = 0
  angle_one : angle 1 = 1
  origin : ear HawaiianEarring.origin = HawaiianEarring.origin

private def Change.symm (v : Change) : Change where
  height := v.height.symm
  angle := v.angle.symm
  ear := v.ear.symm
  height_zero := v.height.symm_apply_eq.mpr v.height_zero.symm
  height_one := v.height.symm_apply_eq.mpr v.height_one.symm
  angle_zero := v.angle.symm_apply_eq.mpr v.angle_zero.symm
  angle_one := v.angle.symm_apply_eq.mpr v.angle_one.symm
  origin := v.ear.symm_apply_eq.mpr v.origin.symm

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)
  (hs : Surjective a)
  (hi : ∀ t u : I, a t = a u → t = u ∨ t = 0 ∧ u = 1 ∨ t = 1 ∧ u = 0)

include hs in
private theorem charts_cover (p : Space a) :
    (∃ r t, collar a r t = p) ∨ ∃ t z, sheet a t z = p := by
  obtain ⟨y | ⟨r, t⟩ | ⟨t, z⟩, rfl⟩ := glue_surjective a p
  · obtain ⟨t, rfl⟩ := hs y
    exact .inl ⟨0, t, collar_zero a t⟩
  · exact .inl ⟨r, t, rfl⟩
  · exact .inr ⟨t, z, rfl⟩

private def changeData (v : Change) : Data a (Space a) where
  onBase y := base a (a (v.angle (invFun a y)))
  onCollar r t := collar a (v.height r) (v.angle t)
  onSheet t z := sheet a (v.angle t) (v.ear z)
  bottom t := by
    rw [v.height_zero, collar_zero]
    rcases hi _ _ (rightInverse_invFun hs (a t)) with he | ⟨he, ht⟩ | ⟨he, ht⟩
    · rw [he]
    · rw [he, ht, v.angle_zero, v.angle_one, a.source, a.target]
    · rw [he, ht, v.angle_zero, v.angle_one, a.source, a.target]
  periodic r := by rw [v.angle_one, v.angle_zero, collar_ends]
  along t := by rw [v.origin, sheet_origin, v.height_one]; rfl
  last z := by rw [v.angle_one, sheet_end, v.height_one, v.angle_zero]; rfl

private theorem undo_change (v : Change) :
    LeftInverse (changeData a hs hi v.symm).lift (changeData a hs hi v).lift := by
  intro p
  rcases charts_cover a hs p with ⟨r, t, rfl⟩ | ⟨t, z, rfl⟩
  · simp only [Data.lift_collar, changeData, Change.symm, Homeomorph.symm_apply_apply]
  · simp only [Data.lift_sheet, changeData, Change.symm, Homeomorph.symm_apply_apply]

variable [CompactSpace K] [T2Space K]

private theorem continuous_change (v : Change) : Continuous (changeData a hs hi v).lift := by
  apply (quotient_glue a).continuous_iff.mpr
  rw [comp_def]
  simp_rw [Data.lift_glue]
  refine continuous_sum_dom.mpr ⟨?_, continuous_sum_dom.mpr ⟨?_, ?_⟩⟩
  · change Continuous (changeData a hs hi v).onBase
    have hq := a.continuous.isClosedMap.isQuotientMap a.continuous hs
    apply hq.continuous_iff.mpr
    rw [comp_def]
    simp_rw [← (changeData a hs hi v).bottom]
    exact (continuous_collar a).comp (continuous_const.prodMk v.angle.continuous)
  · exact (continuous_collar a).comp (v.height.continuous.prodMap v.angle.continuous)
  · exact (continuous_sheet a).comp (v.angle.continuous.prodMap v.ear.continuous)

private def changeHomeo (v : Change) : Space a ≃ₜ Space a where
  toFun := (changeData a hs hi v).lift
  invFun := (changeData a hs hi v.symm).lift
  left_inv := undo_change a hs hi v
  right_inv := undo_change a hs hi v.symm
  continuous_toFun := continuous_change a hs hi v
  continuous_invFun := continuous_change a hs hi v.symm

include hs hi in
/-- When the loop covers the base and identifies only its endpoints, finite
sets in the collar and sheet charts suffice to meet every orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace (Space a) := by
  obtain ⟨S, hS, hI⟩ := interval_moves
  obtain ⟨T, hT, hE⟩ := earring_moves
  let c (p : I × I) := collar a p.1 p.2
  let d (p : I × HawaiianEarring) := sheet a p.1 p.2
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨c '' (S ×ˢ S) ∪ d '' (S ×ˢ T), ((hS.prod hS).image c).union ((hS.prod hT).image d), ?_⟩
  intro p
  rcases charts_cover a hs p with ⟨r, t, rfl⟩ | ⟨t, z, rfl⟩
  · obtain ⟨h, h₀, h₁, hr⟩ := hI r
    obtain ⟨k, k₀, k₁, ht⟩ := hI t
    let v : Change := ⟨h, k, Homeomorph.refl _, h₀, h₁, k₀, k₁, rfl⟩
    let f := changeHomeo a hs hi v
    refine ⟨f (collar a r t), ?_, f.symm, f.symm_apply_apply _⟩
    change (changeData a hs hi v).lift (collar a r t) ∈ _
    rw [Data.lift_collar]
    exact .inl ⟨(h r, k t), ⟨hr, ht⟩, rfl⟩
  · obtain ⟨k, k₀, k₁, ht⟩ := hI t
    obtain ⟨e, he, hz⟩ := hE z
    let v : Change := ⟨Homeomorph.refl _, k, e, rfl, rfl, k₀, k₁, he⟩
    let f := changeHomeo a hs hi v
    refine ⟨f (sheet a t z), ?_, f.symm, f.symm_apply_apply _⟩
    change (changeData a hs hi v).lift (sheet a t z) ∈ _
    rw [Data.lift_sheet]
    exact .inr ⟨(k t, e z), ⟨ht, hz⟩, rfl⟩

end TopologyByExample.EarringTorus
