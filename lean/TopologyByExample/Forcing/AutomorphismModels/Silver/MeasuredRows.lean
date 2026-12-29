/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.MillerMix
public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.MeasuredTrees.OneStep

/-!
# Trivial automorphisms with small category invariants and large dominating number

Measured trees catch names, while keeping the random points needed to bound the
covering number. They also preserve rows, so the uniformity number stays small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open MeasuredTrees RowHitting UniverseProfile

/-- The measured-tree order can serve as the catching iterand in a Silver iteration. -/
theorem isCatcher_measured : IsCatcher (fun M : CTM.{u} ↦ measuredSpec M) where
  isPicIn _ := supplies_measured_isPicIn
  keepsEscape _ := supplies_measured_rowPreserving.mono fun _ _ h ↦ h.keepsEscape
  catching _ := supplies_measured_catching
  addsReal _ := supplies_measured_addsReal
  preservesSouslin _ := supplies_measured_preservesSouslin

/-- The Miller, Silver and measured-tree model with either choice of the last two parameters. -/
theorem exists_miller_measured (power tree : Bool) : ∃ N : CTM.{u},
    (withoutQSet power tree true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_miller_mix isCatcher_measured (fun _ _ _ _ _ _ ↦ supplies_measured_pointSteps)
    (.small fun _ ↦ supplies_measured_rowPreserving) power tree

assert_standard_axioms exists_miller_measured

end TopologyByExample.Forcing.TrivialInPowerRows
