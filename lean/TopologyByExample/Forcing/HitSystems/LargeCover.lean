/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.LargeCover
public import TopologyByExample.Forcing.HitSystems.OneSided
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HitSystems.BigRows
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.OstaszewskiFull.WideRows

/-!
# Q-sets, large covering and countably compact dense systems

The splitting and uniformity numbers determine which iterand to use alongside the
coding tasks. All three choices keep full neighbourhood systems. At the reserved
stages use the small tree poset to destroy all Souslin trees, or Cohen forcing to
keep a Souslin tree. Both choices also keep the system.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing.Different PartitionForcing.SmallTrees RowHitting CompactPoints

variable {M : CTM.{u}}

private theorem largeCoverSpec_keepsFull (s n : Bool) :
    Supplies (largeCoverSpec M s n) KeepsFull := by
  cases n
  · exact supplies_cohen_keepsFull _ _
  cases s
  · exact supplies_fmPoset_keepsHit.mono fun _ _ ↦ keepsHit_top.mp
  · exact supplies_wide_keepsFull _ _

private theorem exists_full_of_largeCover (s n sh : Bool) (h : n = false → s = true) :
    ∃ N : CTM.{u}, (withQSet s false true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hC : Supplies (cohenSpec M aleph2In_mem isOrdinal_aleph2In) KeepsFull :=
    supplies_cohen_keepsFull _ _
  obtain ⟨A, hAp, hAr, ha, hAS, hAT, hAf⟩ : ∃ A : CSIterSpec M (aleph2In M.carrier),
      (Supplies A fun N Q ↦ IsPicIn N.carrier Q) ∧
      (Supplies A fun N Q ↦ RowPreserving N.carrier Q) ∧ Iterand.HasSmallNames A ∧
      (sh = false → Supplies A PreservesSouslin) ∧
      (sh = true → ∀ β, IsFree M β → SameStage A (smallTreeSpec M) β) ∧
      Supplies A KeepsFull := by
    cases sh
    · exact ⟨_, supplies_cohen_isPicIn M _ _, supplies_cohen_rowPreserving M _ _,
        (cohenBounded M).spec_small, fun _ ↦ supplies_cohen_preservesSouslin M _ _,
        fun h ↦ (Bool.false_ne_true h).elim, hC⟩
    · have ht := isFiller_smallTree (M := M)
      exact ⟨_, ht.pic, ht.total.mono fun _ _ h ↦ h.rowPreserving, ht.small,
        fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ β _ ↦ .refl _ β,
        supplies_smallTree_keepsHit.mono fun _ _ ↦ keepsHit_top.mp⟩
  obtain ⟨S, hAll, -, -, hesc, hold, G, hG, hp, hc⟩ :=
    exists_qSet_largeCover_reserved hM s n sh h hAp hAr ha hAS hAT
  have hF := hold _ hAf hC (largeCoverSpec_keepsFull s n)
    (fun D _ hb ↦ OneSidedCoding.supplies_task_keepsFull D hb)
  exact ⟨_, hp, hc, (existsHitSystemIn_iteration le_top hM.diamond hAll.proper
    (hF.mono fun _ _ ↦ keepsHit_top.mpr).stage hG).existsCompactDenseSystemIn le_top,
      unseparatedStepsIn_of_keepsEscape hAll hM.ch hesc hG⟩

/-- A Q-set and a countably compact dense system with large covering and uniformity. -/
theorem exists_qSet_largeCover_compactDenseSystem (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      UnseparatedStepsIn N.carrier :=
  exists_full_of_largeCover s true sh fun h ↦ (Bool.false_ne_true h.symm).elim

/-- A Q-set and a countably compact dense system with large covering and small uniformity. -/
theorem exists_qSet_smallUniformity_compactDenseSystem (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      UnseparatedStepsIn N.carrier :=
  exists_full_of_largeCover true false sh fun _ ↦ rfl

assert_standard_axioms exists_qSet_largeCover_compactDenseSystem
assert_standard_axioms exists_qSet_smallUniformity_compactDenseSystem

end TopologyByExample.Forcing.FarQSetRows
