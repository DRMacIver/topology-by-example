/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Run
public import TopologyByExample.Forcing.ThinSets.Step
import TopologyByExample.Forcing.Tracked.Thin.Result
import TopologyByExample.Forcing.CompactPoints.Third
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# Thin sets in the last model

The ideal of countable thin sets gives an order which also preserves
adherence in the current completion. A trace guessed at a limit stays
unchanged until the third stage, where this order witnesses the request.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel ProperIteration StageReflect FarRelationRows CompactPoints ThinSets

variable {A : Boundary.{u}} {M : CTM.{u}}

private theorem exists_thin {N : CTM.{u}} {X R : ZFSet.{u}} (h : Admits N.carrier X R)
    (hr : A.Ready N.carrier) (hh : A.Holds N.carrier) (hCH : CHIn N.carrier)
    (hX : X ∈ N.carrier) (hR : R ∈ N.carrier) (hs : X ⊆ realsIn N.carrier)
    (hi : HasBijectionIn N.carrier (aleph1In N.carrier) X) :
    ∃ Q, GoodPoset N Q ∧ ∀ H (hH : IsGeneric Q H), A.Holds (N.extend Q hH).carrier ∧
      HasThinSet (N.extend Q hH).carrier X R := by
  let S := isPIdeal hX hR h.upper
  have ht := (S.goodPoset hCH hs).totallyProper
  obtain ⟨T, hT, hc, -, hk⟩ := hr.exists_space hh
  refine ⟨S.poset, S.goodPoset hCH hs, fun _ hH ↦
    ⟨?_, h.hasThinSet_of_generic hX hR hs hi hH⟩⟩
  exact hk.holds ht hH (close_of_pIdeal S hT hc hH (proper_preserves_aleph1 _ _ ht.isProperIn hH))

namespace Run

variable {B : FarRelationRows.Book M} {hr : A.Ready M.carrier}
  {P : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {hG : IsGeneric (full (iteration B hr P)) G} (r : Run B hr P hG)

include r

theorem thinSetPrinciple : ThinSetPrincipleIn (finalModel hG).carrier := by
  obtain ⟨X, hX, hs, e, he, hi⟩ := exists_index M.carrier
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (r.pic.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hXW := ground_subset hG hX
  have hsW := hs.trans (PartitionForcing.realsIn_mono (ground_subset hG))
  have hiW : HasBijectionIn (finalModel hG).carrier (aleph1In (finalModel hG).carrier) X :=
    ⟨e, ground_subset hG he, by rw [h1]; exact hi⟩
  refine ⟨X, hXW, hsW, hiW, fun R hR hsub h ↦ ?_⟩
  obtain ⟨T, hT, ht, h⟩ := h.exists_guess hXW hR hsub
  obtain ⟨α, hα, hl, C, hC, hd, ht'⟩ := exists_trace_at_limit B r.pic r.gch r.small hG hT ht
  have hlim : α ∈ limits M := ZFSet.mem_sep.mpr
    ⟨hα, fun _ h ↦ ⟨_, hl.2.2 _ h, ZFSet.mem_insert _ _⟩⟩
  have h₁ := insert_self_mem_aleph2In hα
  have h₂ := insert_self_mem_aleph2In h₁
  have h₃ := insert_self_mem_aleph2In h₂
  have hw := ((Iteration.keeps_second B hr P hlim).reals_succ hG h₁ h₂).trans
    ((Iteration.keeps_first B hr P hlim).reals_succ hG hα h₁)
  have hle : α ⊆ insert (insert α α) (insert α α) :=
    fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)
  have hm := stage_mono hG hα h₂ hle
  have htrace := trace_later hm hw ht ht'
  have hN := ground_stage hG h₂
  have hXN := hN hX
  have hsN := hs.trans (PartitionForcing.realsIn_mono hN)
  have hiN : HasBijectionIn (stage hG h₂).carrier (aleph1In (stage hG h₂).carrier) X :=
    ⟨e, hN he, by rw [r.one h₂]; exact hi⟩
  obtain ⟨hrN, ha⟩ := h _ (stage_subset hG h₂) (stage_aleph1In_eq hG r.pic h₂)
    hXN hsN hiN C (hm hC) htrace
  have hRN : R ∈ (stage hG h₂).carrier := hrN ▸ relOf_mem (hm hC)
  obtain ⟨Q, hQ, hthin⟩ := exists_thin ha (r.ready h₂) (r.holds h₂) (r.ch h₂) hXN hRN hsN hiN
  have hstep := stage_mono hG h₂ h₃ fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine HasThinSet.mono ?_ (stage_subset hG h₃) (stage_aleph1In_eq hG r.pic h₃) (hstep hXN)
  apply (codedWitness_iff hstep (hm hC) hXN hsN hrN hsub ha.self).mp
  refine thin.makes B hr _ _ hG r.stages r.gch r.small
    (Iteration.chosen_third B hr P hlim) h₂ h₃ (hm hC) ?_ ⟨Q, hQ, fun H hH ↦ ?_⟩
  · rw [sUnion_insert_self (isOrdinal_aleph2In.mem h₁),
      sUnion_insert_self (isOrdinal_aleph2In.mem hα),
      decode_later hG r.stages r.gch r.small hα h₂ hle]
    exact hd
  · exact ⟨(hthin H hH).1, (codedWitness_iff (W := ((stage hG h₂).extend Q hH).carrier)
      (subset_genericExtension _ hH.one_mem) (hm hC) hXN hsN hrN hsub ha.self).mpr
        (hthin H hH).2⟩

end Run

end TopologyByExample.Forcing.Tracked.Boundary
