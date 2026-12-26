/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Table
public import TopologyByExample.Forcing.Boolean.Label.Evaluation
public import TopologyByExample.Forcing.Boolean.Factorization.Coordinate
public import TopologyByExample.Forcing.Boolean.Canonical

/-!
# The evaluated Boolean labels densely present the original iterand

Reading labels gives a surjective map in the intermediate extension.
It preserves and reflects the order, even though the labels need not
have distinct readings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ τ : ZFSet.{u}}

theorem eval_total_le_iff (hσ : σ ∈ D.totalLabels.X) (hτ : τ ∈ D.totalLabels.X) :
    (D.booleanStage.eval hG).Le σ τ ↔ (D.eval hG).Le (val G σ) (val G τ) :=
  (D.booleanStage.eval_le hG ⟨σ, hσ⟩ ⟨τ, hτ⟩).trans (D.point_booleanStage hG _ _)

/-- Reading a pool name, with a fixed default value outside the pool. -/
def labelReading (G : Set ZFSet.{u}) (σ : ZFSet.{u}) : ZFSet.{u} :=
  TwoStep.readPair D G (ZFSet.pair P.one σ)

theorem labelReading_eq (hσ : σ ∈ D.totalLabels.X) :
    D.labelReading G σ = val G σ :=
  TwoStep.readPair_eq P.one_mem_P (D.mem_totalLabels.mp hσ).1

theorem labelReading_definable :
    Definable2 (M.extend P hG).carrier (fun σ y ↦ y = D.labelReading G σ) := by
  have ho : P.one ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem P.one_mem
  have hp := ((Delta0Pred.isPair trans nonempty 0 2 1).spec ho).toDefinable
  have hd := (TwoStep.readPair_definable D hG).reindex (fun | 0 => 0 | _ => 2)
  refine (DefinablePred.ex (hp.and hd)).of_iff fun ρ hρ ↦ ?_
  change (∃ z ∈ (M.extend P hG).carrier, z = ZFSet.pair P.one (ρ 0) ∧
    ρ 1 = TwoStep.readPair D G z) ↔ ρ 1 = TwoStep.readPair D G (ZFSet.pair P.one (ρ 0))
  exact ⟨fun ⟨_, _, he, hy⟩ ↦ he ▸ hy, fun hy ↦ ⟨_, pair_mem ho (hρ 0), rfl, hy⟩⟩

theorem labelReading_denseMap :
    DenseMap (D.booleanStage.eval hG) (D.eval hG) (D.labelReading G) where
  definable := D.labelReading_definable hG
  maps := by
    intro σ hσ
    rw [D.labelReading_eq hσ]
    exact D.evalLabel_mem hG ⟨σ, hσ⟩
  one := (D.labelReading_eq D.totalLabels.one_mem).trans (D.evalLabel_zero hG)
  mono := by
    intro σ τ hl
    rw [D.labelReading_eq hl.mem_left, D.labelReading_eq hl.mem_right]
    exact (D.eval_total_le_iff hG hl.mem_left hl.mem_right).mp hl
  compatible := by
    intro σ hσ τ hτ hc
    rw [D.labelReading_eq hσ, D.labelReading_eq hτ] at hc
    obtain ⟨q, hq, hqs, hqt⟩ := hc
    obtain ⟨x, rfl⟩ := D.evalLabel_surjective hG hq
    have hx := D.totalLabels.val_mem x
    exact ⟨_, hx, (D.eval_total_le_iff hG hx hσ).mpr hqs, (D.eval_total_le_iff hG hx hτ).mpr hqt⟩
  dense := by
    intro q hq
    obtain ⟨x, rfl⟩ := D.evalLabel_surjective hG hq
    have hx := D.totalLabels.val_mem x
    exact ⟨_, hx, by rw [D.labelReading_eq hx]; exact .refl hq⟩

/-- Evaluation as a complete embedding with graph in the first extension. -/
def labelEmbedding : CompleteEmbedding (D.booleanStage.eval hG) (D.eval hG) :=
  (D.labelReading_denseMap hG).embedding

theorem labelEmbedding_apply (hσ : σ ∈ D.totalLabels.X) :
    apply (D.labelEmbedding hG).fn σ = val G σ :=
  ((D.labelReading_denseMap hG).apply_graph hσ).trans (D.labelReading_eq hσ)

theorem labelEmbedding_dense : (D.labelEmbedding hG).Dense :=
  (D.labelReading_denseMap hG).embedding_dense

theorem labelEmbedding_surjective {q : ZFSet.{u}} (hq : q ∈ (D.eval hG).P) :
    ∃ σ ∈ D.totalLabels.X, apply (D.labelEmbedding hG).fn σ = q := by
  obtain ⟨x, rfl⟩ := D.evalLabel_surjective hG hq
  exact ⟨_, D.totalLabels.val_mem x, D.labelEmbedding_apply hG (D.totalLabels.val_mem x)⟩

end TopologyByExample.Forcing.ForcedPosetData
