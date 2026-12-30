/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Line
public import TopologyByExample.Theorems.PrefixLayers.Complete
public import TopologyByExample.Theorems.PrefixLayers.Separate

/-!
# Compact ordered spaces producing perfectly normal counterexamples to a star covering property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open Cardinal WeakPPoints MrowkaQSetConstruction

/-- Work with a normal tree space and a bound on the size of an
unbounded family. Neither hypothesis mentions the ordered space. -/
theorem from_line [ZeroDimensionalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]
    (hl : ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder)
    (h : ¬SeparableSpace K) (hn : NormalSpace (MrowkaQSet cantorQ))
    (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) :
    ∃ d : Diagram Stage K, WeaklyLocallyCompactSpace d.Space ∧
      UltranormalSpace d.Space ∧ PerfectlyNormalSpace d.Space ∧
      ¬ StarCover.StronglyStarLindelof d.Space := by
  have := stage_uncountable
  obtain ⟨d, hp, hc⟩ := line_diagram hl h
  have hu := d.ultranormal (dominated_of_small ((mk_index ℵ₁).trans_lt hb)) (hc hn)
  exact ⟨d, d.compact_neighbourhoods, hu, d.perfect hu, d.not_strongly_star hp⟩

end

end TopologyByExample.PrefixLayers
