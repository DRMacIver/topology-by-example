/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.SouslinFree.Countable.Iteration
public import TopologyByExample.Forcing.SouslinFree.Countable.SuccessorQuotient
import TopologyByExample.Forcing.LaverHitting.SuccessorTable

/-!
# Passing a successor table to the two-step order

Pull a table back by insertion of the last coordinate. The rows are still
met because every condition extending an inserted condition
is itself in the range of insertion.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows.Successor

open TransitiveModel PPointLimit
open LaverHitting.Successor (stage steps project)

variable {J θ N γ E D : ZFSet.{u}}

variable {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (hγ : γ ∈ κ)
  (hγ1 : insert γ γ ∈ insert κ κ)

/-- Pull back a row table along insertion of the last coordinate. -/
theorem pullback (h : Model M.carrier θ N) (hg : γ ∈ N) (ha : (P spec hγ1).P ∈ N)
    (hb : (steps spec hγ).P ∈ N) (hd : D ∈ N)
    (hE : Rows J spec (ZFSet.mem_insert_of_mem κ hγ) N E) (hu : RowTable J (P spec hγ1) E D) :
    ∃ F ∈ N, F ⊆ ZFSet.prod (steps spec hγ).P ZFSet.omega ∧
      TwoTable (csIterStageQ M spec hγ) J E F ∧
      ∀ u σ i, ZFSet.pair (ZFSet.pair u σ) i ∈ F →
        ZFSet.pair (insert (ZFSet.pair γ σ) u) i ∈ D := by
  refine ⟨_, LaverHitting.Successor.pullback_mem h hg ha hb hd, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · intro z hz m hm
    obtain ⟨u, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
      (show z ∈ twoStepP M (stage spec hγ) (csIterStageQ M spec hγ) from hz))
    obtain ⟨hp, -, -⟩ := csIter_succ_insert spec hγ hγ1 hz
    obtain ⟨i, hi, d, hd', hdp, hrow, hdi⟩ := hu _ hp m hm
    obtain ⟨hle, he⟩ := project spec hγ hγ1 hdp hz
    refine ⟨i, hi, _, hle.mem_left, hle, ⟨_, _, rfl, hE.proj hγ1 hrow⟩,
      ZFSet.mem_pairSep.mpr ⟨_, hle.mem_left, _, hi, rfl, _, _, rfl,
        insert (ZFSet.pair γ (apply d γ)) (restrict d γ), by rwa [he], ?_⟩⟩
    exact ⟨fun _ hx ↦ ZFSet.mem_insert_iff.mp hx, ZFSet.mem_insert _ _,
      fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx, by rwa [he]⟩
  intro u σ i hie
  obtain ⟨_, -, _, -, he, a, b, hr, p, -, hx, hb', ha', hpi⟩ := ZFSet.mem_pairSep.mp hie
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
  have hep : p = insert (ZFSet.pair γ σ) u := by
    ext x
    rw [ZFSet.mem_insert_iff]
    exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
  rwa [← hep]

end TopologyByExample.Forcing.IndexedRows.Successor
