/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealIntersections
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseSplitting
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# A nodec ω-resolvable cut-point space

An ideal refinement of the line retains its connectedness and all
of its cuts by points. Intersecting maximal codense ideals preserves
the chosen disjoint dense sets while making nowhere dense sets closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaIdealLine

/-- The real line admits countably many pairwise disjoint dense subsets. -/
theorem splitting : OmegaResolvableSpace ℝ := by
  have : TDSpace ℝ := tdSpace_of_t1Space
  have : CountablePiCharacter ℝ := CountablePiCharacter.of_first
  exact exists_disjoint_dense_sequence fun h ↦
    (hasIsolatedPoint_iff_not_perfectSpace.mp h) inferInstance

/-- The corresponding refinement of the line. -/
abbrev Space := OmegaRefinement.Space splitting

/-- The ordinary metric gives a coarser topology. -/
theorem submetrizable : SubmetrizableSpace Space := LocalRefinement.submetrizable

/-- Nowhere dense sets are closed in this topology. -/
theorem nodec : NodecSpace Space := OmegaRefinement.nodec splitting

/-- The original disjoint dense subsets stay dense. -/
theorem omegaResolvable : OmegaResolvableSpace Space := OmegaRefinement.omegaResolvable splitting

/-- Each point still cuts the line. -/
theorem cutPointSpace : CutPointSpace Space := by
  have : PreconnectedSpace Space :=
    LocalRefinement.preconnected_of_codense (OmegaRefinement.codense splitting)
  exact cutPointSpace_of_continuous_equiv_real LocalRefinement.toBase
    LocalRefinement.continuous_toBase

end TopologyByExample.OmegaIdealLine
