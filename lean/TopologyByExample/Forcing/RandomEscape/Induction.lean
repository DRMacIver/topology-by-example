/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Limit
import TopologyByExample.Forcing.RandomEscape.Late

/-!
# Meeting invariant predense relations

A relation invariant under the column changes has arbitrarily late
answers preceded by a sufficiently long string of zeros, densely in
each initial segment of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}} {I α : ZFSet.{u}}

/-- At each initial segment, every invariant predense relation can be met
at arbitrarily late inputs while setting the required initial bits. -/
theorem hits (h : Bits b I) (hd : Separated d) (ha : Stage M α) : EscapeAt b I d α := by
  revert ha
  refine ZFSet.mem_wf.induction (C := fun α ↦ Stage M α → EscapeAt b I d α) α
    fun α ih ha ↦ ?_
  by_cases hne : α = ∅
  · subst α
    intro U _ hp _ p hpp N hn
    obtain ⟨k, hk, r, hr, hrU, q, hq, hqp, hqr⟩ := hp N hn p hpp
    exact ⟨N, hn, fun _ h ↦ h, k, hk, r, hr, hrU, q, hq, hqp, hqr,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact hits_limit h ha hne hl (fun β hβ ↦ ih β hβ (ha.earlier hβ))
  push Not at hl
  obtain ⟨β, hβ, hn⟩ := hl
  have he : insert β β = α := by
    rcases (ZFSet.isOrdinal_succ (ha.ord.mem hβ)).mem_trichotomous ha.ord with he | he | he
    · exact (hn he).elim
    · exact he
    rcases ZFSet.mem_insert_iff.mp he with rfl | he
    · exact (ZFSet.mem_irrefl _ hβ).elim
    exact (ZFSet.mem_irrefl _ (ha.ord.isTransitive _ hβ he)).elim
  subst α
  exact fun _ ↦ hits_next (ha.sub hβ) hd (ih β hβ (ha.earlier hβ))

end TopologyByExample.Forcing.RandomEscape
