/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Isomorphism
public import TopologyByExample.Forcing.Boolean.Total.Generics
public import TopologyByExample.Forcing.Boolean.ChangeGround.Names
public import TopologyByExample.Forcing.Boolean.ChangeGround.Dense

/-!
# Reusing names and forcing proofs on the total presentation

Names using only total labels need no translation. The projection translates
every old iteration name in the reverse direction and preserves its reading
and all formulas in the forcing language.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {σ p s : ZFSet.{u}} {K : Set ZFSet.{u}}

theorem totalEmbedding_mapName (hn : IsName D.booleanStage.total.P σ) :
    D.totalEmbedding.mapName σ = σ :=
  D.totalEmbedding.mapName_fixed (fun _ hs ↦ D.totalEmbedding_apply hs) hn

theorem totalProjection_mapName (hn : IsName D.booleanStage.total.P σ) :
    D.totalProjection.mapName σ = σ := by
  have he := (D.totalEmbedding.mapName_comp D.totalProjection σ).symm
  rw [D.totalEmbedding_mapName hn, D.totalProjection_comp, mapName_id hn] at he
  exact he

theorem totalProjection_mapName_first (σ : ZFSet.{u}) :
    D.totalProjection.mapName ((twoStepFstEmbedding M P D).mapName σ) =
      D.booleanStage.first.mapName σ := by
  rw [← mapName_comp, D.totalProjection_first]

theorem val_totalProjection (hK : IsGeneric (twoStepPoset M P D) K)
    (hn : IsName (twoStepPoset M P D).P σ) :
    val (D.totalEmbedding.preimage K) (D.totalProjection.mapName σ) = val K σ := by
  rw [D.totalProjection.val_mapName hn, D.projection_preimage_total hK]

theorem val_total_preimage (K : Set ZFSet.{u}) (hn : IsName D.booleanStage.total.P σ) :
    val (D.totalEmbedding.preimage K) σ = val K σ := by
  rw [← D.totalEmbedding.val_mapName hn, D.totalEmbedding_mapName hn]

variable (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M.carrier)

include hm

theorem forces_total_iff (hn : ∀ n, IsName D.booleanStage.total.P (ρ n))
    (hs : s ∈ D.booleanStage.total.P) :
    Forces D.booleanStage.total φ s ρ ↔ Forces (twoStepPoset M P D) φ s ρ := by
  have he : D.totalEmbedding.mapName ∘ ρ = ρ := funext fun n ↦ D.totalEmbedding_mapName (hn n)
  rw [D.totalEmbedding_dense.regularDense.forces_mapName_iff φ hm hn hs,
    D.totalEmbedding_apply hs, he]

theorem forces_projection_iff (hn : ∀ n, IsName (twoStepPoset M P D).P (ρ n))
    (hs : ZFSet.pair p σ ∈ twoStepP M P D) :
    Forces (twoStepPoset M P D) φ (ZFSet.pair p σ) ρ ↔
      Forces D.booleanStage.total φ (ZFSet.pair p (apply D.totalizer σ))
        (D.totalProjection.mapName ∘ ρ) := by
  rw [D.totalProjection_dense.regularDense.forces_mapName_iff φ hm hn hs,
    D.totalProjection_pair hs]

end TopologyByExample.Forcing.ForcedPosetData
