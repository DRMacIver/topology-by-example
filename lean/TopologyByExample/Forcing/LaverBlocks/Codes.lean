/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Reach
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
public import TopologyByExample.Forcing.SouslinFree.Countable.Preserved

/-!
# Rows of finite blocks

Fix a coding of the Schreier family by natural numbers. Row m contains the codes of
all blocks strictly above m, including the empty block. Thus meeting every row means
having blocks with unbounded minima. Inclusion of the empty block allows a constant
sequence of labels to be handled without a separate hitting test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D C H i m a : ZFSet.{u}}

/-- The rows of the coding. -/
def rows (D C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun m i ↦ ∃ a ∈ D, ZFSet.pair a i ∈ C ∧ ∀ j ∈ a, m ∈ j)
    ZFSet.omega ZFSet.omega

theorem mem_rows : ZFSet.pair m i ∈ rows D C ↔
    m ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ ∃ a ∈ D, ZFSet.pair a i ∈ C ∧ ∀ j ∈ a, m ∈ j :=
  pair_mem_pairSep

theorem rows_mem (hd : D ∈ V) (hc : C ∈ V) : rows D C ∈ V :=
  pairSep_mem (by zfdef) omega_mem omega_mem

/-- Every row contains the empty block. -/
theorem nonempty_rows (h : Blocks D) (hc : IsInjection D ZFSet.omega C) :
    NonemptyRows ZFSet.omega ZFSet.omega (rows D C) := by
  refine ⟨fun z hz ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨i, hi, -⟩ := hc.1.2 _ h.empty
  have hiω := (ZFSet.pair_mem_prod.mp (hc.1.1 hi)).2
  exact ⟨i, hiω, mem_rows.mpr ⟨hm, hiω, _, h.empty, hi,
    fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩⟩

/-- Recover a subfamily of blocks from its codes. -/
def decode (D C H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ i ∈ H, ZFSet.pair a i ∈ C) D

theorem mem_decode : a ∈ decode D C H ↔ a ∈ D ∧ ∃ i ∈ H, ZFSet.pair a i ∈ C :=
  ZFSet.mem_sep

theorem code_in (hc : IsInjection D ZFSet.omega C) (ha : a ∈ decode D C H)
    (hi : ZFSet.pair a i ∈ C) : i ∈ H := by
  obtain ⟨_, j, hj, hjc⟩ := mem_decode.mp ha
  exact ((apply_eq_of_mem (isFunction_of_isFunc hc.1) hjc).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hc.1) hi)) ▸ hj

/-- A set hitting the tests on codes hits the corresponding block tests. -/
theorem hits_of_codes (M : Model V θ N) (hC : C ∈ N) (hc : IsInjection D ZFSet.omega C)
    (hit : ∀ W ∈ N, MeetsSet ZFSet.omega (rows D C) W → ∃ i ∈ W, i ∈ H) :
    Hits N D (decode D C H) := by
  intro W hw hd hl
  let Y := ZFSet.sep (fun i ↦ ∃ a ∈ W, ZFSet.pair a i ∈ C) ZFSet.omega
  have hy : Y ∈ N := M.sep (M.omega_mem hw)
    (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3))
    [W, C] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl) <;> assumption) (fun _ _ ↦ Iff.rfl)
  obtain ⟨i, hi, hh⟩ := hit Y hy ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨b, hb, he⟩ := hl m hm
    obtain ⟨j, hj, -⟩ := hc.1.2 _ (hd hb)
    have hjω := (ZFSet.pair_mem_prod.mp (hc.1.1 hj)).2
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hjω, b, hb, hj⟩,
      mem_rows.mpr ⟨hm, hjω, b, hd hb, hj, he⟩⟩⟩
  obtain ⟨-, b, hb, he⟩ := ZFSet.mem_sep.mp hi
  exact ⟨b, hb, mem_decode.mpr ⟨hd hb, i, hh, he⟩⟩

end TopologyByExample.Forcing.LaverBlocks
