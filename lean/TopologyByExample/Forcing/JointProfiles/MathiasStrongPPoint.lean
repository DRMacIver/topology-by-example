/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.IteratedStrongPPoint
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.JointProfiles.StrongPPointKept
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.GroupingModels
import TopologyByExample.Forcing.Principles.BorelConjecture

/-!
# The Mathias models without strong P-points

The Mathias model has no strong P-point, and forcing with a Souslin tree adds none. So the profile
of the Mathias model followed by a Souslin tree is realised by a model with `𝔠 = ℵ₂` which has no
strong P-point and satisfies bounded localisation, Miller grouping and the separation and
unpredictability principles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation
open CoherentNormality

namespace UniverseProfile

/-- **The Mathias model followed by a Souslin tree.** `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture,
without strong P-points, and with bounded localisation, Miller grouping, the separation and
unpredictability principles and `𝔠 = ℵ₂`. -/
theorem exists_mathias_tree_noStrongPPoint (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (mathiasIterPoset M) (mathiasIterPoset M).one_mem_P
  have hCH := hM.ch
  have hc := Mathias.continuumEqAleph2In M hG hCH
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_mathias (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ mathiasIter_preserves_binarySouslinTree M hT hTS hG) hc
    (.of_mathias (Mathias.not_splittingNumberEqAleph1In M hG hCH)
      (Mathias.not_boundingNumberEqAleph1In M hG hCH)
      (.of_sparseAgreement (Mathias.sparseAgreementIn M hG hCH))) (by simp) (by simp)
  have hP : NoStrongPPointIn N.carrier := by
    cases hN with
    | mk hS hT hK => exact (Mathias.noStrongPPointIn hG hCH).souslinTree hS hT hK
  exact ⟨N, h, hN.continuumEqAleph2In hc, hP,
    hN.boundedLocalizationIn (boundedLocalizationIn_mathias hCH hG),
    (hN.treeStep.lastStep.millerGroupingIn_iff hc).mpr
      (allPic_mathias.millerGroupingIn hCH mathias_grouping.atLimits hG),
    hN.separationPrincipleIn, hN.unpredictabilityPrincipleIn⟩

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂` and without strong
P-points, together with the other principles known in the model. -/
theorem realised_mathias_noStrongPPoint :
    ∃ N : CTM.{u}, (withTree false false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier :=
  exists_mathias_tree_noStrongPPoint false

assert_standard_axioms Mathias.noPseudointersection
assert_standard_axioms freeIn_iterate
assert_standard_axioms Mathias.noStrongPPointIn
assert_standard_axioms exists_mathias_tree_noStrongPPoint
assert_standard_axioms realised_mathias_noStrongPPoint

end UniverseProfile

end TopologyByExample.Forcing
