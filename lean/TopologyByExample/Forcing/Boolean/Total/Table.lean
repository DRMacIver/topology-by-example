/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Total.Order
public import TopologyByExample.Forcing.Boolean.Label.Coded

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

/-- Definability for an arbitrary named graph, including orders and enumerations. -/
theorem definable_pair_entry (P : ForcingPoset M.carrier) {f : ZFSet.{u}}
    (hf : f ∈ M.carrier) :
    Definable3 M.carrier (fun p σ τ ↦ ForcesMem P p (opairName P.one σ τ) f) := by
  have h₁ := (definable3_opairName P.one_mem).reindex (fun | 0 => 2 | 1 => 3 | _ => 0)
  have h₂ := ((definable3_forcesMem P).reindex
    (fun | 0 => 2 | 1 => 1 | _ => 0)).spec hf
  refine (DefinablePred.ex (h₁.and h₂)).of_iff fun ρ hρ ↦ ?_
  change (∃ z ∈ M.carrier, z = opairName P.one (ρ 1) (ρ 2) ∧ ForcesMem P (ρ 0) z f) ↔
    ForcesMem P (ρ 0) (opairName P.one (ρ 1) (ρ 2)) f
  exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
    fun hf ↦ ⟨_, opairName_mem P.one_mem (hρ 1) (hρ 2), rfl, hf⟩⟩

theorem definable_comparison :
    Definable3 M.carrier (fun p σ τ ↦ ForcesMem P p (opairName P.one σ τ) D.qLe) :=
  definable_pair_entry P D.Q_le_mem

/-- The ground table of the conditions forcing comparisons between labels. -/
def comparisonTable : ZFSet.{u} :=
  BooleanStage.codedTable P D.totalLabels (fun p σ τ ↦ ForcesMem P p (opairName P.one σ τ) D.qLe)

theorem comparisonTable_mem : D.comparisonTable ∈ M.carrier :=
  BooleanStage.codedTable_mem _ _ _ D.definable_comparison

theorem mem_comparisonTable :
    ZFSet.pair p (ZFSet.pair σ τ) ∈ D.comparisonTable ↔
      σ ∈ D.totalLabels.X ∧ τ ∈ D.totalLabels.X ∧ ForcesMem P p (opairName P.one σ τ) D.qLe := by
  rw [comparisonTable, BooleanStage.mem_codedTable]
  exact ⟨And.right, fun h ↦ ⟨h.2.2.mem_P, h⟩⟩

/-- The Boolean step representing this arbitrary named iterand in the ground. -/
def booleanStage : BooleanStage P D.totalLabels :=
  BooleanStage.ofDefinable P D.totalLabels _ D.labelOrder D.definable_comparison
    fun _ _ x y ↦ (D.mem_labelValue x y).symm

theorem point_booleanStage {G : Set ZFSet.{u}} (hG : IsGeneric P G) (x y : D.totalLabels.Label) :
    hG.point (D.booleanStage.rel x y) ↔ (D.eval hG).Le (D.evalLabel G x) (D.evalLabel G y) :=
  D.point_labelValue hG x y

end TopologyByExample.Forcing.ForcedPosetData
