/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# Narrow forcing among the coding stages

The sequence of Cohen reals retains long constant runs. This gives small
bounding and splitting, while the narrow stages raise uniformity.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.RandomTreeIteration.QSet`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Coding over Cohen with small splitting but large uniformity. -/
theorem codes_narrow (sh : Bool) : (splitBD true true true).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨B, -, -, hB⟩ := exists_narrow_book h sh
  exact hB.step

end TopologyByExample.Forcing.UniverseProfile.Pattern
