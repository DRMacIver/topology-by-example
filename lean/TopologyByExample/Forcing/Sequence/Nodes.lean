/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Sequence.Binary

/-!
# Nodes of the trees of finite sequences

A sequence with one more term determines its last term. The sequences of length one are finite
sequences, and a finite binary sequence is a function on a natural number whose restrictions are
finite binary sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {i k m r s t : ZFSet.{u}}

/-- Equal extensions by one term extend sequences of the same length by the same term. -/
theorem dom_eq_and_eq_of_snoc_eq (h : snoc t k = snoc r i) : dom t = dom r ∧ k = i := by
  have h₁ : ZFSet.pair (dom t) k ∈ snoc r i := h ▸ mem_snoc.mpr (.inl rfl)
  have h₂ : ZFSet.pair (dom r) i ∈ snoc t k := h.symm ▸ mem_snoc.mpr (.inl rfl)
  rcases mem_snoc.mp h₁ with h₁ | h₁
  · exact ZFSet.pair_inj.mp h₁
  rcases mem_snoc.mp h₂ with h₂ | h₂
  · exact ZFSet.pair_inj.mp h₂.symm
  exact (ZFSet.mem_asymm (mem_dom.mpr ⟨_, h₁⟩) (mem_dom.mpr ⟨_, h₂⟩)).elim

/-- A sequence with one entry is a finite sequence. -/
theorem singleton_mem_finSeqs (hi : i ∈ ZFSet.omega) :
    ({ZFSet.pair ∅ i} : ZFSet.{u}) ∈ finSeqs ZFSet.omega := by
  have h := snoc_mem_finSeqs empty_mem_finSeqs_omega hi
  rwa [show snoc ∅ i = {ZFSet.pair ∅ i} from ZFSet.ext fun x ↦ by simp [mem_snoc, dom_empty]] at h

/-- A finite binary sequence is a function on a natural number. -/
theorem exists_isFunc_of_mem_rndBinSeqs (hs : s ∈ rndBinSeqs.{u}) :
    ∃ n : ℕ, dom s = zfNat n ∧ ZFSet.IsFunc (zfNat n) (zfNat 2) s := by
  obtain ⟨n, hn⟩ := BinarySequence.seq_dom hs
  exact ⟨n, hn, hn ▸ BinarySequence.seq_isFunc hs⟩

/-- An initial segment of a finite binary sequence is a finite binary sequence. -/
theorem restrict_mem_rndBinSeqs (hs : s ∈ rndBinSeqs.{u}) (hm : m ∈ ZFSet.omega)
    (h : m ⊆ dom s) : restrict s m ∈ rndBinSeqs := rndBinSeqs_isPrunedTree.1.2 s hs m hm h

end TopologyByExample.Forcing
