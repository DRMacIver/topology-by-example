/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceExtension
public import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# The positive CH direction for embedding complete Moore spaces

The embedding has closed image, and even locally finite families of
nonempty open sets in the extension are finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.EscapingTraceSolution

open Set Cardinal EscapingTraces Opit1SetTheoretic

/-- The positive consistency direction of TBE-OP-4075. -/
theorem op4075 (hc : continuum.{0} = ℵ₁) : ReedSeparableCompleteMooreEmbedsDfccMoore := by
  rintro X t hr ht hs ⟨G, hg, hb, hc'⟩
  have h : IsCompleteDevelopment G := ⟨hg, hb, hc'⟩
  obtain ⟨Y, tY, e, hy, he, hd⟩ := separable_ch hc ⟨G, h⟩
  exact ⟨Y, tY, e, CompactTraceAdapter.moore hy, he.isEmbedding, hd⟩

end TopologyByExample.OpenProblems.Resolved.EscapingTraceSolution
