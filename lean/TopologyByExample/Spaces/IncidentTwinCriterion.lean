/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSelector
public import TopologyByExample.Spaces.IncidentTwinComplete

/-!
# The incident graph criterion for continuous Urysohn separation

Both rules for choosing a separating clopen set persist locally.
On a selective base, the cutoff condition is also necessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology UrysohnSeparators

variable (G : Graph)

theorem strong_of_cutoffs (hc : G.Cutoffs) : Strong G.Space := by
  obtain ⟨n, hn⟩ := hc
  choose V hv hs h₁ h₂ using G.separator n hn
  refine strong_of_clopen V hv hs (fun p ↦ ?_)
  by_cases hp : p.val ∈ G.rectangles n
  · obtain ⟨a, i, j, h, hi, hj⟩ := hp
    have hu := ((G.tail_open a i (n a)).prod
      (G.tail_open a j (n a))).mem_nhds (show p.val ∈ _ from ⟨hi, hj⟩)
    filter_upwards [(continuous_subtypeVal.continuousAt (x := p)).preimage_mem_nhds hu]
      with q hq
    exact (h₁ q a i j h hq.1 hq.2).trans (h₁ p a i j h hi hj).symm
  have he : G.key p.val.1 ≠ G.key p.val.2 := fun e ↦ hp (G.rectangles_of_eq n e p.property)
  have hu := (G.rectangle_closed n).isOpen_compl.mem_nhds hp
  filter_upwards [(continuous_subtypeVal.continuousAt (x := p)).preimage_mem_nhds hu,
    letter_local G.key G.continuous_key p he] with q hq h
  exact (h₂ q hq).trans (h.trans (h₂ p hp).symm)

theorem strong_iff (hs : G.base.Selective) : Strong G.Space ↔ G.Cutoffs :=
  ⟨G.cutoffs_of_strong hs, G.strong_of_cutoffs⟩

theorem full_strong_iff (hs : G.base.Selective) (hf : G.Full) :
    Strong G.Space ↔ G.base.extra.Countable :=
  (G.strong_iff hs).trans ⟨G.full_countable hf, G.countable_cutoffs⟩

end TopologyByExample.IncidentTwins.Graph
