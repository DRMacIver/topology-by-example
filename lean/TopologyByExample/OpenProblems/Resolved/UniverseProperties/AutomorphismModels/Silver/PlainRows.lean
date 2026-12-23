/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Collapse
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.PowerRows

/-!
# Trivial automorphisms with `non(ℳ) = ℵ₁`, `cov(ℳ) = ℵ₂` and `2^ℵ₁ = 𝔠`

The collapse of the power set of `ω₁` to `ω₂` turns the two models of `𝔠 = ℵ₂ < 2^ℵ₁` with trivial
automorphisms, without and with a Souslin tree, into models of `2^ℵ₁ = 𝔠 = ℵ₂` in which the other
values are the same and the automorphisms are still trivial.

* `exists_noTree_plain_automorphismsInduced`: the model without Souslin trees.
* `exists_tree_plain_automorphismsInduced`: the model with a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel

/-- A model of `2^ℵ₁ = 𝔠 = ℵ₂` with `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, without Souslin
trees and without uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_noTree_plain_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  let ⟨W, h, hc, ha⟩ := exists_noTree_automorphismsInduced.{u}
  exists_collapse_automorphismsInduced W rfl h hc ha

/-- A model of `2^ℵ₁ = 𝔠 = ℵ₂` with `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = ℵ₂`, with a Souslin
tree and without uncountable `Q`-sets, in which each automorphism of the subsets of `ω` modulo
finite sets is induced by a relation with finite rows. -/
theorem exists_tree_plain_automorphismsInduced : ∃ N : CTM.{u}, letI := N.model
    (UniverseProfile.withTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  let ⟨W, h, hc, ha⟩ := exists_tree_automorphismsInduced.{u}
  exists_collapse_automorphismsInduced W rfl h hc ha

assert_standard_axioms exists_noTree_plain_automorphismsInduced
assert_standard_axioms exists_tree_plain_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
