/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer065

/-!
# Two formulations of the Wijsman to Vietoris Baire implication

The same hyperspace homeomorphisms used for the converse question transport
the Baire property for the Vietoris topology and for each compatible metric.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.WijsmanBaireTransfer

open Solutions

private theorem baire {X Y : Type} {_ : TopologicalSpace X} {_ : TopologicalSpace Y}
    (h : Nonempty (X ≃ₜ Y)) : BaireSpace X ↔ BaireSpace Y := by
  obtain ⟨e⟩ := h
  exact ⟨fun _ ↦ e.isOpenQuotientMap.baireSpace, fun _ ↦ e.symm.isOpenQuotientMap.baireSpace⟩

/-- TBE-OP-3386 and TBE-OP-2702 agree for the two presentations of closed sets. -/
public theorem equivalent :
    SpmAndArxivSurveys.CaoWijsmanAlwaysBaireImpliesVietorisBaire ↔
    QagtPartQ2.CaoZsilinszkyAllWijsmanBaireImpliesVietorisBaire := by
  constructor
  · intro h X t hm hw
    refine (baire (TbeOp3385.vietoris_same X)).mpr (h X hm fun m hmt ↦ ?_)
    exact (baire (@TbeOp2536.same_hyperspace X m)).mp (hw m hmt)
  · intro h X t hm hw
    refine (baire (TbeOp3385.vietoris_same X)).mp (h X hm fun m hmt ↦ ?_)
    exact (baire (@TbeOp2536.same_hyperspace X m)).mpr (hw m hmt)

end TopologyByExample.OpenProblems.Resolved.WijsmanBaireTransfer
