/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.ChartCover
import TopologyByExample.Theorems.Condensed.CompactRepresentables
import TopologyByExample.Theorems.Condensed.EpiDescent

/-!
# Quasicompactness after doubling a point

The disjoint sum of the two charts is compact Hausdorff and gives an epimorphism
onto the condensed set of the doubled space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Doubling a point of a compact Hausdorff space gives a quasicompact condensed set. -/
theorem quasicompact_withOrigins {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X) : Quasicompact (obj (WithOrigins X p Bool)) := by
  have := epi_coverMap p
  exact (quasicompact_obj (X ⊕ X)).of_epi (map (Charts.coverMap p))

end TopologyByExample.CondensedTopology.Ordinary
