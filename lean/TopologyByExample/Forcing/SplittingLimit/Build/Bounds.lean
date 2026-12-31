/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Stage

/-!
# A single set of possible states

The successive tables, registers, requests and rows are all bounded independently
of the countable ordinal at which they occur. This supplies a range for choice
recursion and uniform bounds for the unions at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a H Q R J S : ZFSet.{u}}

/-- Possible entries for a level table or a register. -/
def entries (V : Set ZFSet.{u}) [TransitiveModel V] := ZFSet.prod (aleph1In V) (levels V)

/-- Possible requests, with the set of pins contained in a level. -/
def asks (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.prod (aleph1In V) (ZFSet.prod (aleph1In V)
    (ZFSet.prod (levels V) (powersetIn V (books V))))

/-- Possible rows, whose books give single subsets rather than families. -/
def records (V : Set ZFSet.{u}) [TransitiveModel V] :=
  let P := powersetIn V (aleph1In V)
  ZFSet.prod P (ZFSet.prod P (ZFSet.prod P (powersetIn V (ZFSet.prod ZFSet.omega (levels V)))))

/-- A range for the recursion, including a default value. -/
def states (V : Set ZFSet.{u}) [TransitiveModel V] :=
  insert ∅ (ZFSet.prod (powersetIn V (entries V)) (ZFSet.prod (powersetIn V (entries V))
    (ZFSet.prod (powersetIn V (asks V)) (powersetIn V (records V)))))

theorem entries_mem : entries V ∈ V := prod_mem aleph1In_mem levels_mem

theorem asks_mem : asks V ∈ V :=
  prod_mem aleph1In_mem (prod_mem aleph1In_mem (prod_mem levels_mem (powersetIn_mem books_mem)))

theorem records_mem : records V ∈ V :=
  have hp := powersetIn_mem (aleph1In_mem (M := V))
  prod_mem hp (prod_mem hp (prod_mem hp (powersetIn_mem (prod_mem omega_mem levels_mem))))

theorem states_mem : states V ∈ V :=
  insert_mem (empty_mem V) (prod_mem (powersetIn_mem entries_mem) (prod_mem
    (powersetIn_mem entries_mem) (prod_mem (powersetIn_mem asks_mem) (powersetIn_mem records_mem))))

theorem Frame.bounded (h : Frame V a H) : H ⊆ entries V := by
  intro p hp
  obtain ⟨b, hb, K, hk, rfl⟩ := ZFSet.mem_prod.mp (h.graph.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨below_small h.small hb, hk⟩

theorem Register.bounded (h : Register V a H Q J) (hf : Frame V a H) : J ⊆ entries V := by
  intro j hj
  have hh := h.plate j hj
  have hb := mem_aleph1_trans hh.rank hf.small
  have hs := (hf.closed _ (before_last hh.rank)).1
  rw [hh.1]
  exact ZFSet.pair_mem_prod.mpr ⟨hb, level_of_subset hb (snd_mem (trans h.mem hj))
    (fun _ hx ↦ hs (hh.sub hx))⟩

theorem Working.asks (h : Working V a H Q R) : Q ⊆ Build.asks V := by
  intro q hq
  have hm := trans h.qm hq
  have hf := (h.valid q hq).1
  have hb := below_small h.frame.small hf.hi
  have hs := (h.frame.closed _ hf.hi).1
  rw [hf.1]
  exact ZFSet.pair_mem_prod.mpr ⟨below_small h.frame.small hf.lo, ZFSet.pair_mem_prod.mpr
    ⟨hb, ZFSet.pair_mem_prod.mpr ⟨level_of_subset hb (pin_mem hm) (fun _ hx ↦ hs (hf.sub hx)),
      (mem_powersetIn books_mem).mpr ⟨book_mem hm, hf.2.1⟩⟩⟩⟩

theorem Working.records (h : Working V a H Q R) : R ⊆ Build.records V := by
  intro r hr
  have hm := trans h.act.mem hr
  have hs := h.act.sound r hr
  have he := h.encoded r hr
  have hh : high r ⊆ aleph1In V := fun _ hx ↦ mem_aleph1_trans (hs.top hx) h.frame.small
  have hl := mem_up_to h.frame.ord hs.ord hs.sub
  rw [he.1]
  refine ZFSet.pair_mem_prod.mpr
    ⟨(mem_powersetIn aleph1In_mem).mpr ⟨low_mem hm, fun _ hx ↦ hh (hs.le hx)⟩,
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn aleph1In_mem).mpr ⟨high_mem hm, hh⟩,
        ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn aleph1In_mem).mpr
          ⟨pin_mem hm, fun _ hx ↦ hh (hs.pin_sub hx)⟩,
          (mem_powersetIn (prod_mem omega_mem levels_mem)).mpr ⟨book_mem hm, ?_⟩⟩⟩⟩
  intro p hp
  obtain ⟨n, hn, rfl⟩ := he.2 p hp
  exact ZFSet.pair_mem_prod.mpr ⟨hn, level_of_subset (below_small h.frame.small hl)
    (block_mem hm hn) (((mem_finSubsetsIn_iff (powersetIn_mem (low_mem hm))).mp (hs.valid hn)).1)⟩

theorem State.bounded (h : State V a S) : S ∈ states V := by
  rw [h.code]
  exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
    ⟨(mem_powersetIn entries_mem).mpr ⟨h.work.frame.mem, h.work.frame.bounded⟩,
      ZFSet.pair_mem_prod.mpr
        ⟨(mem_powersetIn entries_mem).mpr ⟨h.reg.mem, h.reg.bounded h.work.frame⟩,
          ZFSet.pair_mem_prod.mpr
            ⟨(mem_powersetIn asks_mem).mpr ⟨h.work.qm, h.work.asks⟩,
              (mem_powersetIn records_mem).mpr ⟨h.work.act.mem, h.work.records⟩⟩⟩⟩)

end TopologyByExample.Forcing.SplittingLimit.Build
