/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactSites
public import TopologyByExample.Spaces.CayleyCompactExamples
public import TopologyByExample.Spaces.CayleyProfiniteExamples
public import TopologyByExample.Theorems.CountableActionsThick

/-!
# Large compact networks with prescribed symmetries

Attach the same large pointed continuum along the source vertices.
The attachment sites are preserved even when the action is free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Cayley.Compact

namespace Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)
  [TotallyDisconnectedSpace E] [TotallyDisconnectedSpace B] [CompactSpace B]
  [CompactSpace E] [T2Space E] [T2Space B]

/-- All sources in a nonempty network form an invariant set of attachment sites. -/
def attachments (b : B) : Thickening.Data D.Point where
  sites := range (D.vertex false)
  closed := (D.embeds_vertex false).isClosed_range
  dense := D.dense_non_sources
  nonempty := ⟨_, mem_range_self b⟩
  td := (D.embeds_vertex false).toIsEmbedding.isTotallyDisconnected_range.mpr inferInstance
  invariant := D.maps_sources

end Diagram

namespace Ends

variable (H F : Type) [Group H] [Group F] [Infinite H] [Countable H] [Finite F]

/-- Attach copies over the sources, including the ends on that side. -/
abbrev large := (orbit H F).diagram.attachments ((orbit H F).incl 1)

end Ends

namespace Profinite

variable (G : Type) (n : ℕ) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- The attachment sites in the profinite network include any fixed sources. -/
abbrev large := (diagram G n).attachments (.inl 1)

end Profinite

end TopologyByExample.Cayley.Compact
