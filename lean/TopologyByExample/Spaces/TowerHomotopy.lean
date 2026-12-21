/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CircleTowerEuler
import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.CompactLoopTorsion
import TopologyByExample.Theorems.CWCompact1D

/-!
# Homotopy groups of the two-sided circle tower

The compact images needed to test higher homotopy groups and torsion in the
fundamental group lie in initial segments of the homotopy type of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CircleTower

open CWComplexes CWManifolds

/-- Every based sphere of dimension at least two contracts in an initial segment. -/
theorem aspherical : AsphericalSpace Space := by
  apply aspherical_of_compact_support
  intro K hk
  obtain ⟨n, h⟩ := bounded K hk
  exact ⟨stage n, h, (asphericalSpace_iff_of_homotopyEquiv (equiv n)).mpr circle_aspherical⟩

/-- A loop and a nullhomotopy of a positive power fit in one initial segment. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space := by
  apply torsionFree_of_compact_support
  intro K hk
  obtain ⟨n, h⟩ := bounded K hk
  exact ⟨stage n, h, (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv
    (equiv n)).mpr circle_torsionFreeFundamentalGroup⟩

end TopologyByExample.CircleTower
