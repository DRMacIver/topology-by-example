/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Run

/-!
# Free sequences for decoded lists

The preparation adds no reals. Therefore the request evaluated at the
following stage uses exactly the same set of reals, the same relation
and the same ordinal. In particular this treats omitted ultrafilter points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary.Run

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints CompactPoints.Cells
open MillerReflect

variable {M : CTM.{u}} {A : Boundary.{u}} {B : FarRelationRows.Book M} {hr : A.Ready M.carrier}
  {P : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {hG : IsGeneric (full (iteration B hr P)) G} (r : Run B hr P hG)
  {α C : ZFSet.{u}}

include r

theorem free_of_initial (hα : α ∈ aleph2In M.carrier) (hl : α ∈ limits M)
    (he : C = decodeRel (stage hG hα).carrier α (val (upTo (S := iteration B hr P) α G)
      (guessName B α (poset (S := iteration B hr P) hα).P)))
    (hi : NoFree (stage hG hα).carrier (relOf (realsIn (stage hG hα).carrier) C) →
      ∃ k z, Initial (stage hG hα).carrier (relOf (realsIn (stage hG hα).carrier) C) k z) :
    HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier
      (relOf (realsIn (stage hG hα).carrier) C) := by
  by_cases hn : NoFree (stage hG hα).carrier (relOf (realsIn (stage hG hα).carrier) C)
  swap
  · unfold NoFree at hn
    push Not at hn
    obtain ⟨a, ha, b, hb, hf⟩ := hn
    have h : HasFreeSequenceOver (stage hG hα).carrier (stage hG hα).carrier
        (relOf (realsIn (stage hG hα).carrier) C) := ⟨a, ha, b, hb, hf⟩
    exact h.mono subset_rfl (stage_subset hG hα) subset_rfl
  obtain ⟨k, z, E⟩ := hi hn
  have h₁ := insert_self_mem_aleph2In hα
  have h₂ := insert_self_mem_aleph2In h₁
  have hs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hm := stage_mono hG hα h₁ hs
  have hw := (Iteration.keeps_first B hr P hl).reals_succ hG hα h₁
  have ho := (r.one h₁).trans (r.one hα).symm
  have hC := guess_mem hα he
  have hstep := free.prepare.makes B hr _ _ hG r.stages r.gch r.small
    (Iteration.chosen_first B hr P hl) hα h₁ hC
    (by rw [sUnion_insert_self (isOrdinal_aleph2In.mem hα)]; exact he)
    (exists_prepare (r.ready hα) (r.holds hα) (r.ch hα) (r.power hα) hC E)
  rw [← ho] at hstep
  have hpos := (free.prepare_iff (r.power h₁) (r.ready h₁).key_mem
    (hm realsIn_mem) (hm hC)).mp hstep
  have hh := free.makes B hr _ _ hG r.stages r.gch r.small
    (Iteration.chosen_second B hr P hl) h₁ h₂ (hm hC)
    (by rw [id, sUnion_insert_self (isOrdinal_aleph2In.mem hα),
          decode_later hG r.stages r.gch r.small hα h₁ hs]; exact he)
    (by unfold realsIn; rw [hw]; exact hpos)
  unfold realsIn at hh
  rw [hw, ho] at hh
  have hm' := hm.trans (stage_mono hG h₁ h₂ fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  exact ((codedFreeF_iff hm' hC).mp hh).mono hm' (stage_subset hG h₂) subset_rfl

theorem compact : SeqCompactPointsFullIn (finalModel hG).carrier := by
  refine seqCompactPointsFullIn_of_freesGuesses (B := B) r.pic r.gch r.small hG ?_
  rintro α hα hl C p he rfl h
  refine r.free_of_initial hα hl he fun hn ↦ ?_
  obtain ⟨k, z, S, hz, hu, ha⟩ := h.exists_pointList (r.ch hα)
  exact ⟨k, z, S, hz, hu, ha, hn⟩

end TopologyByExample.Forcing.Tracked.Boundary.Run
