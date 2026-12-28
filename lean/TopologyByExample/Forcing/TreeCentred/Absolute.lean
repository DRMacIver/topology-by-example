/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.CentredOrder
public import TopologyByExample.Forcing.TreeCentred.Tail
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Keeping free set forcing unchanged in an extension

If a tree still has only countable chains and the extension adds no new
countable sets of ordinals, the promises in its free set forcing are
unchanged. Each bounded set in a subrelation of the tree is itself a chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FreePoset CoherentTree

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {D O R S : ZFSet.{u}}

/-- Keeping all bounded sets countable suffices to keep the family of promises. -/
theorem FreePoset.Thin.over (ht : Thin V S) (hs : V ⊆ W) (he : aleph1In W = aleph1In V)
    (hc : ∀ A ∈ W, IsCountableIn W A → A ⊆ aleph1In V → A ∈ V)
    (hb : ∀ A ∈ W, A ⊆ aleph1In W → BoundedSetIn W (aleph1In W) S A → IsCountableIn W A) :
    Thin W S ∧ promises W S = promises V S := by
  have ho := aleph1In_mem (M := V)
  have hw : Thin W S := by
    refine ⟨hs ht.mem, he.symm ▸ ht.sub, hb, fun c hm hf ↦ ?_⟩
    rw [he] at hf ⊢
    obtain ⟨hco, hcf⟩ := (finitePartIn_iff hm).mp hf
    have hcv := mem_of_mem_finSubsetsIn ho (mem_finSubsetsIn_of_finite ho hcf hco)
    exact ht.above c hcv ((finitePartIn_iff hcv).mpr ⟨hco, hcf⟩)
  have eq : boundedSets W S = boundedSets V S := by
    ext A
    constructor
    · intro ha
      obtain ⟨hA, hAO, h⟩ := mem_boundedSets.mp ha
      have hv := hc _ hA (hb _ hA hAO (ZFSet.mem_sep.mp ha).2) (he ▸ hAO)
      rw [he] at hAO h
      exact mem_boundedSets.mpr ⟨hv, hAO, fun c hm ↦ h c (hs hm)⟩
    intro ha
    obtain ⟨hA, hAO, h⟩ := mem_boundedSets.mp ha
    rw [mem_boundedSets, he]
    exact ⟨hs hA, hAO, fun c _ hca hf ↦
      h c (mem_of_mem_finSubsetsIn hA (mem_finSubsetsIn_of_finite hA hf hca)) hca hf⟩
  exact ⟨hw, by rw [promises, promises, eq, finSubsetsIn_eq_of_subset hs (boundedSets_mem ht.mem)]⟩

namespace PnRows

omit [TransitiveModel V] [TransitiveModel W] in
theorem IsCentredOrder.mono (h : IsCentredOrder V O R) (hs : V ⊆ W) :
    IsCentredOrder W O R :=
  { h with colours := let ⟨E, he, hc⟩ := h.colours; ⟨E, hs he, hc⟩ }

/-- The same presentation of the order works in the larger model. -/
theorem FreeTail.over (h : FreeTail V R D) (hs : V ⊆ W) (he : aleph1In W = aleph1In V)
    (hc : ∀ A ∈ W, IsCountableIn W A → A ⊆ aleph1In V → A ∈ V)
    (hd : IndexTree W (aleph1In W) D) : FreeTail W R D := by
  obtain ⟨S, hS, hn, hsd, ht, ha, e, hE, hcopy⟩ := h
  obtain ⟨hw, hwp⟩ := ht.over hs he hc fun A hm hAO hb ↦
    hd.countable_bounded hm hAO fun c hcm hf ↦ by
      obtain ⟨β, hβ, hb⟩ := hb c hcm hf
      exact ⟨β, hβ, fun i hi ↦ (hb i hi).imp_right (fun h ↦ hsd h)⟩
  have hwf : freeParts W S = freeParts V S := by
    unfold freeParts
    rw [he, finSubsetsIn_eq_of_subset hs aleph1In_mem]
  exact ⟨S, hs hS, hn, hsd, hw, he.symm ▸ ha, e, hs hE, by rwa [hwf, hwp, he]⟩

assert_standard_axioms FreeTail.over

end PnRows

end TopologyByExample.Forcing
