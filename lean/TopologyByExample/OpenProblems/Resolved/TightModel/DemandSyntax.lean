/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CopiesSyntax

/-!
# Definability of the demands of a table

Uniformity in the height is obtained by restricting the full
projection diagram. The witness for each entry is a single
sequence together with the retained set of indices.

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

variable (I₀ : Index V D.allRows)

/-- Sequences of rows on a varying level. -/
theorem def_strings (D : Chart V) :
    Definable2 V (fun X α ↦ X = D.strings (level D.T α)) := by
  change Definable2 V (fun X α ↦ X = funsIn V ZFSet.omega (D.rows α))
  zfdef [D.def_rows, def_funcs (V := V)]
  exact fun _ ha ↦ D.rows_at ha

set_option maxHeartbeats 800000 in
-- The demand combines quantification over earlier tables, rows and sequences.
/-- The test imposed by a single child array is first order. -/
theorem demands_def : Definable3 V (S.Demands I₀) := by
  have ht := D.tree
  have hp : Indices.pool V ∈ V := Indices.pool_mem
  have hY : D.tuples ZFSet.omega ∈ V := funsIn_mem omega_mem D.names
  have hc := S.nodes
  unfold Demands Meets Satisfied Joint Before
  simp only [D.view_restrict]
  zfdef
  all_goals first
    | with_reducible apply DefTerm.app1 S.def_tables
    | with_reducible apply DefTerm.app1 D.def_blocks
    | with_reducible apply DefTerm.app1 D.def_level
    | with_reducible apply DefTerm.app1 I₀.def_cut
    | with_reducible apply DefTerm.app1 (def_strings D)
    | with_reducible apply Definable3.app D.def_limit
    | with_reducible apply Definable3.app (def_projects (V := V))
    | with_reducible apply DefTerm.app2 (def_subst (V := V))
    | with_reducible apply DefTerm.app2 (Deck.def_apply (V := V))
  all_goals try zfdef
  all_goals first
    | exact fun _ ha ↦ S.tables_mem ha
    | exact fun _ ha ↦ D.blocks_mem ha
    | exact fun _ ha ↦ D.level_at ha
    | exact fun _ ha ↦ I₀.cut_mem ha
    | exact fun _ ha ↦ funsIn_mem omega_mem (D.rows_at ha)
    | exact fun _ ha _ hb ↦ subst_mem ha hb
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | with_reducible apply DefTerm.app2 (Deck.def_apply (V := V))
  all_goals first
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact DefTerm.const hc
    | (zfdef [D.def_view ht, D.def_level]
       all_goals first
         | exact fun _ ha _ hb ↦ D.view_mem ht ha hb
         | exact fun _ ha ↦ D.level_at ha)

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
