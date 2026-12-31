/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.HomeoLift
public import TopologyByExample.Spaces.MarkedTriangle.Automorphism
public import TopologyByExample.Spaces.MarkedTriangle.Cover
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Lifting to the product cover

Change the universal lift of a homeomorphism by a deck translation
so that it has trivial twist in the second factor. It descends to a
map of the product cover, whose fixed points project to fixed points
of the original homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open CWComplexes
open PairedPlanes (Cover)

theorem normalized_lift (f : Space ≃ₜ Space) :
    ∃ (A : Symmetry) (L : C(Cover, Cover)), (∀ y, project (L y) = f (project y)) ∧
      ∀ (g : K × J) y, L (g • y) = (A.onKernel g.1, g.2) • L y := by
  have := PairedPlanes.contractible
  have := PairedPlanes.locallyPathConnected
  obtain ⟨M, a, hm, he⟩ := lift_with_automorphism covering f
  obtain ⟨z, A, hz⟩ := normalize a
  refine ⟨A, ⟨fun y ↦ z • M y, (continuous_const_smul z).comp M.continuous⟩, fun y ↦ ?_,
    fun g y ↦ ?_⟩
  · exact (covering.map_smul z).trans (hm y)
  change z • M (product g • y) = product (A.onKernel g.1, g.2) • z • M y
  rw [he, ← hz, ← mul_smul, ← mul_smul, inv_mul_cancel_right]

theorem descend_lift (A : Symmetry) (L : C(Cover, Cover))
    (he : ∀ (g : K × J) y, L (g • y) = (A.onKernel g.1, g.2) • L y) :
    ∃ h : C(SurfacePair, SurfacePair), ∀ y, projectPair (L y) = h (projectPair y) := by
  let h : SurfacePair → SurfacePair := Quotient.lift (projectPair ∘ L) fun x y hxy ↦ by
    obtain ⟨g, rfl⟩ := (show ∃ g : K × J, g • y = x from hxy)
    exact (congrArg projectPair (he g y)).trans (coveringPair.map_smul _)
  have hc : Continuous h := coveringPair.isOpenQuotientMap.isQuotientMap.continuous_iff.mpr
    (coveringPair.continuous.comp L.continuous)
  exact ⟨⟨h, hc⟩, fun _ ↦ rfl⟩

theorem homeomorphism_fixed_of_lift
    (h : ∀ (A : Symmetry) (L : C(Cover, Cover)) (g : C(SurfacePair, SurfacePair)),
      (∀ y, projectPair (L y) = g (projectPair y)) →
      (∀ (k : K × J) y, L (k • y) = (A.onKernel k.1, k.2) • L y) →
      Lefschetz.number g ≠ 0) : HomeomorphismFixedPointProperty Space := by
  constructor
  intro f
  obtain ⟨A, L, hf, he⟩ := normalized_lift f
  obtain ⟨g, hg⟩ := descend_lift A L he
  obtain ⟨hc, hw⟩ := finitePair
  obtain ⟨x, hx⟩ := Lefschetz.lefschetz g (h A L g hg he)
  obtain ⟨y, rfl⟩ := coveringPair.surjective x
  obtain ⟨a, ha⟩ := coveringPair.apply_eq_iff_mem_orbit.mp ((hg y).trans hx)
  exact ⟨project y, (hf y).symm.trans ((congrArg project ha.symm).trans
    (covering.map_smul (product a)))⟩

end TopologyByExample.TriangleGroups.Marked
