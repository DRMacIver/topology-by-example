/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Rows
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# Changing the indices in a hitting problem

Suppose a relation takes each index in a row to an index in the same row, and a hit at
the second index implies a hit at the first. Taking relational images transfers both the
statement that a family hits all the sets in a submodel and its forcing version for tables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit PartitionTight

/-- A relation in the submodel which preserves rows and reflects hits. -/
def RowReduction (I J e N H H' : ZFSet.{u}) : Prop :=
  ∃ R ∈ N, (∀ m ∈ J, ∀ i ∈ I, ZFSet.pair m i ∈ e →
    ∃ j ∈ I, ZFSet.pair m j ∈ e ∧ ZFSet.pair i j ∈ R) ∧
    ∀ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ R → ∀ n, ZFSet.pair n j ∈ H' → ZFSet.pair n i ∈ H

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ I J e N H H' q : ZFSet.{u}}

/-- Reduce the problem of hitting sets in the submodel to the same problem for another family. -/
theorem RowReduction.hits (h : RowReduction I J e N H H') (hm : Model V θ N) (hI : I ∈ N)
    (hh : Hits I J e H' N) : Hits I J e H N := by
  obtain ⟨R, hR, he, hr⟩ := h
  intro W hW hmeet n hn
  let X := ZFSet.sep (fun j ↦ ∃ i ∈ W, ZFSet.pair i j ∈ R) I
  have hne : ∃ a, a ∈ N := ⟨R, hR⟩
  have hX : X ∈ N := sep_mem_model hm hI (by bdef hne)
  obtain ⟨j, hj, hnj⟩ := hh X hX ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨i, hi, hmi⟩ := hmeet.2 m hm
    obtain ⟨j, hj, hmj, hij⟩ := he m hm i (hmeet.1 hi) hmi
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, i, hi, hij⟩, hmj⟩⟩ n hn
  obtain ⟨hj, i, hi, hij⟩ := ZFSet.mem_sep.mp hj
  exact ⟨i, hi, hr i (hmeet.1 hi) j hj hij n hnj⟩

/-- The reduction also applies to hits forced by a guarded condition. -/
theorem RowReduction.guard {Q : ForcingPoset V} (h : RowReduction I J e N H H')
    (hm : Model V θ N) (hI : I ∈ N) (hP : Q.P ∈ N) (hg : Guard I J e H' Q N q) :
    Guard I J e H Q N q := by
  obtain ⟨R, hR, he, hr⟩ := h
  intro D hD hT n hn p hp hpq
  let U := ZFSet.sep (fun y ↦ ∃ a ∈ Q.P, ∃ j ∈ I, y = ZFSet.pair a j ∧
    ∃ i ∈ I, ZFSet.pair a i ∈ D ∧ ZFSet.pair i j ∈ R) (ZFSet.prod Q.P I)
  have hne : ∃ a, a ∈ N := ⟨R, hR⟩
  have hU : U ∈ N := sep_mem_model hm (hm.prod_mem hP hI) (by bdef hne)
  have ht : Table I J e Q U := by
    intro s hs m hm
    obtain ⟨i, hi, hmi, a, ha, has, hai⟩ := hT s hs m hm
    obtain ⟨j, hj, hmj, hij⟩ := he m hm i hi hmi
    exact ⟨j, hj, hmj, a, ha, has, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hj⟩,
      a, ha, j, hj, rfl, i, hi, hai, hij⟩⟩
  obtain ⟨v, hv, hvp, a, ha, hva, j, hj, hU, hnj⟩ := hg U hU ht n hn p hp hpq
  obtain ⟨-, _, -, _, -, heq, i, hi, hai, hij⟩ := ZFSet.mem_sep.mp hU
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨v, hv, hvp, _, ha, hva, i, hi, hai, hr i hi _ hj hij n hnj⟩

end TopologyByExample.Forcing.GradedFull
