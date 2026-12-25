/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.Ground
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
public import TopologyByExample.Forcing.Boolean.Steps

/-!
# The Cohen stage in the joint models

Specialize the common preparation to a ground with a diamond sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

open UniverseProfile

/-- Reuse the preparation from the original Q-set recipes. -/
theorem prepare_cohen :
    CTM.Builds Ground (fun N : CTM.{u} => ∃ M₀ d, Pattern.Prepared M₀ N d) :=
  Pattern.prepare_cohen.pre fun _ h => ⟨h.1, diamondIn_implies_existsBinarySouslinTreeIn h.2⟩

end Signed

end TopologyByExample.Forcing
