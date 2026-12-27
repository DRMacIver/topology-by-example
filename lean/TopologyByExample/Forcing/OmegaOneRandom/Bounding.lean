/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OmegaOneRandom.Common
public import TopologyByExample.Forcing.RandomTrees.Frame
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.JointProfiles.RandomValues
import TopologyByExample.Forcing.RandomTrees.GroundModels

/-!
# A small splitting number without Souslin trees

Alternating the forcing for directed ideals with Hechler forcing makes the bounding
and meagre covering numbers large. Adding random reals lowers the covering number,
and the principle for ideals rules out Souslin trees in this extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

namespace UniverseProfile

/-- For either power of `ℵ₁`, there is a model with `𝔰 = cov(ℳ) = ℵ₁ < 𝔟 = 𝔠 = ℵ₂`,
no Souslin trees, splitting reals with supports and the splitting diamond. -/
theorem exists_random_bounding_noTree_supportedSplitting (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SupportedSplittingIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      ¬ MillerGroupingIn N.carrier ∧ ¬ MillerApproximationIn N.carrier ∧
      ¬ SmallHittingIn N.carrier ∧ BorelGuessesMissedIn N.carrier := by
  obtain ⟨W, hW, hb, hC⟩ := RandomTrees.exists_hechler_idealGround.{u}
  obtain ⟨N, h, hc, hs, hd, hn, hm, hg⟩ :=
    exists_randomAleph2_noTree W hW.principle hW.continuum hW.power
      (fun _ hG ↦ randomPoset_values_of_not_covering W (iff_of_true rfl hb) hC
        aleph2In_mem isOrdinal_aleph2In (omega_subset_alephNatIn 2) (fun _ h ↦ h) hG) power
  exact ⟨N, h, hc, hs, hd, hn, hm.grouping, hm.approximation, hm.hitting, hg⟩

assert_standard_axioms exists_random_bounding_noTree_supportedSplitting

end UniverseProfile

end TopologyByExample.Forcing
