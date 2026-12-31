/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
import TopologyByExample.Forcing.AutomorphismModels.Silver.MillerMix
import TopologyByExample.Forcing.BranchingTower.RandomReal

/-!
# Trivial automorphisms with `𝔟 = cov(ℳ) = ℵ₁` and large `𝔡` and `non(ℳ)`

Over a model of the diamond principle with `2^ℵ₁ > ℵ₂`, iterate with countable supports Silver
forcing and random forcing, each at a reaching set of limit stages, and Miller forcing at the other
even stages. The random reals give `non(ℳ) > ℵ₁`, and the Miller reals give `𝔡 > ℵ₁`. The iterands
preserve the sets of intervals which are closed under shrinking, so `𝔰 = 𝔟 = ℵ₁`. Each element of
the last model belongs to a countable elementary submodel over which some point of the ground model
is random, so `cov(ℳ) = ℵ₁`. Each automorphism of the subsets of `ω` modulo finite sets is induced
by a relation with finite rows. If the poset destroying Souslin trees is used at the odd stages,
then there are no Souslin trees. If random forcing is used there, then the Souslin trees of the
ground model remain. The collapse of the power set of `ω₁` gives models of `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TrivialInPowerRows Forcing.TrivialMiller Forcing.UniverseProfile

/-- With cofinally many random stages, the uniformity number is large. -/
theorem exists_miller_random (power tree : Bool) : ∃ N : CTM.{u},
    (withoutQSet power tree true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_miller_mix isCatcher_random (fun _ _ _ _ _ _ ↦ supplies_random_pointSteps)
    (.large Forcing.BranchingTower.supplies_random_makesMeagre fun _ ↦ supplies_random_intervals)
    power tree

assert_standard_axioms exists_miller_random

end TopologyByExample.TrivialGluing
