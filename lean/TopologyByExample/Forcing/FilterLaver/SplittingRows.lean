/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.FilterLaver.SplittingModel
import TopologyByExample.Forcing.JointProfiles.Continuum
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.Universe.Borel

/-!
# Filled sequential families with a `Q`-set and `𝔰 = ℵ₁ < 𝔟`

There is a model in which every sequential family of `ℵ₁` sets of natural numbers has an infinite
pseudo-intersection, `𝔰 = ℵ₁`, the numbers `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, there is an
uncountable `Q`-set, and every increasing `ω₁`-tower has inseparable steps. Souslin trees can exist
or not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile FilterLaver

namespace FilterLaver

/-- The profile of the final model together with filled sequential families and inseparable
steps. -/
private theorem realised_splitting (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier ∧
      InseparableStepsIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨B, G, hG, hU, hN, hc, -, hs, hb, hcov, hQ, hT⟩ :=
    exists_filled_splitting_extension (sh = true) M hGCH (diamondStatIn_of_satisfies_axL hL)
      (diamondIn_implies_existsBinarySouslinTreeIn hD)
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact ⟨M.extend _ hG, (InvariantValues.of_large (iff_of_true rfl hs)
    (iff_of_true rfl hb) (iff_of_true rfl hcov) (iff_of_true rfl hn) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) hT, hc, hN,
    hU.inseparableStepsIn (gchIn_implies_chIn hGCH) hG⟩

end FilterLaver

/-- **Filled sequential families with a `Q`-set, a Souslin tree and `𝔰 = ℵ₁ < 𝔟`.** In one model
`𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree,
`𝔠 = ℵ₂`, all sequential families of `ℵ₁` sets of natural numbers have infinite
pseudo-intersections, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_splitting_qset_tree_filled : ∃ N : CTM.{u},
    (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier ∧
      InseparableStepsIn N.carrier :=
  FilterLaver.realised_splitting false

/-- **Filled sequential families with a `Q`-set, no Souslin trees and `𝔰 = ℵ₁ < 𝔟`.** In one
model `𝔰 = ℵ₁` and `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin
trees, `𝔠 = ℵ₂`, all sequential families of `ℵ₁` sets of natural numbers have infinite
pseudo-intersections, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_splitting_qset_noTree_filled : ∃ N : CTM.{u},
    (withQSet true true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SequentialFamiliesFilledIn N.carrier ∧
      InseparableStepsIn N.carrier :=
  FilterLaver.realised_splitting true

assert_standard_axioms realised_splitting_qset_tree_filled
assert_standard_axioms realised_splitting_qset_noTree_filled

end TopologyByExample.Forcing
