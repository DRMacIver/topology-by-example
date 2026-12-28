/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Schedule
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Spec

/-!
# Every stage of the actual iteration has an answer

Induction on the stage bounds the names in each earlier coordinate by
the corresponding level of the recursion, including Mathias coordinates.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open ProperIteration

variable {M : CTM.{u}} {Φ Ψ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  {D : Presentation Φ} {E : Presentation Ψ} {α P L y : ZFSet.{u}}

open StageReflection

/-- The combined countable support iteration. -/
abbrev Plan.schedule (d : Plan M D E) := StageReflection.schedule d.iter d.iter

/-- A field of the actual schedule lies in one of the two named pools. -/
theorem Plan.pool (d : Plan M D E) {B σ τ T : ZFSet.{u}}
    (h : ZFSet.pair (request α P L) (ZFSet.pair (record B σ τ) T) ∈ d.graph)
    (heq : T = (mathiasIterSpec M).stageB α P L) :
    d.schedule.stageB α P L = B ∨ d.schedule.stageB α P L = T := by
  have hh : d.iter.stageB α P L = B := Plan.hit h
  by_cases he : α ∈ evens (aleph2In M.carrier)
  · by_cases hl : α ∈ limits (aleph2In M.carrier)
    · simp only [Plan.schedule, StageReflection.schedule, alternate, limitMix, mix,
        ite_eq_left he, ite_eq_left hl]
      exact .inl hh
    simp only [Plan.schedule, StageReflection.schedule, alternate, limitMix, mix,
      ite_eq_left he, ite_eq_right hl]
    exact .inr heq.symm
  simp only [Plan.schedule, StageReflection.schedule, alternate, mix, ite_eq_right he]
  exact .inl hh

/-- The request at each stage is answered, and all its allowed names are bounded. -/
theorem Plan.answered (d : Plan M D E) (ha : α ∈ aleph2In M.carrier) :
    request α (csIterP M d.schedule α) (csIterLe M d.schedule α) ∈ dom d.graph ∧
    d.schedule.stageB α (csIterP M d.schedule α) (csIterLe M d.schedule α) ⊆
      level (aleph2In M.carrier) (def_reply M D E) α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    have ham := trans aleph2In_mem ha
    let A := csIterPoset M d.schedule (ZFSet.mem_insert_of_mem _ ha)
    have hb : ∀ p ∈ A.P, ∀ z ∈ p, ∃ i ∈ α,
        ∃ t ∈ level (aleph2In M.carrier) (def_reply M D E) i, z = ZFSet.pair i t := by
      intro p hp z hz
      obtain ⟨_, hf, hs, _, hu⟩ := (mem_csIterP_raw d.schedule ham).mp hp
      obtain ⟨i, t, rfl⟩ := hf.1 z hz
      have hd := mem_dom.mpr ⟨t, hz⟩
      have hi := hs hd
      have ht := (hu i hd).1
      rw [apply_eq_of_mem hf hz] at ht
      exact ⟨i, hi, t, (ih i hi (isOrdinal_aleph2In.isTransitive _ ha hi)).2 ht, rfl⟩
    have hx := input_of_bounded aleph2In_mem (def_reply M D E) ha A.P_mem A.le_mem
      A.le_subset hb isOrdinal_aleph2In
    have hd := d.domain _ (inputs_mono aleph2In_mem _ ha isOrdinal_aleph2In hx)
      (can_reply D E ham A rfl)
    refine ⟨hd, ?_⟩
    obtain ⟨_, hy⟩ := mem_dom.mp hd
    obtain ⟨B, _, σ, _, τ, _, rfl, _⟩ := d.read hy
    have ht := level_trans (aleph2In M.carrier) (def_reply M D E) α
    obtain ⟨hr, hm⟩ := pair_parts ht (d.bounded aleph2In_mem ha hx hy)
    change d.schedule.stageB α A.P A.le ⊆ _
    rcases d.pool hy rfl with he | he
    · rw [he]
      exact ht _ (pair_parts ht hr).1
    rw [he]
    exact ht _ hm

/-- A uniform ground set suffices at all stages. -/
theorem Plan.allPic (d : Plan M D E)
    (hi : ∀ N Q, Φ N Q → Guard N Q) (hx : ∀ N Q, Ψ N Q → Guard N Q) :
    AllPicOn d.schedule (tc d.graph).rank.toZFSet :=
  allPic_schedule (rank_toZFSet_mem (tc_mem d.mem)) (d.supplies_pic hi hx) (d.supplies_pic hi hx)

end TopologyByExample.Forcing.StageChoice
