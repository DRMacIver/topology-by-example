/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.CanjarQSet.Model
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Coding with large splitting and small bounding

The labels from the preparation permit the iteration of Canjar stages to
preserve an unbounded family. Erasing the labels then gives the ordinary
bounding assertion.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Coding with Canjar stages and optional tree stages. -/
theorem codes_canjar (sh : Bool) : (splitBD false true true).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨B, hr, hB⟩ := CanjarQSet.exists_book h.toCohenStart sh
  refine CodeAt.step (P := B.poset B.index_top)
    (h.codeAt hr h.isCountableIn_questions fun G hG ↦ ?_)
  obtain ⟨hb, hs, hT⟩ := hB G hG
  exact ⟨iff_of_false Bool.false_ne_true hs, hb, iff_of_true rfl
    (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs), hT⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
