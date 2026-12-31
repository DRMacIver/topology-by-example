/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactTowers.Books
public import TopologyByExample.Forcing.CompactPoints.FreeThirds
public import TopologyByExample.Forcing.TightnessModels.IterateLines
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# The free sequence principles alongside tower coding

Whenever both schedules are empty the free set and free sequence
construction is unchanged. This includes every reserved stage and
cofinally many unreserved stages. At the latter the small tree
forcing destroys Souslin trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactTowers

open TransitiveModel ProperIteration BoundedQSet CompactPoints StageReflect
open PartitionForcing.SmallTrees TowerCoding

variable {M : CTM.{u}} {b b' e B : ZFSet.{u}} {F : FarRelationRows.Book M}
  {S W : CSIterSpec M (aleph2In M.carrier)}
  {he : e ∈ M.carrier} {hB : B ∈ M.carrier} {hb' : b' ∈ M.carrier}

/-- The three principles in the last model of the two schedules. -/
theorem Books.last (h : Books M b b') (hGCH : GCHIn M.carrier)
    (hS : UsesAtEmpty b S (withLines he hB hb' W))
    (hW : UsesAtEmpty b' W (reserved F (freeThirds M)))
    (hAll : AllPic S) (hSm : (full S).P ⊆ PartitionForcing.Small M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧
      PointFamiliesFreeIn (finalModel hG).carrier ∧
        SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
          SeqCompactPointsFullIn (finalModel hG).carrier := by
  have key (β) (hβ : β ∈ aleph2In M.carrier) (hx : ZFSet.pair β ∅ ∈ b)
      (hy : ZFSet.pair β ∅ ∈ b') : SameStage S (reserved F (freeThirds M)) β :=
    (hS β hβ hx).trans ((SameStage.mix_right _
      (mt (mem_towerStages h.tower.1 hβ hy).mp (ZFSet.notMem_empty _))).trans (hW β hβ hy))
  have hR (β) (hf : ¬ IsFree M β) := key β (mem_of_reserved hf) (h.clear β hf).1 (h.clear β hf).2
  have hc := hAll.chStages (gchIn_implies_chIn hGCH)
  refine ⟨hc.not_existsBinarySouslinTreeIn_of_smallTree ?_ hG,
    pointFamiliesFreeIn_of_reserved_on hc hSm hG TrivialGluing.reaching_aleph2
      (fun β hf _ ↦ hR β hf),
    (usesPoints_of_reserved isFiller_freeThirds hR).last_of_chStages hc hGCH hSm hG⟩
  intro Φ hΦ α hα
  obtain ⟨β, hβ, hαβ, hf, hx, hy⟩ := h.late ∅ PartitionForcing.small_empty α hα
  have ht : SameStage S (smallTreeSpec M) β :=
    (key β hβ hx hy).trans (sameStage_tree_of_free hf)
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ ht.stage hΦ hβ hK⟩

end TopologyByExample.Forcing.CompactTowers
