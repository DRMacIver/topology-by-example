/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.FreeThirds
public import TopologyByExample.Forcing.GradedFull.Stages
import TopologyByExample.Forcing.BoundedQSet.Uniformity

/-!
# The iterands beside the two schedules

Use the five orders for free sets and free sequences, with small tree
forcing elsewhere. To increase the uniformity of the meagre ideal,
use wide trees at the tagged stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactTowers

open TransitiveModel ProperIteration BoundedQSet CompactPoints
open PartitionForcing.Different PartitionForcing.SmallTrees FarQSetRows
open PartitionTight (Index)

/-- The reserved stages are unchanged whenever the tower schedule is empty.
The other stages can be used to choose the uniformity of the meagre ideal. -/
theorem exists_partner {M : CTM.{u}} {C B X b : ZFSet.{u}}
    (F : FarRelationRows.Book M) (hb : b ∈ M.carrier) (hf : IsFunction b)
    (hX : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ θ N, PartitionTight.ArithModel V θ N →
      X ∈ N → nodeCode M ∈ N) (n : Bool) :
    ∃ W, IsBackdrop W ∧
      (Supplies W fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C (Index M.carrier) B X) ∧
      (n = false → SuppliesSlalom W) ∧
      (n = true → ∀ β ∈ aleph2In M.carrier, ZFSet.pair β {tag} ∈ b →
        SameStage W (wideSpec M aleph2In_mem isOrdinal_aleph2In) β) ∧
      UsesAtEmpty b W (reserved F (freeThirds M)) := by
  have hA := isFiller_reserved (B := F) isFiller_freeThirds
  have hL := hA.preservesLines C (Index M.carrier) B X
  cases n
  · exact ⟨_, hA.isBackdrop, hL, fun _ ↦ hA.suppliesSlalom,
      fun h ↦ (Bool.false_ne_true h).elim, fun _ _ _ ↦ .refl _ _⟩
  have hWide := PartitionTight.supplies_wide_preservesLines M (C := C) (Ω := Index M.carrier)
    (B := B) aleph2In_mem isOrdinal_aleph2In hX
  exact ⟨_, isBackdrop_mix (tagged_mem hb) (isBackdrop_wide M) hA.isBackdrop,
    supplies_mix _ hWide hL, fun h ↦ (Bool.false_ne_true h.symm).elim,
    fun _ _ hβ h ↦ .mix_left _ ((mem_tagged hf hβ h).mpr (ZFSet.mem_singleton.mpr rfl)),
    fun _ hβ h ↦ .mix_right _ (mt (mem_tagged hf hβ h).mp (ZFSet.notMem_empty _))⟩

end TopologyByExample.Forcing.CompactTowers
