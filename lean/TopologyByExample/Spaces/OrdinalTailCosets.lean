/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCompletion
public import TopologyByExample.Spaces.OrdinalTailCofinality

/-!
# An index-two subgroup and its density criterion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem cosets (y : Ambient I) :
    ∃ x : Space I, incl I x = y ∨ (incl I x) * last I = y := by
  suffices ex : ∃ x : Space I, x.val = y.val ∨ x.val ∆ {⊤} = y.val by
    obtain ⟨x, h⟩ := ex
    exact ⟨x, h.imp (fun hx ↦ Row.ext hx) (fun hx ↦ Row.ext hx)⟩
  obtain ⟨L, he⟩ := y.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact ⟨1, Or.inl rfl⟩
  | cons t L ih =>
    obtain ⟨x, hx⟩ := ih
    rw [ThinBranch.add]
    rcases t.mem with ht | ⟨a, ha⟩
    · rw [ht, symmDiff_comm]
      rcases hx with h | h
      · exact ⟨x, Or.inr (by rw [h])⟩
      exact ⟨x, Or.inl (by rw [← h, symmDiff_assoc, symmDiff_self, symmDiff_bot])⟩
    rw [← ha]
    refine ⟨point a * x, ?_⟩
    change tail a ∆ x.val = _ ∨ (tail a ∆ x.val) ∆ {⊤} = _
    rcases hx with h | h
    · exact Or.inl (by rw [h])
    exact Or.inr (by rw [symmDiff_assoc, h])

theorem dense_incl (h : ¬Short I) : DenseRange (incl I) := by
  intro y
  rw [mem_closure_iff]
  intro U ho hy
  obtain ⟨x, rfl | rfl⟩ := cosets y
  · exact ⟨_, hy, mem_range_self x⟩
  obtain ⟨K, hk, hs⟩ := RankedP.isOpen_iff.mp ho _ hy
  obtain ⟨b, hb⟩ := above_countable h (hk.preimage WithTop.coe_injective)
  refine ⟨_, hs ?_, mem_range_self (x * point b)⟩
  change Agree (x.val ∆ tail b) (x.val ∆ {⊤}) K
  intro i hi
  cases i with
  | top => simp [mem_symmDiff, top_mem_tail]
  | coe t => simp [mem_symmDiff, mem_tail, (hb t hi).not_ge]

end TopologyByExample.OrdinalTail
