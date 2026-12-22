/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalMooreConsequences
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer070
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer037

/-!
# A normal Hausdorff k-space failing collectionwise normality

The Niemytzki plane over the Q-set in Model 7a is first countable. The k-space condition
therefore holds and the boundary singletons still obstruct collectionwise normality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.NormalKSpaceCountermodel

open Solutions.NiemytzkiQSet

/-- The negative consistency direction of TBE-OP-1699. -/
public theorem not_op1699 (h : NormalMooreConsequences.Hypothesis) :
    ¬ Opit1SetTheoretic.TallNormalKSpacesCollectionwiseNormal := by
  obtain ⟨A, hQ, ha⟩ := exists_qSet h
  intro hp
  have hn := hp (NiemytzkiOver A) inferInstance (NiemytzkiOver.normalSpace hQ)
    (Solutions.TbeOp0473.kSpace_of_frechet inferInstance)
  obtain ⟨U, hu, hd⟩ := hn (NiemytzkiOver.axisOver A) (fun d ↦ {d.val})
    (fun _ ↦ isClosed_singleton)
    (Solutions.TypeBEasyHalves.isDiscreteFamily_singleton NiemytzkiOver.isClosed_axisOver
      NiemytzkiOver.isDiscrete_axisOver)
  exact not_separated_axisOver ha ⟨U, fun d ↦ ⟨(hu d).1, (hu d).2 (mem_singleton _)⟩, hd⟩

end TopologyByExample.OpenProblems.Resolved.NormalKSpaceCountermodel
