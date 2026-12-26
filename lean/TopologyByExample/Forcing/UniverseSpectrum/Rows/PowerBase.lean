/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Basic
public import TopologyByExample.Forcing.LargePower.Base

/-!
# The first stage for large powers

From any model of GCH, add `ℵ₃` subsets of `ω₁` by countable conditions. The forcing
keeps CH, gives diamond (hence a Souslin tree), and raises the power of `ω₁`.
This is also a strict witness to the CH profile with a tree.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- A ground for the next stage, itself obtained by nontrivial forcing. -/
theorem builds_powerBase : CTM.Builds CommonGround PowerBase.{u} := by
  apply CTM.Builds.single
  rintro M ⟨h, -⟩
  exact CTM.Next.of_change M (addOmega1Poset M.carrier (aleph3In M.carrier) aleph3In_mem)
    (fun hp ↦ hp.large (h _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In))
    fun _ hG ↦ powerBase_of_ch (gchIn_implies_chIn h) hG

end TopologyByExample.Forcing.UniverseProfile.Pattern
