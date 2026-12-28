/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Boolean.Label.Product
public import TopologyByExample.Forcing.Boolean.Total.Table

/-!
# The Boolean stage is a dense suborder of the named iteration

The comparison is literally inclusion on pairs. Every original condition
has an equivalent total pair with exactly the same prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open CompleteEmbedding TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {s t : ZFSet.{u}}

theorem total_mem (hs : s ∈ D.booleanStage.total.P) : s ∈ (twoStepPoset M P D).P := by
  obtain ⟨p, hp, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp hs
  exact D.pair_of_total hp hσ

theorem total_le_iff (hs : s ∈ D.booleanStage.total.P) (ht : t ∈ D.booleanStage.total.P) :
    D.booleanStage.total.Le s t ↔ (twoStepPoset M P D).Le s t := by
  obtain ⟨p, hp, σ, hσ, rfl⟩ := ZFSet.mem_prod.mp hs
  obtain ⟨q, hq, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp ht
  rw [D.booleanStage.le_iff, twoStepPoset_le_iff]
  constructor
  · rintro ⟨hl, -, -, hf⟩
    exact ⟨D.total_mem hs, D.total_mem ht, hl, (D.mem_comparisonTable.mp hf).2.2⟩
  · rintro ⟨-, -, hl, hf⟩
    exact ⟨hl, hσ, hτ, D.mem_comparisonTable.mpr ⟨hσ, hτ, hf⟩⟩

theorem total_dense (ht : t ∈ (twoStepPoset M P D).P) :
    ∃ s ∈ D.booleanStage.total.P, (twoStepPoset M P D).Le s t ∧ (twoStepPoset M P D).Le t s := by
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem ht
  obtain ⟨τ, hτ, hst, hts⟩ := D.total_equivalent ht
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨(mem_twoStepP.mp ht).1, hτ⟩, hst, hts⟩

theorem total_compat_iff (hs : s ∈ D.booleanStage.total.P) (ht : t ∈ D.booleanStage.total.P) :
    D.booleanStage.total.Compat s t ↔ (twoStepPoset M P D).Compat s t := by
  constructor
  · rintro ⟨r, hr, hrs, hrt⟩
    exact ⟨_, D.total_mem hr, (D.total_le_iff hr hs).mp hrs, (D.total_le_iff hr ht).mp hrt⟩
  · rintro ⟨r, hr, hrs, hrt⟩
    obtain ⟨w, hw, hwr, -⟩ := D.total_dense hr
    exact ⟨_, hw, (D.total_le_iff hw hs).mpr (hwr.trans hrs),
      (D.total_le_iff hw ht).mpr (hwr.trans hrt)⟩

theorem total_denseMap :
    DenseMap D.booleanStage.total (twoStepPoset M P D) (fun p ↦ p) where
  definable := DefinablePred.eq nonempty 1 0
  maps := fun _ ↦ D.total_mem
  one := rfl
  mono := fun h ↦ (D.total_le_iff h.mem_left h.mem_right).mp h
  compatible := fun _ hs _ ht ↦ (D.total_compat_iff hs ht).mpr
  dense := by
    intro t ht
    obtain ⟨s, hs, hl, -⟩ := D.total_dense ht
    exact ⟨_, hs, hl⟩

/-- The inclusion of pairs using total labels into the original two-step iteration. -/
def totalEmbedding : CompleteEmbedding D.booleanStage.total (twoStepPoset M P D) :=
  D.total_denseMap.embedding

theorem totalEmbedding_apply (hs : s ∈ D.booleanStage.total.P) :
    apply D.totalEmbedding.fn s = s :=
  D.total_denseMap.apply_graph hs

theorem totalEmbedding_dense : D.totalEmbedding.Dense := D.total_denseMap.embedding_dense

theorem totalEmbedding_first :
    D.totalEmbedding.comp D.booleanStage.first = twoStepFstEmbedding M P D := by
  refine CompleteEmbedding.ext fun p hp ↦ ?_
  rw [comp_apply _ _ hp, D.totalEmbedding_apply (D.booleanStage.first.apply_mem_P hp),
    D.booleanStage.first_apply hp, twoStepFstEmbedding_apply hp]
  rfl

end TopologyByExample.Forcing.ForcedPosetData
