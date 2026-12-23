/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.QSetRows
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.MathiasMix

/-!
# Trivial automorphisms with an uncountable `Q`-set and `𝔰, 𝔟 > ℵ₁`

There are models of `𝔠 = 2^ℵ₁ = ℵ₂` with an uncountable `Q`-set, `𝔱 = ℵ₁` and
`𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` in which each automorphism of the subsets of `ω` modulo finite sets
is induced by a relation with finite rows, both with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel TrivialInPowerRows UniverseProfile

/-- **Trivial automorphisms with an uncountable `Q`-set and `𝔰, 𝔟 > ℵ₁`.** A model of
`𝔠 = 2^ℵ₁ = ℵ₂` with `𝔱 = ℵ₁`, `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₂` and an uncountable `Q`-set, in which
each automorphism of the subsets of `ω` modulo finite sets is induced by a relation with finite
rows. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_mathias_automorphismsInduced (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, S, G, hG, h, hc, hp⟩ := exists_prepared_qSet_mathias.{u} sh
  exact ⟨M.extend _ hG, hp, hc, h.automorphismsInducedIn⟩

assert_standard_axioms exists_qSet_mathias_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
