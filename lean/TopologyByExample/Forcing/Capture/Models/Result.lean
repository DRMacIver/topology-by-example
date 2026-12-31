/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.History
public import TopologyByExample.Forcing.JointProfiles.OneBoundModels
public import TopologyByExample.Forcing.Universe.Cell

/-!
# What the capture iterations yield together

The history is used for uniform presentations. The additional conclusions matter
when we pass to a further extension, for example by forcing with a Souslin tree
to remove uncountable Q-sets while keeping the cardinal characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- The joint conclusions of a capture iteration, all in the same model. -/
structure CaptureResult (M N : CTM.{u}) (v : UniverseProfile) : Prop where
  profile : v.Holds N.carrier
  history : Nonempty (M.History N)
  continuum : ContinuumEqAleph2In N.carrier
  localization : OneBoundLocalizationIn N.carrier
  /-- When there is a Souslin tree, there are two whose product is ccc. -/
  pair : v.souslinHypothesis = false → SouslinPairIn N.carrier

end TopologyByExample.Forcing
