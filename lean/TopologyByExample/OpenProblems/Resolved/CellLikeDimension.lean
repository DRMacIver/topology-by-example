/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.CellLike.DimensionRaising

/-!
# TBE-OP-0087. A cell-like map from dimension two to infinite dimension

The source of the constructed map has dimension exactly two.
The main theorem supplies the prescribed Hilbert cube contractions
of all fibres. Only the convention for covering dimension changes
in the catalogue statement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open Opit1GeneralContinuaAlgCp

/-- Pol's Problem 5 on a two-dimensional compactum. -/
public theorem polCellLikeMapTwoDimOntoInfiniteDim : PolCellLikeMapTwoDimOntoInfiniteDim := by
  obtain ⟨X, Y, tX, tY, f, hX, mX, hY, mY, hx, -, hy, hf⟩ :=
    CellLike.dimension_raising 0
  exact ⟨X, Y, tX, tY, f, hX, mX, hY, mY, DimBasic.coveringDimLe_iff.mpr hx,
    fun n h ↦ hy n (DimBasic.coveringDimLe_iff.mp h), hf⟩

end TopologyByExample.OpenProblems.Resolved
