/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.LocalProperties

/-!
# Feeble compactness for spaces with finite neighbourhoods

If every point has a finite neighbourhood then any disjoint sequence of
open sets is locally finite. Feeble compactness therefore forces the
regular open algebra to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- A locally finite feebly compact space has finite cellularity. -/
theorem FeeblyCompactSpace.regularOpens_of_locallyFinite {X : Type*} [TopologicalSpace X]
    [LocallyFiniteSpace X] (h : FeeblyCompactSpace X) : CountablyManyRegularOpenSets X := by
  apply NoCellularSequence.countablyManyRegularOpenSets
  intro U ho hn hd
  obtain ⟨x, hx⟩ := h U ho hn
  obtain ⟨V, hv, hf⟩ := LocallyFiniteSpace.out x
  have hs (y : X) : {n | y ∈ U n}.Subsingleton := by
    intro i hi j hj
    exact by_contra fun hne ↦ disjoint_left.mp (hd hne) hi hj
  apply Nat.frequently_atTop_iff_infinite.mp (hx V hv)
  exact (hf.biUnion fun y _ ↦ (hs y).finite).subset fun i ⟨y, hy, hy'⟩ ↦
    mem_iUnion₂.mpr ⟨y, hy, hy'⟩

end TopologyByExample
