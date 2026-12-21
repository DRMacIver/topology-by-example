/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitePathOrbits
public import TopologyByExample.Spaces.EarringTorus.Lift
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.EarringTorus.Moves
import all TopologyByExample.Spaces.EarringTorus.Orbits

/-!
# Orbits of the pinched earring over a parametrised loop

Simultaneous changes of the base and the loop parameter extend to the
pinched earring. The collar height and the earring coordinate can be
changed independently while respecting the seams.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

section

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)
  (g : K ≃ₜ K) (v : Change) (hv : ∀ t, a (v.angle t) = g (a t))

private def loopData : Data a (Space a) where
  onBase y := base a (g y)
  onCollar r t := collar a (v.height r) (v.angle t)
  onSheet t z := sheet a (v.angle t) (v.ear z)
  bottom t := by rw [v.height_zero, collar_zero, hv]
  periodic r := by rw [v.angle_one, v.angle_zero, collar_ends]
  along t := by rw [v.origin, sheet_origin, v.height_one]; rfl
  last z := by rw [v.angle_one, sheet_end, v.height_one, v.angle_zero]; rfl

include hv in
private theorem loop_inverse (t : I) : a (v.symm.angle t) = g.symm (a t) := by
  apply g.eq_symm_apply.mpr
  rw [← hv, Change.symm, Homeomorph.apply_symm_apply]

private theorem undo_loop :
    LeftInverse (loopData a g.symm v.symm (loop_inverse a g v hv)).lift
      (loopData a g v hv).lift := by
  intro p
  obtain ⟨y | ⟨r, t⟩ | ⟨t, z⟩, rfl⟩ := glue_surjective a p
  · change (loopData a g.symm v.symm _).lift ((loopData a g v hv).lift (base a y)) = base a y
    simp only [Data.lift_base, loopData, Homeomorph.symm_apply_apply]
  · change (loopData a g.symm v.symm _).lift ((loopData a g v hv).lift (collar a r t)) =
      collar a r t
    simp only [Data.lift_collar, loopData, Change.symm, Homeomorph.symm_apply_apply]
  · change (loopData a g.symm v.symm _).lift ((loopData a g v hv).lift (sheet a t z)) =
      sheet a t z
    simp only [Data.lift_sheet, loopData, Change.symm, Homeomorph.symm_apply_apply]

variable [CompactSpace K] [T2Space K]

private theorem continuous_loop : Continuous (loopData a g v hv).lift := by
  apply (quotient_glue a).continuous_iff.mpr
  rw [comp_def]
  simp_rw [Data.lift_glue]
  refine continuous_sum_dom.mpr ⟨(continuous_base a).comp g.continuous,
    continuous_sum_dom.mpr ⟨?_, ?_⟩⟩
  · exact (continuous_collar a).comp (v.height.continuous.prodMap v.angle.continuous)
  · exact (continuous_sheet a).comp (v.angle.continuous.prodMap v.ear.continuous)

private def loopHomeo : Space a ≃ₜ Space a where
  toFun := (loopData a g v hv).lift
  invFun := (loopData a g.symm v.symm (loop_inverse a g v hv)).lift
  left_inv := undo_loop a g v hv
  right_inv := undo_loop a g.symm v.symm (loop_inverse a g v hv)
  continuous_toFun := continuous_loop a g v hv
  continuous_invFun := continuous_loop a g.symm v.symm (loop_inverse a g v hv)

end

/-- Finite sets meeting the orbits of base points and loop parameters give
a finite set meeting all homeomorphism orbits of the pinched earring. -/
public theorem orbits_of_finitePathOrbits {K : Type} [TopologicalSpace K] [CompactSpace K]
    [T2Space K] {x : K} (a : Path x x) {G : (K ≃ₜ K) → Prop} (ha : FinitePathOrbits G a)
    (hG : ∃ S : Set K, S.Finite ∧ ∀ y : K, ∃ g, G g ∧ g y ∈ S) :
    FinitelyManyOrbitsSpace (Space a) := by
  obtain ⟨B, hb, hB⟩ := hG
  obtain ⟨S, hs, hA⟩ := ha.reps
  obtain ⟨T, ht, hI⟩ := interval_moves
  obtain ⟨U, hu, hE⟩ := earring_moves
  let c (p : I × I) := collar a p.1 p.2
  let d (p : I × HawaiianEarring) := sheet a p.1 p.2
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨base a '' B ∪ (c '' (T ×ˢ S) ∪ d '' (S ×ˢ U)),
    (hb.image _).union (((ht.prod hs).image c).union ((hs.prod hu).image d)), ?_⟩
  intro p
  obtain ⟨y | ⟨r, t⟩ | ⟨t, z⟩, rfl⟩ := glue_surjective a p
  · obtain ⟨g, hg, hy⟩ := hB y
    obtain ⟨k, k₀, k₁, hk⟩ := ha.lift g hg
    let w : Change := ⟨Homeomorph.refl _, k, Homeomorph.refl _, rfl, rfl, k₀, k₁, rfl⟩
    let f := loopHomeo a g w hk
    refine ⟨f (base a y), ?_, f.symm, f.symm_apply_apply _⟩
    change (loopData a g w hk).lift (base a y) ∈ _
    rw [Data.lift_base]
    exact .inl (mem_image_of_mem (base a) hy)
  · obtain ⟨h, h₀, h₁, hr⟩ := hI r
    obtain ⟨g, _, k, ⟨k₀, k₁, hk⟩, hkt⟩ := hA t
    let w : Change := ⟨h, k, Homeomorph.refl _, h₀, h₁, k₀, k₁, rfl⟩
    let f := loopHomeo a g w hk
    refine ⟨f (collar a r t), ?_, f.symm, f.symm_apply_apply _⟩
    change (loopData a g w hk).lift (collar a r t) ∈ _
    rw [Data.lift_collar]
    exact .inr (.inl ⟨(h r, k t), ⟨hr, hkt⟩, rfl⟩)
  · obtain ⟨g, _, k, ⟨k₀, k₁, hk⟩, hkt⟩ := hA t
    obtain ⟨e, he, hz⟩ := hE z
    let w : Change := ⟨Homeomorph.refl _, k, e, rfl, rfl, k₀, k₁, he⟩
    let f := loopHomeo a g w hk
    refine ⟨f (sheet a t z), ?_, f.symm, f.symm_apply_apply _⟩
    change (loopData a g w hk).lift (sheet a t z) ∈ _
    rw [Data.lift_sheet]
    exact .inr (.inr ⟨(k t, e z), ⟨hkt, hz⟩, rfl⟩)

end TopologyByExample.EarringTorus
