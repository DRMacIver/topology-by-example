/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.CellLike.CubeDimensionRaising

/-!
# Pol's five-cube and six-cube questions

Embed the two-dimensional compactum in the cube and collapse the
original fibres. This preserves a closed copy of the infinite-dimensional image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open Opit1GeneralContinuaAlgCp
open scoped unitInterval

/-- The cube statement in the dimension convention of Pol's problems. -/
theorem polCellLikeMapCubeOntoInfiniteDim (d : ℕ) (hd : 5 ≤ d) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : (Fin d → I) → Y),
      CompactSpace Y ∧ TopologicalSpace.MetrizableSpace Y ∧
      (∀ n : ℕ, ¬ CoveringDimLe n Y) ∧ IsCellLikeMap f := by
  obtain ⟨Y, tY, f, hy, hm, h, hf⟩ := CellLike.cube_dimension_raising d hd
  exact ⟨Y, tY, f, hy, hm, fun n hn ↦ h n (DimBasic.coveringDimLe_iff.mp hn), hf⟩

/-- TBE-OP-0706, the five-cube. -/
theorem polCellLikeMapFiveCubeOntoInfiniteDim : PolCellLikeMapFiveCubeOntoInfiniteDim :=
  polCellLikeMapCubeOntoInfiniteDim 5 le_rfl

/-- TBE-OP-0923, the six-cube. -/
theorem polCellLikeMapSixCubeOntoInfiniteDim : PolCellLikeMapSixCubeOntoInfiniteDim :=
  polCellLikeMapCubeOntoInfiniteDim 6 (by decide)

end TopologyByExample.OpenProblems.Resolved
