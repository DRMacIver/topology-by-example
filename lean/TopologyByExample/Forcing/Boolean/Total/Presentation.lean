/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Isomorphism
public import TopologyByExample.Forcing.Boolean.Total.Reading

/-!
# A Boolean presentation for every named iterand

The carrier is the set of its total names in the original ground pool.
The comparisons on pairs are dense embeddings in both directions, split
on the labels, commuting with the original prefix. After any first
generic, evaluation is a surjective complete embedding onto the iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)

theorem booleanPresentation :
    ∃ L : GroundLabels M.carrier, L.one = D.qOne ∧
      (∀ σ, σ ∈ L.X ↔ σ ∈ D.B ∧ ForcesMem P P.one σ D.qP) ∧
      ∃ F : BooleanStage P L,
        (∀ G (hG : IsGeneric P G),
          ∃ e : CompleteEmbedding (F.eval hG) (D.eval hG), e.Dense ∧
            (∀ σ ∈ L.X, apply e.fn σ = val G σ) ∧
            ∀ q ∈ (D.eval hG).P, ∃ σ ∈ L.X, apply e.fn σ = q) ∧
        ∃ i : CompleteEmbedding F.total (twoStepPoset M P D),
          ∃ r : CompleteEmbedding (twoStepPoset M P D) F.total,
            i.Dense ∧ r.Dense ∧ (∀ s ∈ F.total.P, apply i.fn s = s) ∧
            r.comp i = CompleteEmbedding.id F.total ∧
            i.comp F.first = twoStepFstEmbedding M P D ∧
            r.comp (twoStepFstEmbedding M P D) = F.first ∧
            i.onPositive.comp r.onPositive =
              CompleteEmbedding.id (twoStepPoset M P D).booleanPoset :=
  ⟨D.totalLabels, rfl, fun _ ↦ D.mem_totalLabels, D.booleanStage,
    fun _ hG ↦ ⟨D.labelEmbedding hG, D.labelEmbedding_dense hG, fun _ ↦ D.labelEmbedding_apply hG,
      fun _ ↦ D.labelEmbedding_surjective hG⟩,
    D.totalEmbedding, D.totalProjection, D.totalEmbedding_dense, D.totalProjection_dense,
    fun _ ↦ D.totalEmbedding_apply, D.totalProjection_comp, D.totalEmbedding_first,
    D.totalProjection_first, D.totalEmbedding_onPositive⟩

end TopologyByExample.Forcing.ForcedPosetData
