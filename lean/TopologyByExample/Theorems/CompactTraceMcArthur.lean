/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonalCompact
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# Compactness and metrizability for regular diagonals

A regular diagonal is closed. Apply the compactness argument and
Šneider’s theorem to obtain McArthur’s full conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RegularDiagonals

open Set Topology TopologicalSpace

/-- A regular feebly compact space with a regular Gδ diagonal is compact and metrizable. -/
theorem Tests.compact_metrizable {X : Type*} [TopologicalSpace X] [RegularSpace X]
    (D : Tests X) (h : Feeble X) : CompactSpace X ∧ MetrizableSpace X := by
  have : T2Space X := t2_iff_isClosed_diagonal.mpr (D.exact ▸
    (isClosed_iInter fun n ↦ isClosed_closure (s := D.test n)))
  have hc := D.compact h
  exact ⟨hc, CompactHausdorff.compact_t2_gDelta_diagonal_metrizable D.gdelta⟩

end TopologyByExample.RegularDiagonals
