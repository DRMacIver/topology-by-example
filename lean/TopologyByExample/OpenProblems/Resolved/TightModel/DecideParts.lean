/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Sections

/-!
# Shortening a relation by one row

Replace a relation on finite sets by the positivity predicate on
its sections. Choose one decisive test for each section.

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

/-- Success for a finite set persists above a node. -/
def Persistent (D : Chart V) (α R : ZFSet.{u}) :=
  ∀ t ∈ D.T, ∀ d ∈ D.T, t ⊆ d → ∀ X ∈ D.blocks α,
    ZFSet.pair t X ∈ R → ZFSet.pair d X ∈ R

/-- The section at a finite set is increasing. -/
theorem part_up (ha : α ∈ aleph1In V) (hr : Persistent D α R) (hx : X ∈ D.blocks α) :
    D.Increasing (level D.T α) b (D.part R X) := by
  intro t ht _ d hd htd z hz h
  exact (D.mem_part ha hd hz).mpr (hr t ht d hd htd _ (D.insert_block ha hx hz)
    ((D.mem_part ha ht hz).mp h))

/-- Relations that may occur in the reflection induction. -/
def Record (D : Chart V) (α R : ZFSet.{u}) :=
  R ∈ D.records ∧ Persistent D α R

/-- The shortened relation. -/
def shorter (α R : ZFSet.{u}) :=
  relation D.T (D.blocks α) fun t X ↦ S.Pos α (D.part R X) t

/-- Evaluation of the shortened relation. -/
theorem mem_shorter (ht : t ∈ D.T) (hx : X ∈ D.blocks α) :
    ZFSet.pair t X ∈ S.shorter α R ↔ S.Pos α (D.part R X) t := by
  rw [shorter, mem_relation, and_iff_right ht, and_iff_right hx]

/-- The shortened relation belongs to the ground model. -/
theorem shorter_mem (ha : α ∈ V) (hr : R ∈ V) : S.shorter α R ∈ V := by
  apply relation_mem D.tree (D.blocks_mem ha)
  zfdef [S.pos_def, D.def_part]
  exact fun _ ha _ hb ↦ D.part_mem ha hb

/-- The shortened relation can be shortened again. -/
theorem shorter_record (ha : α ∈ aleph1In V) (hr : R ∈ V) : Record D α (S.shorter α R) := by
  constructor
  · refine (mem_powersetIn (prod_mem D.tree (b3FinSubsetsIn_mem D.partials_mem))).mpr
      ⟨S.shorter_mem (trans aleph1In_mem ha) hr, fun p h ↦ ?_⟩
    unfold shorter relation at h
    obtain ⟨-, t, ht, X, hx, rfl, -⟩ := ZFSet.mem_sep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨ht, D.block_sub ha hx⟩
  intro t ht s hs hts X hx hp
  exact (S.mem_shorter hs hx).mpr (D.positive_up ((S.mem_shorter ht hx).mp hp) hts)

/-- The graph of the shortening operation is uniform. -/
theorem def_shorter : Definable3 V (fun X α R ↦ X = S.shorter α R) := by
  have ht := D.tree
  have h : DefinablePred V (fun ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
      ∃ t ∈ D.T, ∃ X ∈ D.blocks (ρ 1), p = ZFSet.pair t X ∧ S.Pos (ρ 1) (D.part (ρ 2) X) t) := by
    zfdef [S.pos_def, D.def_part, D.def_blocks]
    all_goals first
      | exact fun _ ha _ hb ↦ D.part_mem ha hb
      | exact fun _ ha ↦ D.blocks_mem ha
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (S.shorter_mem (hv 1) (hv 2))]
  refine forall_congr' fun p ↦ forall_congr' fun _ ↦ iff_congr Iff.rfl ?_
  unfold shorter relation
  refine ⟨?_, fun h ↦ (ZFSet.mem_sep.mp h).2⟩
  rintro ⟨t, ht, X, hx, rfl, h⟩
  exact mem_relation.mpr ⟨ht, hx, h⟩

/-- The table type at a given level. -/
abbrev tables (α : ZFSet.{u}) := funsIn V (D.blocks α) (apply S.f α)

/-- The table type is internal. -/
theorem tables_mem (ha : α ∈ V) : S.tables α ∈ V :=
  funsIn_mem (D.blocks_mem ha) (apply_mem S.families ha)

/-- The table chosen to decide all sections of R. -/
def Chooses (α R g : ZFSet.{u}) :=
  g ∈ S.tables α ∧ ∀ X ∈ D.blocks α, S.Decision α (D.part R X) (apply g X)

/-- An entire table can be chosen in the model. -/
theorem chooses (ha : α ∈ aleph1In V) (hr : Record D α R) :
    ∃ g ∈ V, S.Chooses α R g := by
  have hv := trans aleph1In_mem ha
  have hm := trans D.records_mem hr.1
  have hb := D.blocks_mem hv
  have hd : Definable2 V (fun X F ↦ S.Decision α (D.part R X) F) := by
    zfdef [S.decision_def, D.def_part]
    exact fun _ ha _ hb ↦ D.part_mem ha hb
  obtain ⟨g, hg, hG, he⟩ := Singular.select_rel hb (S.full ha).mem hd
    (fun _ hx ↦ D.decisive (level_mem D.tree ha) (apply_mem S.nodes hv) (S.full ha)
      (D.part_mem hm (trans hb hx)) (part_up ha hr.2 hx))
  exact ⟨g, hg, (mem_funsIn hb (S.full ha).mem).mpr ⟨hg, hG⟩,
    fun _ h ↦ he _ _ (CohenSymmetry.graph hG h)⟩

end Filters

end Chart

end TopologyByExample.Forcing.LevelSelection
