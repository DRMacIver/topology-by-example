/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.HitSystems.SmallTree

/-!
# A choice of iterand two stages after each limit

Reserve the third position of each block for any totally proper filler.
At unreserved stages use the small tree poset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration BoundedQSet StageReflect FarQSetRows
open PartitionForcing.SmallTrees FarRelationRows

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A : CSIterSpec M (aleph2In M.carrier)}
  {β : ZFSet.{u}}

/-- Use `A` two steps after each limit and the small tree forcing elsewhere. -/
abbrev filledThirds (A : CSIterSpec M (aleph2In M.carrier)) :=
  mix A (smallTreeSpec M) thirds_mem

theorem isFiller_filledThirds (hA : IsFiller A) : IsFiller (filledThirds A) where
  pic := supplies_mix _ hA.pic isFiller_smallTree.pic
  total := supplies_mix _ hA.total isFiller_smallTree.total
  small := .mix _ hA.small isFiller_smallTree.small

/-- At free stages the default is the small tree forcing. -/
theorem sameStage_tree_of_free (h : IsFree M β) :
    SameStage (reserved B (filledThirds A)) (smallTreeSpec M) β :=
  (sameStage_reserved h).trans (.mix_right _ h.1.2.2)

/-- Which iterand is used two steps after a limit. -/
theorem sameStage_third (ho : ∀ k, β ∈ offsets M k ↔ 2 = k) :
    SameStage (reserved B (filledThirds A)) A β :=
  (sameStage_rest B ((ho 0).not.mpr (by decide)) ((ho 1).not.mpr (by decide))).trans
    ((SameStage.mix_right _ ((ho 3).not.mpr (by decide))).trans
      ((SameStage.mix_right _ ((ho 4).not.mpr (by decide))).trans (.mix_left _ ((ho 2).mpr rfl))))

end TopologyByExample.Forcing.CompactPoints
