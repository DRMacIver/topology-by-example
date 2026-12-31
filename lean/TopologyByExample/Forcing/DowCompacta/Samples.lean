/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Blocks
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Finite and countable samples of witnesses

Choose witnesses for each solvable request. For finitely many requests
the relation need not be definable. For countably many, choose in the
model by its well-ordering principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B : ZFSet.{u}}

/-- Keep a witness for each request in an externally finite set, with no surplus points. -/
theorem finite_sample {S : Set ZFSet.{u}} (hs : S.Finite) (hb : B ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ i ∈ S, ∃ b ∈ B, R i b) :
    ∃ C ∈ finSubsetsIn V B, (∀ i ∈ S, ∃ b ∈ C, R i b) ∧ ∀ b ∈ C, ∃ i ∈ S, R i b := by
  induction S, hs using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, empty_mem_finSubsetsIn hb, fun _ h ↦ h.elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | @insert i S _ _ ih =>
    obtain ⟨C, hc, hi, hu⟩ := ih fun j hj ↦ h j (.inr hj)
    obtain ⟨b, hm, hr⟩ := h i (.inl rfl)
    refine ⟨insert b C, insert_mem_finSubsetsIn hb hm hc, ?_, ?_⟩
    · intro j hj
      rcases Set.mem_insert_iff.mp hj with rfl | hj
      · exact ⟨b, ZFSet.mem_insert _ _, hr⟩
      obtain ⟨c, hc, hrc⟩ := hi j hj
      exact ⟨c, ZFSet.mem_insert_of_mem _ hc, hrc⟩
    intro c hc
    rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    · exact ⟨i, .inl rfl, hr⟩
    obtain ⟨j, hj, hrj⟩ := hu c hc
    exact ⟨j, .inr hj, hrj⟩

/-- A countable sample in the model suffices for all solvable requests. -/
theorem sample (hi : I ∈ V) (hc : IsCountableIn V I) (hb : B ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 V R) :
    ∃ C ∈ V, C ⊆ B ∧ IsCountableIn V C ∧
      ∀ i ∈ I, (∃ b ∈ B, R i b) → ∃ b ∈ C, R i b := by
  let J := ZFSet.sep (fun i ↦ ∃ b ∈ B, R i b) I
  have hj : J ∈ V := sep_mem_of_definable (by zfdef [hr]) hi
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hj hb hr
    fun _ h ↦ (ZFSet.mem_sep.mp h).2
  refine ⟨ran f, ran_mem hf, ran_subset_of_isFunc hff,
    isCountableIn_ran hj (isCountableIn_of_subset hj hi ZFSet.sep_subset hc) hf hff, ?_⟩
  intro i hI h
  have hm : i ∈ J := ZFSet.mem_sep.mpr ⟨hI, h⟩
  exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hm⟩, he _ hm⟩

end TopologyByExample.Forcing.DowCompacta
