/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CountableDispersionSet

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
