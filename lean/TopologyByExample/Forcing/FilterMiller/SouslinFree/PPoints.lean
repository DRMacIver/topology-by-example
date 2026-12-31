/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.CH
public import TopologyByExample.Forcing.PPoint.Iteration
public import TopologyByExample.Forcing.ProperModels.Assembly

/-!
# P-points along alternating iterations

Let all iterands of a countable support iteration be proper, and let each of them preserve all
P-points of the model over which it is used. Then the iteration preserves the P-points of the
ground model. Totally proper posets preserve P-points, since they add no sets of natural numbers.
So an iterand with these properties can be alternated with the poset which destroys all Souslin
trees, and over a model of the continuum hypothesis the last model has a reaping family of size at
most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PPointLimit RowHitting

/-- Totally proper posets preserve P-points. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.TotallyProper.preservesPPoints {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (h : TotallyProper N.carrier Q) : PreservesPPoints N Q := by
  intro U hu H hH
  refine generates_of_decisions hu (fun D E hDE r hr ↦ ?_) hH
  obtain ⟨S, hS, hs⟩ := h.exists_settles hDE.yes.mem hr
  have hSm : S ∈ N.carrier := trans Q.P_mem hS.mem_left
  have hD := hDE.yes.mem
  let A := ZFSet.sep (fun i ↦ ZFSet.pair S i ∈ D) ZFSet.omega
  have hA : A ∈ N.carrier := sep_mem_of_definable
    (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N.carrier) [S, D]
      (by simp [hSm, hD])).of_iff fun _ _ ↦ Iff.rfl) omega_mem
  refine ⟨S, hS, ?_⟩
  rcases hu.dichotomy hA ZFSet.sep_subset with h | h
  · exact ⟨_, h, .inl fun i hi v hv ↦
      ⟨v, .refl hv.mem_left, hDE.yes.mono hv (ZFSet.mem_sep.mp hi).2⟩⟩
  · refine ⟨_, h, .inr fun i hi v hv ↦ ?_⟩
    obtain ⟨hi, hn⟩ := ZFSet.mem_sdiff.mp hi
    obtain ⟨w, hw, h' | h'⟩ := hDE.dense hv.mem_left hi
    · rcases hs i hi with ⟨a, -, hSa, ha⟩ | h
      · exact (hn (ZFSet.mem_sep.mpr ⟨hi, hDE.yes.mono hSa ha⟩)).elim
      · exact (h w hw.mem_left (hw.trans hv) h').elim
    · exact ⟨w, hw, h'⟩

variable {M : CTM.{u}}

/-- A proper iteration preserving P-points over a ground model of CH has a small reaping family. -/
theorem csIter_millerReaping {κ : ZFSet.{u}} {S : CSIterSpec M κ}
    (hCH : CHIn M.carrier) (hprop : CSIterAllProper M S) (hS : Supplies S PreservesPPoints)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
  exact hu.reaping hCH (csIter_isProper _ hprop) hG (csIter_generates hprop hS.stage hu _ _ G hG)

variable {A : CSIterSpec M (aleph2In M.carrier)}

/-- If the given iterand preserves P-points, then over a model of the continuum hypothesis the
alternating iteration has a reaping family of size at most `ℵ₁`. -/
theorem souslinFree_reaping (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAp : Supplies A PreservesPPoints)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MillerReapingIn (M.extend _ hG).carrier :=
  csIter_millerReaping hCH (allPic_souslinFree hA).proper
    (supplies_mix (evens_mem A.κ_mem) hAp ((supplies_treePoset_totallyProper _ _).mono
      fun _ _ h ↦ h.preservesPPoints)) hG

end TopologyByExample.Forcing.ProperIteration
