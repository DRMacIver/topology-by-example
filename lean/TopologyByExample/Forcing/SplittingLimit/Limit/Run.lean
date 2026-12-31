/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Descend
public import TopologyByExample.Forcing.SplittingLimit.Limit.Setup

/-!
# The trace of a run at a limit

The run meets every dense set from the submodel, so the filter it generates reads
all the tests on the pages of the search.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J θ₀ θ K X n a b p g f gl x y v w : ZFSet.{u}}

theorem move_le (hh : NextState S n a w x y) : (full S).Le (move y) (move x) := by
  obtain ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hs⟩ := hh
  simp only [move, fst_pair, snd_pair]
  exact hs.2.1

variable {h : AtLimit S o H J θ₀ θ K X n a}
  {hv : Schedule M.carrier K v}
  {hg : GoodWith S K n a b p g (goodTraces M.carrier H J K)}
  (hr : (h.search hv hg).Run f)
include hr

theorem condition {i} (hi : i ∈ ZFSet.omega) :
    move (apply f i) ∈ K ∧ move (apply f i) ∈ (csIterPoset M S h.stage).P := by
  have hx := hr.state hi
  obtain ⟨c, p, g, he⟩ := stateWith_cases hx
  rw [he, move, fst_pair, snd_pair]
  obtain ⟨⟨-, -, hk, hp, ha, -⟩, -⟩ := (h.ctx.mem_statesWith h.stage).mp (he ▸ hx)
  exact ⟨hk, (mem_stage h.stage).mpr ⟨hp, ha⟩⟩

theorem descends : Search.Descends (csIterPoset M S h.stage) K move f :=
  ⟨fun _ hi ↦ (condition hr hi).1, fun _ hi ↦ (le_stage h.stage
    ((mem_stage h.stage).mp (condition hr (ZFSet.omega_succ hi)).2).2
    ((mem_stage h.stage).mp (condition hr hi).2).2).mpr (move_le (hr.step _ hi))⟩

theorem generates (hgen : Generated S K a (fun i ↦ apply f (zfNat i)) gl) :
    Search.Generates (csIterPoset M S h.stage) K move f gl := by
  intro t
  rw [hgen]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨hta, i, c, p, g, he, hle⟩
    have hi := zfNat_mem_omega.{u} i
    change apply f (zfNat i) = _ at he
    exact ⟨_, hi, (le_stage h.stage ((mem_stage h.stage).mp (condition hr hi).2).2 hta).mpr
      (by rwa [he, move, fst_pair, snd_pair])⟩
  rintro ⟨k, hk, hl⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨c, p, g, he⟩ := stateWith_cases (hr.state hk)
  have ht := ((mem_stage h.stage).mp hl.mem_right).2
  have hle := (le_stage h.stage ((mem_stage h.stage).mp hl.mem_left).2 ht).mp hl
  rw [he, move, fst_pair, snd_pair] at hle
  exact ⟨ht, i, c, p, g, he, hle⟩

theorem trace :
    ∃ gl, Search.Generates (csIterPoset M S h.stage) K move f gl ∧
      Frame.Trace (csIterPoset M S h.stage) K gl := by
  obtain ⟨gl, hm, hgen, hf, -⟩ := h.ctx.finish_run h.stage (b := b) (p := p) (g := g)
    (v := fun i ↦ apply v (zfNat i)) hr.mem hr.graph
    (fun i ↦ (ZFSet.mem_inter.mp (hr.state (zfNat_mem_omega i))).1) hr.first
    (fun i ↦ hr.step _ (zfNat_mem_omega i)) hv.late
  exact ⟨gl, generates hr hgen, (descends hr).trace (generates hr hgen) hm (meets_stage h.stage hf)⟩

end TopologyByExample.Forcing.SplittingLimit.AtLimit
