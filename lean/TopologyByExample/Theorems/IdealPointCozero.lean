/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointExceptions
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroMore

/-!
# Countable sets in a cozero-complemented almost discrete space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

open CozeroMore in
/-- On an uncountable Lindelöf almost discrete space, cozero complementation
forces all countable sets to be closed. -/
theorem AlmostDiscreteSpace.countableClosed {X : Type*} [TopologicalSpace X]
    [AlmostDiscreteSpace X] [T1Space X] [LindelofSpace X] [CozeroComplementedSpace X]
    (h : ¬ Countable X) : CountableSetsClosed X := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  constructor
  intro A ha
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  have he : x = p := by
    by_contra hd
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp hx {x} (hi x hd) rfl
    exact hn hy
  subst x
  have hu := isolated ha (fun y hy ↦ hi y (fun e ↦ hn (e ▸ hy)))
  obtain ⟨V, hv, hd, ht⟩ := CozeroComplementedSpace.out _ hu
  have hm : p ∉ A ∪ V := not_or.mpr ⟨hn, miss hd hv hx⟩
  obtain ⟨S, hs, hcl, he⟩ := closed_cover (CozeroMore.union hu hv)
  have hc : (A ∪ V).Countable := by
    rw [← he] at hm ⊢
    exact hs.sUnion fun s h' ↦ countable_away hi (hcl s h')
      (fun hp ↦ hm (mem_sUnion_of_mem hp h'))
  apply h
  apply countable_univ_iff.mp
  refine (hc.insert p).mono fun y _ ↦ ?_
  by_cases e : y = p
  · exact .inl e
  obtain ⟨z, rfl, hz⟩ := mem_closure_iff.mp (ht y) {y} (hi y e) rfl
  exact .inr hz

end TopologyByExample
