/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ReflectOne

/-!
# Positivity with a varying level

The fixed choice of families can classify sections at any level.
These are the two predicates needed in the uniform choice of tables.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight

namespace Filters

variable {D : Chart V} (S : D.Filters) {γ c : ZFSet.{u}}

/-- Positivity of the relation at height α. -/
abbrev Pos (α A t : ZFSet.{u}) :=
  D.Positive (level D.T α) (apply S.f α) A t

/-- A decisive test for A at height α. -/
abbrev Decision (α A F : ZFSet.{u}) :=
  D.Decides (level D.T α) (apply S.c α) (apply S.f α) A F

/-- Positivity is uniform in the height and the relation. -/
theorem pos_def : Definable3 V S.Pos := by
  have ht := D.tree
  have hf := S.families
  unfold Pos Positive Negative Blocks Passes Reached hull Spans fibre
  simp only [ZFSet.mem_sep]
  change Definable3 V (fun α A t ↦
    ∀ s ∈ D.T, t ⊆ s → ¬ ∃ J ∈ b3FinSubsetsIn V (apply S.f α),
      ∀ d ∈ D.T, s ⊆ d → ∀ x ∈ D.rows α, (∀ F ∈ J, ZFSet.pair d x ∈ F) →
        ¬ (x ∈ D.rows α ∧ ∀ C ∈ powersetIn V (D.rows α), D.Closed (level D.T α) (D.rows α) C →
          (∀ y ∈ D.rows α, y ∈ D.rows α ∧ ZFSet.pair d y ∈ A → y ∈ C) → x ∈ C))
  zfdef [D.def_rows, D.def_level, D.def_closed, def_power (V := V), def_fin (V := V),
    Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ D.level_at ha
    | exact fun _ ha ↦ D.rows_at ha
    | exact fun _ ha ↦ powersetIn_mem ha
    | exact fun _ ha ↦ b3FinSubsetsIn_mem ha
    | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The specification of a decision is also uniform. -/
theorem decision_def : Definable3 V S.Decision := by
  have ht := D.tree
  have hc := S.nodes
  unfold Decision Decides Reached hull Spans fibre
  simp only [ZFSet.mem_sep]
  change Definable3 V (fun α A F ↦
    ∀ t ∈ D.T, apply S.c α ⊆ t → ∀ x ∈ D.rows α, ZFSet.pair t x ∈ F →
      (S.Pos α A t ∧ x ∈ D.rows α ∧
        ∀ C ∈ powersetIn V (D.rows α), D.Closed (level D.T α) (D.rows α) C →
          (∀ y ∈ D.rows α, y ∈ D.rows α ∧ ZFSet.pair t y ∈ A → y ∈ C) → x ∈ C) ∨
      ∀ r ∈ D.T, t ⊆ r → ¬ S.Pos α A r ∧ ZFSet.pair r x ∉ A)
  zfdef [S.pos_def, D.def_rows, D.def_level, D.def_closed, def_power (V := V),
    Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ D.level_at ha
    | exact fun _ ha ↦ D.rows_at ha
    | exact fun _ ha ↦ powersetIn_mem ha
    | exact fun _ ha _ hb ↦ apply_mem ha hb

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
