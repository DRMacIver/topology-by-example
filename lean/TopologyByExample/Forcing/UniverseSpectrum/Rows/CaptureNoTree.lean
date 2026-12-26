/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Capture
public import TopologyByExample.Forcing.Capture.Models.QSetNoTree

/-!
# Uniform Q-set recipes with the Souslin hypothesis

The mixed iteration works over any diamond ground with small power at
`ℵ₁`, so its profile can also be used in a Boolean lottery.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Uniform recipe for `2 Q S` over any common ground. -/
theorem uniform_capture_qset_noTree :
    UniformlyPresented.{u} (withQSet false true true false true false false true) :=
  uniform_of_smallDiamond rfl history_capture_qset_noTree

end TopologyByExample.Forcing.UniverseProfile.Pattern
