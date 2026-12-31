/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Base
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A table of greatest-element names

A definable name for the greatest element, computed from the stage
and its prefix, gives a single table for the whole iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter

/-- Tabulate the names using the graph of the countable support iteration. -/
theorem TopName.exists_of_def {M : CTM.{u}} {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hd : DefTerm M.carrier fun ρ ↦ S.stageQone (ρ 0) (ρ 1) (ρ 2)) :
    ∃ o, TopName S o := by
  let R (i z : ZFSet.{u}) := ∃ p ∈ M.carrier, ∃ l ∈ M.carrier,
    ZFSet.pair i (ZFSet.pair p l) ∈ csIterGraph M S ∧ z = ZFSet.pair i (S.stageQone i p l)
  have hr : Definable2 M.carrier R :=
    .ex' (.ex' ((DefinablePred.mem' (.pair (.var 2) (.pair (.var 1) (.var 0)))
      (.const (csIterGraph_mem S))).and (.eq' (.var 3)
        (.pair (.var 2) (hd.reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))))
  have he (i) (hi : i ∈ κ) (z) : R i z ↔ z = ZFSet.pair i (csIterStageQ M S hi).qOne := by
    rw [csIterStageQ_Qone]
    have hv := trans S.κ_mem hi
    refine ⟨?_, fun h ↦ ⟨_, csIterP_mem S hv, _, csIterLe_mem S hv,
      (pair_mem_wfRecGraph_csIter S).mpr ⟨ZFSet.mem_insert_of_mem _ hi, rfl, rfl⟩, h⟩⟩
    rintro ⟨_, -, _, -, h, rfl⟩
    obtain ⟨-, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter S).mp h
    rfl
  have hm (i) (hi : i ∈ κ) :=
    pair_mem (trans S.κ_mem hi) (csIterStageQ M S hi).Q_one_mem
  obtain ⟨o, ho, hof⟩ := replacement_of_definable hr S.κ_mem fun i hi ↦
    ⟨_, ⟨hm i hi, (he i hi _).mpr rfl⟩, fun _ h ↦ (he i hi _).mp h.2⟩
  have mem {z} (hz : z ∈ o) : ∃ i, ∃ hi : i ∈ κ, z = ZFSet.pair i (csIterStageQ M S hi).qOne :=
    let ⟨_, i, hi, h⟩ := (hof z).mp hz
    ⟨_, hi, (he i hi z).mp h⟩
  refine ⟨o, ho, ⟨fun z hz ↦ ?_, fun i x y hx hy ↦ ?_⟩,
    fun i hi ↦ (hof _).mpr ⟨hm _ hi, _, hi, (he i hi _).mpr rfl⟩⟩
  · obtain ⟨_, _, e⟩ := mem hz
    exact ⟨_, _, e⟩
  obtain ⟨j, hj, ex⟩ := mem hx
  obtain ⟨k, hk, ey⟩ := mem hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ex
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ey
  rfl

end TopologyByExample.Forcing.NoNewReals
