/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Closure

/-!
# Approximation from one of finitely many pieces

The union of finitely many high tests is still a high test. Consequently approximation from
a finite union implies approximation from at least one piece, with no separation assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H n f I J L b : ZFSet.{u}}

/-- A tuple approximated from a union is approximated from one of its parts. -/
theorem Approx.union (h : Approx V H n f I b) (hs : I ⊆ J ∪ L) :
    Approx V H n f J b ∨ Approx V H n f L b := by
  obtain ⟨ξ, hξ, hw⟩ := h
  by_contra! he
  have hJ : ¬ ApproxAt V H n f J b ξ := fun h ↦ he.1 ⟨ξ, hξ, h⟩
  have hL : ¬ ApproxAt V H n f L b ξ := fun h ↦ he.2 ⟨ξ, hξ, h⟩
  unfold ApproxAt at hJ hL
  push Not at hJ hL
  obtain ⟨D, hD, hd, hJ⟩ := hJ
  obtain ⟨E, hE, he, hL⟩ := hL
  obtain ⟨i, hi, hiξ, hm⟩ := hw _ (union_mem_finSubsetsIn aleph1In_mem hD hE)
    fun d h ↦ (ZFSet.mem_union.mp h).elim (hd d) (he d)
  rcases ZFSet.mem_union.mp (hs hi) with hi | hi
  · exact hJ i hi hiξ fun d hd ↦ hm d (ZFSet.mem_union.mpr (.inl hd))
  exact hL i hi hiξ fun d hd ↦ hm d (ZFSet.mem_union.mpr (.inr hd))

/-- Any finite cover of the indices has one piece which still approximates the tuple. -/
theorem Approx.exists_piece (h : Approx V H n f I b)
    {K : Set ZFSet.{u}} (hk : K.Finite) {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (hc : ∀ i ∈ I, ∃ l ∈ K, T l i) :
    ∃ l ∈ K, Approx V H n f (ZFSet.sep (T l) I) b := by
  induction K, hk using Set.Finite.induction_on generalizing I with
  | empty =>
    obtain ⟨ξ, -, hw⟩ := h
    obtain ⟨i, hi, -⟩ := hw _ (empty_mem_finSubsetsIn aleph1In_mem)
      fun d hd ↦ (ZFSet.notMem_empty d hd).elim
    obtain ⟨l, hl, -⟩ := hc i hi
    exact hl.elim
  | @insert l K _ _ ih =>
    let L := ZFSet.sep (fun i ↦ ¬ T l i) I
    have hs : I ⊆ ZFSet.sep (T l) I ∪ L := by
      intro i hi
      by_cases he : T l i
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hi, he⟩))
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hi, he⟩))
    rcases h.union hs with he | he
    · exact ⟨l, .inl rfl, he⟩
    obtain ⟨m, hm, ha⟩ := ih he fun i hi ↦ by
      obtain ⟨hi, hn⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨m, hm, ht⟩ := hc i hi
      exact ⟨m, hm.resolve_left fun he ↦ hn (he ▸ ht), ht⟩
    refine ⟨m, .inr hm, ha.mono fun _ hi ↦ ?_⟩
    obtain ⟨hi, ht⟩ := ZFSet.mem_sep.mp hi
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hi).1, ht⟩

end TopologyByExample.Forcing.LabelCovers
