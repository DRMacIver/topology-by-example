/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Monotone
public import TopologyByExample.Theorems.LuzinResolution.Obstruction
public import TopologyByExample.Theorems.LuzinResolution.Boxes
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Which resolved prisms are monotonically normal?

The positive part is dense and second countable, so the cube has
ccc. Monotone normality is therefore equivalent to having only
countably many sites in the prism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Every resolved prism has a dense second countable open subspace. -/
theorem positive_dense (E : Set ℝ) : Dense {p : Space E | 0 < v p} := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨p, hp, hp'⟩ := above_nonempty ho hn
  exact ⟨p, hp', hp⟩

theorem separable (E : Set ℝ) : SeparableSpace (Space E) := by
  have hs : (sites {p : Space E | 0 < v p}).Countable := by
    refine countable_empty.mono ?_
    rintro _ ⟨p, hp, hx⟩
    exact (ne_of_gt hp hx.2).elim
  have := secondCountable_of_sites hs
  exact (positive_dense E).denseRange_subtypeVal.separableSpace continuous_subtypeVal

theorem monotoneNormal_iff (hb : ∀ x ∈ E, |x| ≤ 1) :
    MonotonicallyNormalSpace (Space E) ↔ E.Countable := by
  constructor
  · intro h
    have := separable E
    exact countable_of_large hb (FullyClosedMaps.countable_mn
      continuous_base (fullyClosed E) countableChainCondition_of_separableSpace)
  intro h
  have := h.to_subtype
  exact monotoneNormal_of_metrizable

end TopologyByExample.LuzinResolution
