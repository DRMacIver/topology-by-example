/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedStrip.Base
public import TopologyByExample.Theorems.CompactRetractLayers

/-!
# Coherence and the compact-open group of the pinched strip

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PinchedStrip

open Space

private theorem layers : CoherentSpace Space ∧ CompactOpenHomeoGroup Space := by
  refine coherent_compactOpen_of_layers closed_base open_tip.isEmbedding ?_ continuous_proj
    proj_base embed_e.injective specializes_proj
  ext z
  cases z <;> simp

/-- Compact saturated sets have compact intersections. -/
theorem coherentSpace : CoherentSpace Space := layers.1

/-- Both group operations are continuous in the compact-open topology. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup Space := layers.2

end TopologyByExample.PinchedStrip
