/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoDyadicCube
public import TopologyByExample.Spaces.WideDiscreteThreshold
public import TopologyByExample.Theorems.AlphaThreeBounds
import TopologyByExample.Theorems.TinyBundle033
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The exact weight threshold for the α-properties of a dyadic compactum

A base smaller than the bounding number suffices for α₁ in any space.
In a dyadic compactum of greater or equal weight an embedded Cantor
cube rules out even α₄.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

open CardinalCharacteristics Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every space of weight below the bounding number has α₁. -/
theorem Alpha.one_of_small_weight (hw : weight X < Cardinal.lift.{u} boundingNumber) :
    Alpha.Space .one X := by
  classical
  obtain ⟨B, hb, hc⟩ := exists_basis_mk_le_weight X
  constructor
  intro x s hs _
  let I := {U : B // x ∈ U.val}
  have hi : #I < Cardinal.lift.{u} boundingNumber := ((mk_subtype_le _).trans hc).trans_lt hw
  obtain ⟨e⟩ : Nonempty (I ↪ boundingNumber.out) :=
    lift_mk_le'.mp (by rw [lift_uzero, mk_out]; exact hi.le)
  have : _root_.Small.{0} I := small_of_injective e.injective
  let r : Shrink.{0} I ≃ I := (equivShrink I).symm
  have hr : #(Shrink.{0} I) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    rwa [lift_mk_shrink'']
  let U (i : Shrink.{0} I) := (r i).val.val
  have hu (i n) : (s n \ U i).Finite :=
    (hs n).2.2 _ ((hb.isOpen (r i).val.property).mem_nhds (r i).property)
  obtain ⟨A, ha, he, ht⟩ := WideDiscrete.thin (s := s) (fun n ↦ (hs n).1) U hu hr
  refine ⟨A, ha, (countable_iUnion (fun n ↦ (hs n).1)).mono ha, ?_, ?_, he⟩
  · intro hf
    exact (hs 0).2.1 (((he 0).union hf).subset fun y hy ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨hy, hn⟩)
  intro V hv
  obtain ⟨W, hW, hx, hsub⟩ := hb.mem_nhds_iff.mp hv
  obtain ⟨i, hi⟩ := r.surjective ⟨⟨W, hW⟩, hx⟩
  have hs' : U i ⊆ V := by simpa only [U, hi] using hsub
  exact (ht i).subset (sdiff_subset_sdiff Subset.rfl hs')

namespace CompactHausdorff

private theorem lift_bounding_le : Cardinal.lift.{u} boundingNumber ≤ 𝔠 := by
  simpa only [lift_continuum] using Cardinal.lift_le.{u}.mpr boundingNumber_le_continuum

private theorem cube [DyadicSpace X] (h : Cardinal.lift.{u} boundingNumber ≤ weight X) :
    ∃ f : (boundingNumber.out → Bool) → X, IsEmbedding f := by
  apply dyadic_cube_of_regular
  · rw [mk_out]
    exact isRegular_boundingNumber
  · rw [mk_out]
    exact aleph0_lt_boundingNumber
  rwa [mk_out]

/-- In a dyadic compactum each of the five α-properties is equivalent to
having weight smaller than the bounding number. -/
theorem dyadic_alpha_iff [DyadicSpace X] (k : Alpha.Kind) :
    Alpha.Space k X ↔ weight X < Cardinal.lift.{u} boundingNumber := by
  constructor
  · intro h
    by_contra! hn
    obtain ⟨f, hf⟩ := cube hn
    have hc : Alpha.Space k (boundingNumber.out → Bool) := Alpha.of_embedding hf
    exact (WideDiscrete.alpha_iff k |>.mp hc).not_ge (mk_out _).ge
  intro hw
  have h := Alpha.one_of_small_weight hw
  cases k with
  | one => exact h
  | half => exact Alpha.one_half h
  | two => exact Alpha.one_two h
  | three => exact Alpha.two_three (Alpha.one_two h)
  | four => exact Alpha.three_four (Alpha.two_three (Alpha.one_two h))

/-- In dyadic spaces the weakest α-property implies the strongest. -/
theorem dyadic_one_of_four [DyadicSpace X] [h : Alpha.Space .four X] :
    Alpha.Space .one X := Alpha.one_of_small_weight ((dyadic_alpha_iff .four).mp h)

/-- Every dyadic α₄ space has weight at most continuum. -/
theorem dyadic_weight_of_four [DyadicSpace X] [h : Alpha.Space .four X] :
    WeightAtMostContinuum X :=
  weight_le_continuum_iff.mp (((dyadic_alpha_iff .four).mp h).le.trans lift_bounding_le)

/-- A copy of βℕ forces weight at least continuum, even in a larger universe. -/
private theorem beta_lower (h : ContainsBetaNat X) : 𝔠 ≤ weight X := by
  obtain ⟨f, hf⟩ := h.out
  obtain ⟨B, hb, hs⟩ := exists_basis_mk_le_weight X
  have he : IsEmbedding (fun p : StoneCechRemainder ↦ f p.val) :=
    hf.comp IsEmbedding.subtypeVal
  have h₀ := StoneCechRemainder.continuum_le_cardinal_basis
    (he.isInducing.isTopologicalBasis hb)
  have hm := (Cardinal.lift_le.{u}.mpr h₀).trans mk_image_le_lift
  rw [lift_continuum, lift_uzero] at hm
  exact hm.trans hs

/-- A dyadic α₄ space excludes the Stone–Čech compactification of ℕ. -/
theorem dyadic_no_beta_of_four [DyadicSpace X] [h : Alpha.Space .four X] :
    ¬ContainsBetaNat X :=
  fun hc ↦ ((dyadic_alpha_iff .four).mp h).not_ge (lift_bounding_le.trans (beta_lower hc))

/-- When the bounding number is maximal, the absence of βℕ suffices for α₁. -/
theorem dyadic_one_of_no_beta [DyadicSpace X] (h : ¬ContainsBetaNat X)
    (hb : boundingNumber = 𝔠) : Alpha.Space .one X := by
  refine Alpha.one_of_small_weight (lt_of_not_ge fun hn ↦ ?_)
  obtain ⟨g, hg⟩ := cube hn
  obtain ⟨f, hf⟩ := (containsBetaNat_of_cantorCube_embedding (B := boundingNumber.out)
    (by rw [mk_out, hb]) IsEmbedding.id).out
  exact h ⟨g ∘ f, hg.comp hf⟩

end CompactHausdorff

end TopologyByExample
