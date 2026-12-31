/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Limit
import TopologyByExample.Forcing.SplittingLimit.Build.DefState
import TopologyByExample.Forcing.SplittingLimit.Build.DefTasks
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Construction of the chain by choice recursion

Use the definable requirements on the next state, including agreement with
all earlier stages. The proof works with an arbitrary table of guesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- At index a, carry out the tasks prescribed there and agree with the history. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (T g a L S : ZFSet.{u}) : Prop :=
  State V (insert a a) S ∧ Done V a (apply T a) (apply g a) S ∧
    ∀ b ∈ a, Continues (insert b b) (apply L b) S

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g k L : ZFSet.{u}}

private theorem definable_step (ht : T ∈ V) (hg : g ∈ V) : Definable3 V (Step V T g) := by
  refine DefinablePred.and ?_ (DefinablePred.and ((definable_done ht hg).app
    (.var 0) (.var 2)) ?_)
  · zfdef [definable_state]
  zfdef [definable_continues]

private theorem chain_of_steps (hk : k ∈ V) (ho : k.IsOrdinal) (hl : L ∈ V)
    (hf : ZFSet.IsFunc k (states V) L)
    (hs : ∀ a ∈ k, Step V T g a (restrict L a) (apply L a)) : Chain V k L := by
  refine ⟨hk, ho, hl, fun a ha ↦ (hs a ha).1, ?_⟩
  intro b hb a ha
  have hm : a ∈ dom L := by rw [dom_eq_of_isFunc hf]; exact ho.subset_of_mem hb ha
  have hh := (hs b hb).2.2 a ha
  rwa [apply_restrict (isFunction_of_isFunc hf) hm ha] at hh

/-- A chain with the required splitting, listing and activation tasks at every index. -/
theorem exists_chain (ht : T ∈ V) (hg : g ∈ V) :
    ∃ L, Chain V (aleph1In V) L ∧ ∀ a ∈ aleph1In V, Done V a (apply T a) (apply g a)
      (apply L a) := by
  have hm := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have he : ∀ a ∈ aleph1In V, ∀ L ∈ V, ZFSet.IsFunc a (states V) L →
      (∀ b ∈ a, Step V T g b (restrict L b) (apply L b)) →
        ∃ S ∈ states V, Step V T g a L S := by
    intro a ha L hl hf hs
    have ha' := trans hm ha
    have hc := chain_of_steps ha' (ho.mem ha) hl hf hs
    obtain ⟨S, hS, hp⟩ := hc.continue_all ha
    obtain ⟨S', hS', hi, hd⟩ := hS.step (apply_mem ht ha') (apply_mem hg ha')
    refine ⟨_, hS'.bounded, hS', hd, fun b hb ↦ ?_⟩
    have hle := successor_le hb hc.ord
    exact (hp b hb).trans hi hle (up_to_mono (hc.frame hb).ord hc.ord hle)
  have hd : (∅ : ZFSet.{u}) ∈ states V := ZFSet.mem_insert _ _
  obtain ⟨L, hL, hs⟩ := exists_ord_seq_of_step hm ho states_mem hd (definable_step ht hg) he
  obtain ⟨hl, hf⟩ := (mem_funsIn hm states_mem).mp hL
  exact ⟨L, chain_of_steps hm ho hl hf hs, fun a ha ↦ (hs a ha).2.1⟩

end TopologyByExample.Forcing.SplittingLimit.Build
