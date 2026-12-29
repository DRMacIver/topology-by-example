/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Answers
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Thinning a sequence of sources

Each block in a return request has a source in the corresponding tail.
At a new step use a block later than every previous source index. The new
source indices then increase strictly while the chosen block indices still
tend to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H f a s r : ZFSet.{u}}

/-- A strictly increasing selection from the given sequence, whose lifts
contain arbitrarily late blocks. -/
theorem Witness.thin (h : Witness V H (focus (returnRequest V H a f s) s) r)
    (hh : H ∈ V) (ha : a ∈ V) (hf : f ∈ V) :
    ∃ p ∈ funsIn V ZFSet.omega ZFSet.omega,
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ∈ j → apply p i ∈ apply p j) ∧
      ∀ i ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, i ⊆ n ∧
        block r n ⊆ lift H a (apply f (apply p i)) := by
  let P := fun i G m ↦ (∀ j ∈ i, apply G j ∈ m) ∧ ∃ n ∈ ZFSet.omega,
    i ⊆ n ∧ block r n ⊆ lift H a (apply f m)
  have hr := h.mem
  have hd : Definable3 V P := by unfold P; zfdef
  have he : ∀ i ∈ ZFSet.omega, ∀ G ∈ V, ZFSet.IsFunc i ZFSet.omega G →
      (∀ j ∈ i, P j (restrict G j) (apply G j)) → ∃ m ∈ ZFSet.omega, P i G m := by
    intro i hi G _ hg _
    have ht := late_fin (p := fun j n ↦ apply G j ∈ n) (omega_fin hi)
      (fun j hj ↦ late_mem (apply_mem_codomain hg hj))
    obtain ⟨n, hn, hl, hl'⟩ := ((late_subset hi).and ht).exists
    obtain ⟨j, hj, hj'⟩ := h.family hh ha hn (tail_mem hf (trans omega_mem hn))
    obtain ⟨_, m, hm, hnm, rfl⟩ := mem_tail.mp hj
    exact ⟨_, hm, fun j hj ↦ (isOrdinal_omega.mem hm).subset_of_mem hnm (hl' j hj),
      _, hn, hl, hj'⟩
  obtain ⟨p, hp, ht⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega omega_mem
    ZFSet.omega_zero hd he
  refine ⟨_, hp, ?_, fun i hi ↦ (ht _ hi).2⟩
  intro i hi j hj hij
  have hf' := ((mem_funsIn omega_mem omega_mem).mp hp).2
  have hi' : i ∈ dom p := by rw [dom_eq_of_isFunc hf']; exact hi
  have hl := (ht _ hj).1 i hij
  rwa [apply_restrict (isFunction_of_isFunc hf') hi' hij] at hl

end TopologyByExample.Forcing.SplittingLimit.Build
