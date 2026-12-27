/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.C0VectorDual
public import TopologyByExample.Theorems.BanachCK.DualReindex

/-!
# Reindexing duals of vector-valued C₀ on scattered spaces

Any bijection of scattered locally compact Hausdorff domains
identifies the duals by a linear isometry. No continuity of the
bijection is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

open Banach

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [ScatteredSpace X]
  [TopologicalSpace Y] [T2Space Y] [ScatteredSpace Y] [WeaklyLocallyCompactSpace Y]
  (e : X ≃ Y) (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Isometric reindexing of summable vector weights. -/
def C0.vectorDualReindex [WeaklyLocallyCompactSpace X] :
    (C₀(X, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C₀(Y, E) →L[ℝ] ℝ) :=
  ((C0.vectorDualEquivL1 X E).trans (lpReindexIsometry (p := 1) (by simp) e.symm)).trans
    (C0.vectorDualEquivL1 Y E).symm

/-- The dual isometry transports each vector weight to the corresponding point. -/
@[simp]
theorem C0.vectorDualEquivL1_vectorDualReindex [WeaklyLocallyCompactSpace X]
    (T : C₀(X, E) →L[ℝ] ℝ) (y : Y) :
    C0.vectorDualEquivL1 Y E (C0.vectorDualReindex e E T) y =
      C0.vectorDualEquivL1 X E T (e.symm y) := by
  simp [C0.vectorDualReindex]

/-- Reindex the dual of C(K,E) to the dual of C₀(Y,E). -/
def vectorDualReindexZeroAtInfty [CompactSpace X] :
    (C(X, E) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C₀(Y, E) →L[ℝ] ℝ) :=
  ((vectorDualEquivL1 X E).trans (lpReindexIsometry (p := 1) (by simp) e.symm)).trans
    (C0.vectorDualEquivL1 Y E).symm

/-- Formula for the reindexed vector weights in the mixed case. -/
@[simp]
theorem vectorDualEquivL1_vectorDualReindexZeroAtInfty [CompactSpace X]
    (T : C(X, E) →L[ℝ] ℝ) (y : Y) :
    C0.vectorDualEquivL1 Y E (vectorDualReindexZeroAtInfty e E T) y =
      vectorWeight T (e.symm y) := by
  simp [vectorDualReindexZeroAtInfty]

end TopologyByExample.BanachCK
