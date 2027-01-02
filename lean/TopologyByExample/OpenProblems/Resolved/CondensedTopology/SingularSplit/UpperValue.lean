/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.UpperCode
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Decode

/-!
# Singleton tests through the promise decoder

An inclusion with no excluded points has no names to evaluate.
Its code works for every interpretation of the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper

open Forcing Forcing.TransitiveModel

/-- The concrete decoding relation realizes each singleton code. -/
theorem value {V : Set ZFSet.{u}} [TransitiveModel V] {L i z T Y : ZFSet.{u}}
    (d g : ZFSet.{u}) (hl : L ∈ V) (ht : T ∈ V) (hf : ZFSet.IsFunc L Y T)
    (hi : i ∈ L) (hz : z ∈ ZFSet.prod ZFSet.omega rndBinSeqs) :
    Decode.Value V d L g T (code d i z) (entry i z) := by
  have hm := singleton_mem (trans (prod_mem (M := V) omega_mem rndBinSeqs_mem) hz)
  have hx := pair_mem hm (empty_mem V)
  have he : Decode.Item V d L g (ZFSet.pair (Atoms.label d i) (ZFSet.pair {z} ∅))
      (ZFSet.pair i (ZFSet.pair {z} ∅)) :=
    ⟨i, hi, _, hx, _, hx, rfl, rfl, _, hm, _, empty_mem V, _, empty_mem V, rfl, rfl,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  refine Or.inl ⟨⟨?_, ?_⟩, (Factor.legal_iff hl ht hf).2 (entry_mem hl ht hf hi hz)⟩
  · intro x hx
    obtain rfl := ZFSet.mem_singleton.1 hx
    exact ⟨_, ZFSet.mem_singleton.2 rfl, he⟩
  intro y hy
  obtain rfl := ZFSet.mem_singleton.1 hy
  exact ⟨_, ZFSet.mem_singleton.2 rfl, he⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Upper
