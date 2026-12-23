/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.MixedIteration.Model

/-!
# Souslin's hypothesis and `𝔱 > ℵ₁` without Martin's axiom

A finite support iteration of `σ`-centred posets and Souslin trees gives a model with `𝔱 > ℵ₁`
and no Souslin trees in which `MA(ℵ₁)` fails.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- Some model has `𝔱 > ℵ₁` and no Souslin trees, and `MA(ℵ₁)` fails in it. -/
theorem realised_largeTowerNumber_noTree : (largeTowerNumber true).Realised.{u} := by
  obtain ⟨N, ht, hT, hM, -, -, hc⟩ := exists_ctm_noTower_noSouslin_notMartinAxiom.{u}
  exact ⟨N, holds_largeTowerNumber ht hc hM true (by simp [hT])⟩

end TopologyByExample.Forcing.UniverseProfile
