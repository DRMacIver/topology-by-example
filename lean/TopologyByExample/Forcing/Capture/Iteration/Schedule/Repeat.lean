/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Size
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Cofinal repetitions in the second uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- Every vertical slice of an injection into the second uncountable ordinal is
unbounded if the second factor is that ordinal. -/
theorem late_index (hA : A ∈ V) (he : e ∈ V)
    (hin : IsInjection (ZFSet.prod A (aleph2In V)) (aleph2In V) e)
    (ha : a ∈ A) (hi : i ∈ aleph2In V) :
    ∃ k ∈ aleph2In V, i ⊆ apply e (ZFSet.pair a k) := by
  by_contra! h
  have hi' := trans aleph2In_mem hi
  have ha' := trans hA ha
  have hd : Definable2 V (fun k j ↦ j = apply e (ZFSet.pair a k)) := by
    zfdef [apply_def (V := V), apply_internal (V := V)]
  obtain ⟨d, hd, hf, hu⟩ := exists_selector_of_definable aleph2In_mem hi' hd fun k hk ↦ by
    have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    exact ⟨_, ((isOrdinal_aleph2In.mem hj).mem_or_subset
      (isOrdinal_aleph2In.mem hi)).resolve_right (h k hk), rfl⟩
  apply not_hasInjectionIn_aleph2In_aleph1In (M := V)
  refine hasInjectionIn_trans aleph2In_mem hi' aleph1In_mem ⟨d, hd, isInjection_of_apply_inj hf ?_⟩
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)
  intro k hk l hl heq
  rw [hu k hk, hu l hl] at heq
  exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
    (ZFSet.pair_mem_prod.mpr ⟨ha, hl⟩) heq)).2

/-- A timetable hitting every element cofinally, with no constraint at unused indices. -/
theorem repetitions (hA : A ∈ V) (hsize : HasInjectionIn V A (aleph2In V)) :
    ∃ b ∈ V, ∀ a ∈ A, ∀ i ∈ aleph2In V, ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a := by
  have h₂ := aleph2In_mem (M := V)
  obtain ⟨e, he, hin⟩ := size_product 2 hA h₂ hsize
    (hasInjectionIn_of_subset h₂ fun _ h ↦ h)
  let R (j a : ZFSet.{u}) := ∃ k ∈ aleph2In V, apply e (ZFSet.pair a k) = j
  have hd : Definable2 V R := by unfold R; zfdef [apply_def (V := V), apply_internal (V := V)]
  let b := ZFSet.pairSep R (aleph2In V) A
  have hb : IsFunction b := by
    constructor
    · intro z hz
      obtain ⟨j, _, a, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨j, a, rfl⟩
    intro j a c ha hc
    obtain ⟨-, ha, k, hk, h₁⟩ := pair_mem_pairSep.mp ha
    obtain ⟨-, hc, l, hl, h₂⟩ := pair_mem_pairSep.mp hc
    exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hc, hl⟩) (h₁.trans h₂.symm))).1
  refine ⟨b, pairSep_mem hd h₂ hA, fun a ha i hi ↦ ?_⟩
  obtain ⟨k, hk, hij⟩ := late_index hA he hin ha hi
  have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
  exact ⟨_, hj, hij, apply_eq_of_mem hb (pair_mem_pairSep.mpr
    ⟨hj, ha, k, hk, rfl⟩)⟩

end Plan

end TopologyByExample.Forcing.CaptureIteration
