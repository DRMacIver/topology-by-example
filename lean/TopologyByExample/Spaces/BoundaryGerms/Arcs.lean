/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Distinct
public import TopologyByExample.Spaces.BoundaryGerms.Interpolate
public import TopologyByExample.Theorems.BoundaryGerms.Paths

/-!
# Precisely which pairs can be joined by an arc

For points with distinct projections, use a simple path which
rises off the lower edge. An embedding of the interval in this
space always projects injectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

theorem arc_iff (x y : Square) :
    (∃ q : Path x y, IsEmbedding q) ↔ square.project x ≠ square.project y := by
  constructor
  · rintro ⟨q, hq⟩ h
    apply zero_ne_one (α := I)
    apply injective_projection hq
    rwa [comp_apply, comp_apply, q.source, q.target]
  intro h
  obtain ⟨p, hc, hi, hx, hy, hp⟩ := simple_path _ _ h
  obtain ⟨q, he⟩ := square.lift_path hc hx hy (fun t h₀ h₁ ↦ above (hp t h₀ h₁))
  refine ⟨q, IsEmbedding.of_comp q.continuous square.continuous_project ?_⟩
  rw [he]
  exact (hc.isClosedEmbedding hi).isEmbedding

end TopologyByExample.BoundaryGerms
