/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Embedding
public import TopologyByExample.Forcing.Boolean.Total.Graph

/-!
# A split retraction onto the total labels

The complete embedding replacing partial names by total names is a left
inverse to inclusion. The other composite sends each pair to a forcing
equivalent pair with the identical prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {s t p σ : ZFSet.{u}}

theorem totalGraph_le_iff (hs : s ∈ (twoStepPoset M P D).P) (ht : t ∈ (twoStepPoset M P D).P) :
    D.booleanStage.total.Le (apply D.totalGraph s) (apply D.totalGraph t) ↔
      (twoStepPoset M P D).Le s t := by
  rw [D.total_le_iff (apply_mem_codomain D.totalGraph_isFunc hs)
    (apply_mem_codomain D.totalGraph_isFunc ht)]
  obtain ⟨hs₁, hs₂⟩ := D.totalGraph_equivalent hs
  obtain ⟨ht₁, ht₂⟩ := D.totalGraph_equivalent ht
  exact ⟨fun h ↦ (hs₂.trans h).trans ht₁, fun h ↦ (hs₁.trans h).trans ht₂⟩

/-- Replace partial names by total labels using the same selector at every prefix. -/
def totalProjection :
    CompleteEmbedding (twoStepPoset M P D) D.booleanStage.total where
  fn := D.totalGraph
  fn_mem := D.totalGraph_mem
  isFunc := D.totalGraph_isFunc
  map_one := D.totalGraph_fix D.booleanStage.total.one_mem_P
  mono := fun _ hs _ ht ↦ (D.totalGraph_le_iff hs ht).mpr
  incompat := by
    intro s hs t ht hn hc
    obtain ⟨w, hw, hws, hwt⟩ := (D.total_compat_iff (apply_mem_codomain D.totalGraph_isFunc hs)
      (apply_mem_codomain D.totalGraph_isFunc ht)).mp hc
    exact hn ⟨w, hw, hws.trans (D.totalGraph_equivalent hs).1,
      hwt.trans (D.totalGraph_equivalent ht).1⟩
  reduction := by
    intro t ht
    refine ⟨t, D.total_mem ht, fun s hs hl ↦ ForcingPoset.Compat.of_le ?_⟩
    have h := (D.totalGraph_le_iff hs (D.total_mem ht)).mpr hl
    rwa [D.totalGraph_fix ht] at h

theorem totalProjection_pair (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    apply D.totalProjection.fn (ZFSet.pair p σ) = ZFSet.pair p (apply D.totalizer σ) :=
  D.totalGraph_apply hs

theorem totalProjection_fix (hs : s ∈ D.booleanStage.total.P) :
    apply D.totalProjection.fn s = s :=
  D.totalGraph_fix hs

theorem totalProjection_dense : D.totalProjection.Dense := by
  intro s hs
  exact ⟨s, D.total_mem hs, by rw [D.totalProjection_fix hs]; exact .refl hs⟩

theorem totalProjection_comp :
    D.totalProjection.comp D.totalEmbedding = CompleteEmbedding.id D.booleanStage.total := by
  refine CompleteEmbedding.ext fun s hs ↦ ?_
  rw [comp_apply _ _ hs, D.totalEmbedding_apply hs, D.totalProjection_fix hs, id_apply hs]

theorem totalProjection_first :
    D.totalProjection.comp (twoStepFstEmbedding M P D) = D.booleanStage.first := by
  rw [← D.totalEmbedding_first, ← comp_assoc, D.totalProjection_comp, id_comp]

end TopologyByExample.Forcing.ForcedPosetData
