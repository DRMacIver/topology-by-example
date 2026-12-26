/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TableSpace

/-!
# Ground tests for the traces of table codes

The comparison of traces involves only the initial segment of
each table and the earlier row codes.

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

set_option maxHeartbeats 400000 in
-- Several nested bounded quantifiers involve varying domains.
/-- Definability of the directed comparison. -/
theorem copies_def : Definable3 V (S.CopiesTable I₀) := by
  have ht := D.tree
  unfold CopiesTable SameTable
  zfdef [S.def_tables, D.def_blocks, D.def_rows, I₀.def_cut, Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ S.tables_mem ha
    | exact fun _ ha ↦ D.blocks_mem ha
    | exact fun _ ha ↦ D.rows_at ha
    | exact fun _ ha ↦ I₀.cut_mem ha
    | exact fun _ ha _ hb ↦ apply_mem ha hb

/-- Definability of trace agreement. -/
theorem related_def : Definable3 V (S.Related I₀) := by
  unfold Related
  zfdef [S.copies_def I₀]

/-- The model row meets every coded table from the model. -/
theorem master_demands (N : Model V θ K) (hj : Indexed I₀ K)
    (hm : S.Master K z) (hk : p ∈ K) : S.Demands I₀ (Model.height V K) z p := by
  intro α ha g hg he
  exact S.meets I₀ N hj hm ha hg (N.unpair (he ▸ hk)).2

/-- A coded table and its isomorphic image agree at the model cut. -/
theorem related_image {h : ZFSet.{u}} (N : IsoPair V θ K L h) (hj : Indexed I₀ K)
    (hp : S.Prepared K) (he : apply h I₀.f = I₀.f)
    (ht : p ∈ S.stock) (hk : p ∈ K) (hi : apply h p ∈ S.stock) :
    S.Related I₀ (Model.height V K) p (apply h p) := by
  obtain ⟨α, ha, g, hg, rfl⟩ := S.mem_stock.mp ht
  obtain ⟨hak, hgk⟩ := N.model₁.unpair hk
  have hl := ZFSet.mem_inter.mpr ⟨hak, ha⟩
  have ht' := N.fix hak (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In ha)
  rw [N.map_pair hak hgk, ht'] at hi ⊢
  obtain ⟨_, _, _, hu, he'⟩ := S.mem_stock.mp hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  have hs := S.same_image N hj hp he hl hg hgk hu
  constructor
  · intro β _ f _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨_, hu, rfl, hs⟩
  intro β _ f _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨_, hg, rfl, (same_equiv I₀ _ _).symm hs⟩

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
