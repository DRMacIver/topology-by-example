/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.OpenProblems.Resolved.ProjectiveBlockTranslations

/-!
# Countable transitive actions with fixed points

The projective block example for TBE-OP-6381 admits interchanges of any pair of
points. This gives the transitivity required in TBE-OP-11548.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveBlockObstruction

/-- The product of projective lines over the algebraic numbers answers TBE-OP-11548. -/
public theorem op11548 : FrontierMined.HomeomorphismObstructionRowMUA11548 := by
  obtain ⟨X, _, hc, _, _, _, ho, hf, _, _, _, _, hb, hs, _⟩ :=
    ProjectiveBlockTranslations.op6381
  refine ⟨X, inferInstance, inferInstance, hc, ho, ⟨fun x y ↦ ?_⟩, hs, hf⟩
  obtain ⟨f, h, _⟩ := hb.out x y
  exact ⟨f, h⟩

end TopologyByExample.OpenProblems.Resolved.ProjectiveBlockObstruction
