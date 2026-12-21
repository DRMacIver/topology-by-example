/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Quotient
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.EarringTorus.Moves
import all TopologyByExample.Spaces.EarringTorus.Orbits

/-!
# Homeomorphism orbits of the quotient pinched earring

Leave the finite base fixed and use angular reparametrisations preserving
the attaching loop. Compatible changes on the charts descend to homeomorphisms
for the quotient topology, even when the base is non-Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)
  (v : Change) (hv : ∀ u, a (v.angle u) = a u)

private def qchangeData : Data a (Space a) where
  onBase := base a
  onCollar r t := collar a (v.height r) (v.angle t)
  onSheet t z := sheet a (v.angle t) (v.ear z)
  bottom t := by rw [v.height_zero, collar_zero, hv]
  periodic r := by rw [v.angle_one, v.angle_zero, collar_ends]
  along t := by rw [v.origin, sheet_origin, v.height_one]; rfl
  last z := by rw [v.angle_one, sheet_end, v.height_one, v.angle_zero]; rfl

include hv in
private theorem angle_inverse (t : I) : a (v.symm.angle t) = a t := by
  simpa only [Change.symm, Homeomorph.apply_symm_apply] using (hv (v.angle.symm t)).symm

private theorem undo_qchange :
    LeftInverse (qchangeData a v.symm (angle_inverse a v hv)).lift
      (qchangeData a v hv).lift := by
  intro p
  obtain ⟨y | ⟨r, t⟩ | ⟨t, z⟩, rfl⟩ := glue_surjective a p
  · change (qchangeData a v.symm _).lift ((qchangeData a v hv).lift (base a y)) = base a y
    simp only [Data.lift_base, qchangeData]
  · change (qchangeData a v.symm _).lift ((qchangeData a v hv).lift (collar a r t)) = collar a r t
    simp only [Data.lift_collar, qchangeData, Change.symm, Homeomorph.symm_apply_apply]
  · change (qchangeData a v.symm _).lift ((qchangeData a v hv).lift (sheet a t z)) = sheet a t z
    simp only [Data.lift_sheet, qchangeData, Change.symm, Homeomorph.symm_apply_apply]

private def qchange (p : QSpace a) : QSpace a :=
  pack a ((qchangeData a v hv).lift ((pack a).symm p))

private theorem continuous_qchange : Continuous (qchange a v hv) := by
  apply (qglue a).continuous_iff.mpr
  change Continuous (fun p ↦ pack a ((qchangeData a v hv).lift (glue a p)))
  simp_rw [Data.lift_glue]
  refine continuous_sum_dom.mpr ⟨qbase a, continuous_sum_dom.mpr ⟨?_, ?_⟩⟩
  · exact (qcollar a).comp (v.height.continuous.prodMap v.angle.continuous)
  · exact (qsheet a).comp (v.angle.continuous.prodMap v.ear.continuous)

private def qchangeHomeo : QSpace a ≃ₜ QSpace a where
  toFun := qchange a v hv
  invFun := qchange a v.symm (angle_inverse a v hv)
  left_inv := fun p ↦ congrArg (pack a) (undo_qchange a v hv ((pack a).symm p))
  right_inv := fun p ↦ congrArg (pack a)
    (undo_qchange a v.symm (angle_inverse a v hv) ((pack a).symm p))
  continuous_toFun := continuous_qchange a v hv
  continuous_invFun := continuous_qchange a v.symm (angle_inverse a v hv)

/-- If the endpoint-fixing reparametrisations preserving the loop have finitely many
orbits, the pinched earring over a finite base has finitely many orbits. -/
public theorem qorbits {K : Type} [TopologicalSpace K] [Finite K] {x : K} (a : Path x x)
    (ha : ∃ S : Set I, S.Finite ∧ ∀ t : I, ∃ e : I ≃ₜ I, e 0 = 0 ∧ e 1 = 1 ∧
      (∀ u, a (e u) = a u) ∧ e t ∈ S) : FinitelyManyOrbitsSpace (QSpace a) := by
  obtain ⟨S, hs, hA⟩ := ha
  obtain ⟨T, ht, hI⟩ := interval_moves
  obtain ⟨U, hu, hE⟩ := earring_moves
  let c (p : I × I) := pack a (collar a p.1 p.2)
  let d (p : I × HawaiianEarring) := pack a (sheet a p.1 p.2)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨range (pack a ∘ base a) ∪ (c '' (T ×ˢ S) ∪ d '' (S ×ˢ U)),
    (finite_range _).union (((ht.prod hs).image c).union ((hs.prod hu).image d)), ?_⟩
  intro p
  obtain ⟨y | ⟨r, t⟩ | ⟨t, z⟩, rfl⟩ := (qglue a).surjective p
  · exact ⟨pack a (base a y), .inl (mem_range_self y), Homeomorph.refl _, rfl⟩
  · obtain ⟨h, h₀, h₁, hr⟩ := hI r
    obtain ⟨k, k₀, k₁, hk, hkt⟩ := hA t
    let w : Change := ⟨h, k, Homeomorph.refl _, h₀, h₁, k₀, k₁, rfl⟩
    let f := qchangeHomeo a w hk
    refine ⟨f (pack a (collar a r t)), ?_, f.symm, f.symm_apply_apply _⟩
    change pack a ((qchangeData a w hk).lift (collar a r t)) ∈ _
    rw [Data.lift_collar]
    exact .inr (.inl ⟨(h r, k t), ⟨hr, hkt⟩, rfl⟩)
  · obtain ⟨k, k₀, k₁, hk, hkt⟩ := hA t
    obtain ⟨e, he, hz⟩ := hE z
    let w : Change := ⟨Homeomorph.refl _, k, e, rfl, rfl, k₀, k₁, he⟩
    let f := qchangeHomeo a w hk
    refine ⟨f (pack a (sheet a t z)), ?_, f.symm, f.symm_apply_apply _⟩
    change pack a ((qchangeData a w hk).lift (sheet a t z)) ∈ _
    rw [Data.lift_sheet]
    exact .inr (.inr ⟨(k t, e z), ⟨hkt, hz⟩, rfl⟩)

end TopologyByExample.EarringTorus
