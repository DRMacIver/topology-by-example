/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanTotal.Order

/-!
# The whole comparison table belongs to the ground

Use the definable atomic forcing relation for membership in the named
order. A single table on the product of the first forcing with pairs of
total labels codes every Boolean value at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcedPosetData

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (D : ForcedPosetData M P)
  {p σ τ : ZFSet.{u}}

theorem definable_comparison :
    Definable3 M.carrier (fun p σ τ ↦ ForcesMem P p (opairName P.one σ τ) D.qLe) := by
  have h₁ := (definable3_opairName P.one_mem).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  have h₂ := ((definable3_forcesMem P).reindex
    (fun | 0 => 2 | 1 => 1 | _ => 0)).spec D.Q_le_mem
  refine (DefinablePred.ex (h₁.and h₂)).of_iff fun ρ hρ ↦ ?_
  change (∃ z ∈ M.carrier, z = opairName P.one (ρ 1) (ρ 2) ∧ ForcesMem P (ρ 0) z D.qLe) ↔
    ForcesMem P (ρ 0) (opairName P.one (ρ 1) (ρ 2)) D.qLe
  exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
    fun hf ↦ ⟨_, opairName_mem P.one_mem (hρ 1) (hρ 2), rfl, hf⟩⟩

/-- The ground table of the conditions forcing comparisons between labels. -/
def comparisonTable : ZFSet.{u} :=
  ZFSet.pairSep (fun p t ↦ ∃ σ ∈ D.totalLabels.X, ∃ τ ∈ D.totalLabels.X,
    t = ZFSet.pair σ τ ∧ ForcesMem P p (opairName P.one σ τ) D.qLe)
    P.P (ZFSet.prod D.totalLabels.X D.totalLabels.X)

theorem comparisonTable_mem : D.comparisonTable ∈ M.carrier := by
  have hd : Definable2 M.carrier (fun p t ↦ ∃ σ ∈ D.totalLabels.X, ∃ τ ∈ D.totalLabels.X,
      t = ZFSet.pair σ τ ∧ ForcesMem P p (opairName P.one σ τ) D.qLe) :=
    DefinablePred.bex_const trans D.totalLabels.mem (DefinablePred.bex_const trans
      D.totalLabels.mem ((Delta0Pred.isPair trans nonempty 1 0 3).toDefinable.and
        (D.definable_comparison.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))
  exact pairSep_mem hd P.P_mem (prod_mem D.totalLabels.mem D.totalLabels.mem)

theorem mem_comparisonTable :
    ZFSet.pair p (ZFSet.pair σ τ) ∈ D.comparisonTable ↔
      σ ∈ D.totalLabels.X ∧ τ ∈ D.totalLabels.X ∧ ForcesMem P p (opairName P.one σ τ) D.qLe := by
  constructor
  · intro h
    obtain ⟨p', -, t, -, he, σ', hx, τ', hy, rfl, hf⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hx, hy, hf⟩
  · rintro ⟨hx, hy, hf⟩
    exact ZFSet.mem_pairSep.mpr ⟨p, hf.mem_P, _, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
      rfl, σ, hx, τ, hy, rfl, hf⟩

/-- The Boolean step representing this arbitrary named iterand in the ground. -/
def booleanStage : BooleanStage P D.totalLabels where
  toStep := D.labelOrder
  table := D.comparisonTable
  table_mem := D.comparisonTable_mem
  entry := by
    intro p _ x y
    rw [D.mem_comparisonTable, and_iff_right (D.totalLabels.val_mem x),
      and_iff_right (D.totalLabels.val_mem y)]
    exact (D.mem_labelValue x y).symm

theorem point_booleanStage {G : Set ZFSet.{u}} (hG : IsGeneric P G) (x y : D.totalLabels.Label) :
    hG.point (D.booleanStage.rel x y) ↔ (D.eval hG).Le (D.evalLabel G x) (D.evalLabel G y) :=
  D.point_labelValue hG x y

end TopologyByExample.Forcing.ForcedPosetData
