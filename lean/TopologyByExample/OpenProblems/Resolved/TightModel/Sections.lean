/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.UniformCones

/-!
# Sections indexed by finite sets of rows

In the reflection argument every inserted height has to pass
the same tests. Recording the set of projections therefore suffices
even if some of the rows coincide.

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

/-- All candidate rows before imposing their domains. -/
abbrev partials := powersetIn V (ZFSet.prod D.T D.Y)

/-- The space of partial rows is internal. -/
theorem partials_mem : D.partials ∈ V := powersetIn_mem (prod_mem D.tree D.names)

/-- The possible finite sets of rows at one level. -/
abbrev blocks (α : ZFSet.{u}) := b3FinSubsetsIn V (D.rows α)

/-- A uniform domain for relations on finite sets of rows. -/
abbrev records := powersetIn V (ZFSet.prod D.T (b3FinSubsetsIn V D.partials))

/-- The domain of relations is internal. -/
theorem records_mem : D.records ∈ V :=
  powersetIn_mem (prod_mem D.tree (b3FinSubsetsIn_mem D.partials_mem))

/-- The block space is internal. -/
theorem blocks_mem (ha : α ∈ V) : D.blocks α ∈ V := b3FinSubsetsIn_mem (D.rows_at ha)

/-- Definability of the block space. -/
theorem def_blocks : Definable2 V (fun x α ↦ x = D.blocks α) := by
  unfold blocks
  zfdef [D.def_rows, def_fin (V := V)]
  exact fun _ h ↦ D.rows_at h

/-- Every block belongs to the common bound on blocks. -/
theorem block_sub (ha : α ∈ aleph1In V) (hx : X ∈ D.blocks α) :
    X ∈ b3FinSubsetsIn V D.partials := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (D.rows_mem ha)).mp hx
  exact (mem_finSubsetsIn_iff D.partials_mem).mpr ⟨fun _ h ↦ D.row_sub ha (hs h), hf⟩

/-- The empty block. -/
theorem empty_block (ha : α ∈ aleph1In V) : ∅ ∈ D.blocks α :=
  (mem_b3FinSubsetsIn (D.rows_mem ha)).mpr ⟨empty_mem _, ZFSet.empty_subset _, isFiniteIn_empty⟩

/-- Adjoin one additional row. -/
theorem insert_block (ha : α ∈ aleph1In V) (hx : X ∈ D.blocks α) (hy : y ∈ D.rows α) :
    insert y X ∈ D.blocks α := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (D.rows_mem ha)).mp hx
  refine (mem_finSubsetsIn_iff (D.rows_mem ha)).mpr ⟨fun _ h ↦ ?_,
    (hf.insert y).subset fun _ h ↦ ZFSet.mem_insert_iff.mp h⟩
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact hy
  exact hs h

/-- A section records all possible extra rows relative to X. -/
def part (R X : ZFSet.{u}) :=
  relation D.T D.partials fun t z ↦ ZFSet.pair t (insert z X) ∈ R

/-- An entry in a section. -/
theorem mem_part (ha : α ∈ aleph1In V) (ht : t ∈ D.T) (hz : z ∈ D.rows α) :
    ZFSet.pair t z ∈ D.part R X ↔ ZFSet.pair t (insert z X) ∈ R := by
  rw [part, mem_relation, and_iff_right ht, and_iff_right (D.row_sub ha hz)]

/-- A section lies in the ground model. -/
theorem part_mem (hr : R ∈ V) (hx : X ∈ V) : D.part R X ∈ V := by
  apply relation_mem D.tree D.partials_mem
  zfdef [def_insert (V := V)]
  exact fun _ ha _ hb ↦ insert_mem ha hb

/-- A section is a member of the space used for supports. -/
theorem part_rel (hr : R ∈ V) (hx : X ∈ V) : D.part R X ∈ D.relations :=
  (mem_powersetIn (prod_mem D.tree D.partials_mem)).mpr
    ⟨D.part_mem hr hx, by unfold part relation; exact ZFSet.sep_subset⟩

/-- Uniform definition of a section. -/
theorem def_part : Definable3 V (fun A R X ↦ A = D.part R X) := by
  have ht := D.tree
  have hu := D.partials_mem
  have h : DefinablePred V (fun ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔
      ∃ t ∈ D.T, ∃ z ∈ D.partials, p = ZFSet.pair t z ∧
        ZFSet.pair t (insert z (ρ 2)) ∈ ρ 1) := by
    zfdef [def_insert (V := V)]
    exact fun _ ha _ hb ↦ insert_mem ha hb
  refine h.of_iff fun ρ hv ↦ ?_
  beta_reduce
  rw [← equal_ground (hv 0) (D.part_mem (hv 1) (hv 2))]
  refine forall_congr' fun p ↦ forall_congr' fun _ ↦ iff_congr Iff.rfl ?_
  unfold part relation
  refine ⟨?_, fun h ↦ (ZFSet.mem_sep.mp h).2⟩
  rintro ⟨t, ht, z, hz, rfl, h⟩
  exact mem_relation.mpr ⟨ht, hz, h⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
