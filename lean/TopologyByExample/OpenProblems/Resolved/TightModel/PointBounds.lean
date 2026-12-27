/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ShrinkNames

/-!
# Countable bounds for pairs of basic open sets

A level on which choices are available has only countably many
nodes. Take a bound there, then another bound over the range of
a row.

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

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

/-- A uniform bound for one point name. -/
theorem provided (hr : E.Regular) (hi : E.I ⊆ aleph1In M.carrier) (hy : y ∈ E.Y) :
    ∃ β ∈ aleph1In M.carrier, E.Provided y β := by
  have hI := E.opens
  have hR := E.incidences
  have hv := trans E.names hy
  have hd : Definable1 M.carrier (E.LocalPair y) := by
    unfold LocalPair Hit
    zfdef [E.shrinks_def]
  obtain ⟨α, ha, hall⟩ := E.souslin.exists_level E.tree hd (by
    rintro t ht s hs hts ⟨i, hii, j, hj, h, h'⟩
    exact ⟨i, hii, j, hj, E.up t ht s hs hts i hii y hy h, E.shrink_up hts h'⟩)
    (fun _ ht ↦ E.dense_pair hr hy ht)
  have hd' : Definable2 M.carrier (E.PairAt y) := by
    unfold PairAt Hit
    zfdef [E.shrinks_def]
  obtain ⟨β, hb, hp⟩ := exists_countable_bound (level_mem E.tree ha)
    (level_count E.tree E.souslin ha) hd' (by
      intro t ht
      obtain ⟨ht, he⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨i, hii, j, hj, hh⟩ := hall t ht (by rw [he])
      exact ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In
        (isLimitOrdinal_aleph1In.2.2 _ (hi hii)) (isLimitOrdinal_aleph1In.2.2 _ (hi hj)),
        i, hii, j, hj, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), hh⟩)
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In ha hb, fun t ht hl ↦ ?_⟩
  have hle : α ⊆ dom t := fun _ h ↦ hl (ZFSet.mem_union.mpr (.inl h))
  have hu := E.prefix_level ht ha hle
  obtain ⟨γ, hg, i, hii, j, hj, h₁, h₂, hh, h⟩ := hp _ hu
  have hs := (isOrdinal_aleph1In.mem hb).isTransitive _ hg
  exact ⟨i, hii, j, hj, ZFSet.mem_union.mpr (.inr (hs h₁)), ZFSet.mem_union.mpr (.inr (hs h₂)),
    E.up _ (ZFSet.mem_sep.mp hu).1 _ ht ZFSet.sep_subset i hii y hy hh,
    E.shrink_up ZFSet.sep_subset h⟩

/-- A ground chart with basic pairs supplied for all point names. -/
def Supplies := ∀ y ∈ D.Y, ∃ β ∈ aleph1In V, D.Provided y β

/-- All values of a row have point names. -/
theorem values (hz : z ∈ D.rows δ) (hδ : δ ∈ aleph1In V) : ran z ⊆ D.Y := by
  intro y hy
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  exact (ZFSet.pair_mem_prod.mp ((D.row_func hδ hz).1 hx)).2

/-- The range of any row is internally countable. -/
theorem count_values (hz : z ∈ D.rows δ) (hδ : δ ∈ aleph1In V) : IsCountableIn V (ran z) := by
  have hf := D.row_func hδ hz
  exact countable_ran_of_isFunction (trans (D.rows_mem hδ) hz) (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ level_count D.tree D.souslin hδ)

/-- Simultaneous bound for the range of a row. -/
theorem row_bound (hs : D.Supplies) (hz : z ∈ D.rows δ) (hδ : δ ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, ∀ y ∈ ran z, D.Provided y β := by
  obtain ⟨β, hb, h⟩ := exists_countable_bound (ran_mem (trans (D.rows_mem hδ) hz))
    (D.count_values hz hδ) D.provided_def (fun y hy ↦ hs y (D.values hz hδ hy))
  refine ⟨β, hb, fun y hy ↦ ?_⟩
  obtain ⟨γ, hg, hh⟩ := h _ hy
  exact D.provided_mono ((isOrdinal_aleph1In.mem hb).isTransitive _ hg) hh

end Chart

end TopologyByExample.Forcing.LevelSelection
