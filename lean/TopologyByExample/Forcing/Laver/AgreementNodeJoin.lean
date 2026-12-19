/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Subtrees of a join of Laver conditions

A join along immediate successors retains no extra successors.
Above each retained successor, the joined tree is contained in the
originally chosen condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T t I F : ZFSet.{u}}

/-- Every immediate successor retained by the join was selected, and
its whole subtree in the join lies in its selected condition. -/
theorem subtree_join (ht : t ∈ finSeqs ZFSet.omega)
    (hI : ∀ u ∈ I, ∃ k ∈ ZFSet.omega, u = snoc t k)
    (hf : ZFSet.IsFunc I (laverP M) F)
    (hw : ∀ u ∈ I, (laverPoset M).Le (apply F u) T ∧ IsLaverStem (apply F u) u)
    {k : ZFSet.{u}} (hk : snoc t k ∈ ZFSet.sUnion (ran F)) :
    snoc t k ∈ I ∧ laverSubtree (ZFSet.sUnion (ran F)) (snoc t k) ⊆ apply F (snoc t k) := by
  have hmem (v) (hv : v ∈ ZFSet.sUnion (ran F)) :
      ∃ u ∈ I, v ∈ apply F u := by
    obtain ⟨V, hV, hv⟩ := ZFSet.mem_sUnion.mp hv
    obtain ⟨u, hu⟩ := mem_ran.mp hV
    exact ⟨u, (ZFSet.pair_mem_prod.mp (hf.1 hu)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hf) hu).symm ▸ hv⟩
  have htree (u) (hu : u ∈ I) := (laverPoset_le_iff.mp (hw u hu).1).1
  have hchild (v) (hv : v ∈ ZFSet.sUnion (ran F)) (hkv : snoc t k ⊆ v) :
      snoc t k ∈ I ∧ v ∈ apply F (snoc t k) := by
    obtain ⟨u, hu, hv⟩ := hmem v hv
    obtain ⟨i, hi, rfl⟩ := hI _ hu
    have ha : ZFSet.pair (dom t) k ∈ v := hkv (mem_snoc.mpr (.inl rfl))
    have he : k = i := by
      rcases (hw _ hu).2.2.1 v hv with h | h
      · exact (finSeqs_isFunction (snoc_mem_finSeqs ht hi)).2 (dom t) k i
          (h ha) (mem_snoc.mpr (.inl rfl))
      exact (finSeqs_isFunction ((htree _ hu).2.1 hv)).2 (dom t) k i ha
        (h (mem_snoc.mpr (.inl rfl)))
    exact he.symm ▸ And.intro hu hv
  obtain ⟨hi, hm⟩ := hchild _ hk (fun _ h ↦ h)
  refine ⟨hi, fun v hv ↦ ?_⟩
  obtain ⟨hv, h | h⟩ := ZFSet.mem_sep.mp hv
  · obtain ⟨u, hu, hvu⟩ := hmem v hv
    exact (htree _ hi).prefix_mem hm ((htree _ hu).2.1 hvu) h
  exact (hchild _ hv h).2

end TopologyByExample.Forcing.AgreementNode
