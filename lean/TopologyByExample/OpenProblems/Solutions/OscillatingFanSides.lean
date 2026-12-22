/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.Spaces.DispersionWedges
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.ScatteredDispersionFixedPoint
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05

/-!
# Two further questions about dispersion and fixed points

An isolated point must specialize to the dispersion point. In a scattered
space this constrains continuous maps on a dense set. To force failure of
semiregularity instead, attach the one-point compactification of the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace OnePoint
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

open FrontierMined

/-- TBE-OP-8718. Scattered spaces with dispersion points have the fixed-point property. -/
public theorem op8718 : ¬Curated100Frontier8718 := by
  rintro ⟨X, t, hd, hs, hf⟩
  exact hf fixedPointProperty_of_scattered_dispersionPoint

/-- TBE-OP-9261. Attach the one-point compactification of the rational line. -/
public theorem op9261 : Curated100Frontier9261 := by
  obtain ⟨X, t, hm, -, hd, hf⟩ := witness
  have : HasClosedPoint X := ⟨hd.exists_point.choose, isClosed_singleton⟩
  have : HasClosedPoint (OnePoint ℚ) := ⟨∞, isClosed_singleton⟩
  have : HasDispersionPoint (OnePoint ℚ) :=
    { toPreconnectedSpace := OpcRationals.dispersion_point.1
      exists_point := ⟨∞, fun s h ↦ OpcRationals.dispersion_point.2 s (fun h' ↦ h h' rfl)⟩ }
  refine ⟨ClosedPointWedge (OnePoint ℚ) X, inferInstance,
    ClosedPointWedge.hasDispersionPoint_of_t1_t1,
    fun h ↦ hf (wedge_fixedPointProperty_iff.mp h).2, ?_⟩
  exact DispersionWedges.wedge_obstruction (a := ∞) (b := ↑(0 : ℚ)) (c := ↑(1 : ℚ))
    (fun _ ho ha ↦ OpcRationals.dense_of_mem_nhds_infty (ho.mem_nhds ha))
    isClosed_singleton isClosed_singleton (by simp) (by simp) (by simp)

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
