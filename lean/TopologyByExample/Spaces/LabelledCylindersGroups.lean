/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersCompactification
public import TopologyByExample.Theorems.PointGames

/-!
# A topological W-group containing the labelled cylinder space

Compose the embedding into a Corson compactum with its embedding in a topological
W-group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Topology

namespace TopologyByExample.LabelledCylinders

/-- The Corson compactification supplies a W-group embedding. -/
theorem embedsInWGroup {ι : Type} [Infinite ι] : EmbedsInWGroup (Space ι) := by
  obtain ⟨K, _, _, _, he, -⟩ := corson_compactification ι
  have : EmbedsInWGroup K := PointGames.corson_group
  exact EmbedsInWGroup.of_embedding he

end TopologyByExample.LabelledCylinders
