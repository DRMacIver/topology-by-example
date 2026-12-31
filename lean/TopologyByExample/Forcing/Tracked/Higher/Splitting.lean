/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Frees
import TopologyByExample.Forcing.CompactChains.Last.Splitting

/-!
# Splitting far relations in the last model

Guess a relation with its two arguments shifted, leaving the two pieces
for the list and its omitted point empty. At a reflecting stage CH
supplies a suitable list and omitted point there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary.Run

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints CompactPoints.Cells
open MillerReflect SymmetricSystems

variable {M : CTM.{u}} {A : Boundary.{u}} {B : FarRelationRows.Book M} {hr : A.Ready M.carrier}
  {P : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {hG : IsGeneric (full (iteration B hr P)) G} (r : Run B hr P hG)

include r

theorem splitting : SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  refine splittingFarHasFreeSequenceIn_of_subset fun R hR hRs hF hsp ↦ ?_
  obtain ⟨c, hc, ⟨hcf, hcs⟩, hcl⟩ :=
    exists_list_of_small r.gch B.W_mem B.listing B.e_mem B.pairing r.small
  obtain ⟨ν, -, -, hν, hνG⟩ := exists_guessing_relations_of_chStages r.stages B.g_mem B.guessing
    B.e_mem B.pairing hc hcf hcs B.i_mem B.tripling
  have hcode := codeRel_mem hR (empty_mem _) (empty_mem _)
  obtain ⟨α, hα, hb, htrace, hfar⟩ := exists_stage_far_of_closed hG r.stages hR hF hsp
    (hνG G hG _ hcode codeRel_subset)
  let V := (stage hG hα).carrier
  let C := decodeRel V α (val (upTo (S := iteration B hr P) α G) (apply ν α))
  have hv := val_guessName_later B hG hα hα (fun _ h ↦ h) hcl (hν α hα).1 (hν α hα).2
  have he : C = decodeRel V α (val (upTo (S := iteration B hr P) α G)
      (guessName B α (poset (S := iteration B hr P) hα).P)) := congrArg (decodeRel V α) hv.symm
  have hVN := stage_subset hG hα
  have hs (z) : z ∈ relOf (realsIn V) C ↔ z ∈ R ∧ z ∈ V := by
    constructor
    · intro hz
      obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨(mem_restrict_codeRel hVN htrace ha hb).1.mp hz,
        pair_mem (trans realsIn_mem ha) (trans realsIn_mem hb)⟩
    · rintro ⟨hz, hzV⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hRs hz)
      have ha' := (mem_powersetIn omega_mem).mpr
        ⟨(of_pair_mem hzV).1, ((mem_powersetIn omega_mem).mp ha).2⟩
      have hb' := (mem_powersetIn omega_mem).mpr
        ⟨(of_pair_mem hzV).2, ((mem_powersetIn omega_mem).mp hb).2⟩
      exact (mem_restrict_codeRel hVN htrace ha' hb').1.mpr hz
  obtain ⟨hF', hsp'⟩ := hfar _ hs
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans aleph2In_mem hα)) hb
  have hm : α ∈ limits M := ZFSet.mem_sep.mpr
    ⟨hα, fun _ h ↦ ⟨_, hl.2.2 _ h, ZFSet.mem_insert _ _⟩⟩
  have hC := guess_mem (hG := hG) hα he
  have hf := r.free_of_initial hα hm he (Splitting.exists_initial (r.ch hα)
    ⟨relOf_mem hC, hF'⟩ hsp')
  exact hf.lift hVN hVN subset_rfl (stage_aleph1In_eq hG r.pic hα)
    fun _ h ↦ ((hs _).mp h).1

end TopologyByExample.Forcing.Tracked.Boundary.Run
