/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Meeting
public import TopologyByExample.Forcing.SplittingTrees.Branch
public import TopologyByExample.Forcing.SplittingTrees.Preserving

/-!
# Iterating forcing with measured trees

Measured trees split, so their generic branch gives an untied real. Finite
meetings provide bounding, preservation of Souslin trees and preservation of
rows, as well as properness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.FilterMiller
open Forcing.ProperIteration Forcing.PartitionForcing.Different Forcing.RowHitting
open TrivialGluing (Catching)

variable {M W : CTM.{u}}

/-- A condition determines a splitting tree, with all cones available. -/
theorem presents_measured (h : M.carrier ⊆ W.carrier) :
    SplittingTrees.Presents (measured h) tree where
  splits _ hp := ((mem_measured h).mp hp).2.isSplitting
  mono _ _ hl := ((measured_le h).mp hl).2.2
  above _ hp _ hw := by
    obtain ⟨hq, he⟩ := tree_cone hp hw
    exact ⟨_, hq, he.subset⟩
  coded := by
    have ha : UAr W.carrier fun G _ n ↦ (∀ j, j ∉ G) ∨ Positive G (SplittingTrees.str n) := by
      unfold Positive Has
      uarith [SplittingTrees.primrec_str]
    obtain ⟨R, hR, e⟩ := ha
    refine ⟨fun c t ↦ R c c t, by zfdef [hR], fun c hc t ↦ ?_⟩
    obtain ⟨hV, hc⟩ := (mem_measured h).mp hc
    have hg : nums c ∈ reals W.carrier := show natSet.{u} (nums c) ∈ W.carrier from
      (natSet_nums hc.1).symm ▸ hV
    have h1 := e _ _ hg hg (SplittingTrees.num t)
    rw [natSet_nums hc.1] at h1
    refine h1.trans (Iff.trans ?_ (mem_supp_massOf hc.2).symm)
    simp [SplittingTrees.str_num, Set.eq_empty_iff_forall_notMem]

theorem isProperIn_measured {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V) :
    IsProperIn V (measured hV) := (measured_finitelyMeeting hV).reflecting.isProper

theorem supplies_measured_isPicIn : Supplies (measuredSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_measured h (isProperIn_measured h)

theorem supplies_measured_givesBounding : Supplies (measuredSpec M) GivesBounding :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸
    fun _ hH ↦ (measured_finitelyMeeting h).reflecting.bounding hH

theorem supplies_measured_rowPreserving :
    Supplies (measuredSpec M) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸
    SplittingTrees.rowPreserving_of_meeting (measured_finitelyMeeting h).meeting

theorem supplies_measured_preservesSouslin : Supplies (measuredSpec M) PreservesSouslin :=
  supplies_measured.mono fun W _ ⟨h, he⟩ ↦ he ▸
    fun _ hH _ hT hTS ↦ (measured_finitelyMeeting h).souslin W hT hTS hH

theorem supplies_measured_catching : Supplies (measuredSpec M) Catching :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸
    let ⟨_, _, hu, _⟩ := (presents_measured h).branch
    hu.catching (measured_finitelyMeeting h).meeting

theorem supplies_measured_addsReal : Supplies (measuredSpec M) AddsReal :=
  supplies_measured.mono fun _ _ ⟨h, he⟩ ↦ he ▸ (presents_measured h).addsReal

end TopologyByExample.MeasuredTrees
