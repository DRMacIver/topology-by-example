/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.TightnessModels.MathiasSouslin
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.Iterand
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Silver.MathiasEscape

/-!
# Trivial automorphisms with Mathias forcing

Add Mathias forcing to the iteration of Silver forcing and Cohen forcing. Then all of `𝔰`, `𝔟`,
`cov(ℳ)` and `non(ℳ)` are `ℵ₂ = 𝔠` in the last model. Mathias forcing keeps escapes, so each
automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite rows.
There are such models with and without Souslin trees, and with each value of `2^ℵ₁ > 𝔠`.

* `exists_mathias_noTree_automorphismsInduced`, `exists_mathias_tree_automorphismsInduced`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration ProperPreservation PartitionForcing

/-- The values which Mathias forcing gives. -/
private theorem givesValues_mathias {C : Iterands.{u}} :
    GivesValues cohens (fun M ↦ mathiasIterSpec M) C false true true true true false false := by
  intro M T hT hCH hTr hAll G hG
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_nonlimit
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_nonlimit
  have hcov := hAll.not_meagreCovering hCH hG
    (cofinally_silverMix_left hT hTr (supplies_cohen_addsCohen M _ _))
  exact .of_large (iff_of_false Bool.false_ne_true hs) (iff_of_true rfl hb) (iff_of_true rfl hcov)
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)

/-- A model in which all of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are `𝔠 = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, without Souslin trees, in which each automorphism of the subsets of `ω` modulo finite
sets is induced by a relation with finite rows. -/
theorem exists_mathias_noTree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_noTree_of_iterand isCatcher_cohen givesValues_mathias
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _) power

/-- A model in which all of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are `𝔠 = ℵ₂`, with either value of
`2^ℵ₁ > 𝔠`, with a Souslin tree and without uncountable `Q`-sets, in which each automorphism of the
subsets of `ω` modulo finite sets is induced by a relation with finite rows. -/
theorem exists_mathias_tree_automorphismsInduced (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_tree_of_iterand isCatcher_cohen givesValues_mathias
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
    (fun _ ↦ supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape)
    (fun _ ↦ supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N) power

assert_standard_axioms exists_mathias_noTree_automorphismsInduced
assert_standard_axioms exists_mathias_tree_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
