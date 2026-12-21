/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan

/-!
# Closed sets in the paired fan

The endpoints form an uncountable closed discrete set that contains every
closed discrete set. In an irreducible closed set any tip present is generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PairedFan

open Space

/-- The uncountable set of endpoints has no accumulation point. -/
theorem not_countableExtent : ¬ (∀ s : Set Space, ¬s.Countable → ∃ z, AccPt z (𝓟 s)) := by
  intro h
  have hu : ¬ (range endpoint).Countable := by
    intro hc
    have hi : Function.Injective endpoint := fun _ _ ↦ endpoint.inj
    apply Cardinal.not_countable_real
    exact (hc.preimage hi).mono fun x _ ↦ mem_range_self (f := endpoint) x
  obtain ⟨z, hz⟩ := h _ hu
  obtain ⟨_, ⟨hm, x, rfl⟩, hn⟩ := accPt_iff_nhds.mp hz _ ((near_open z).mem_nhds (mem_near z))
  exact hn ((near_endpoint z).mp hm).symm

private theorem endpoints {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D) :
    D ⊆ range endpoint := by
  intro z hz
  have hs := isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hz) hd hc
  cases z with
  | endpoint x => exact ⟨x, rfl⟩
  | hub i =>
    have h : hub i ⤳ hub (!i) := spec.mpr (by simp)
    have he : hub (!i) = hub i := h.mem_closed hs rfl
    cases i <;> cases he
  | tip x b i =>
    have h : tip x b i ⤳ endpoint x := spec.mpr (by simp)
    cases (show endpoint x = tip x b i from h.mem_closed hs rfl)

/-- Distinct endpoints have disjoint least neighbourhoods. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Space := by
  constructor
  intro D hc hd
  refine ⟨fun d ↦ near d.val, fun d ↦ near_open _, fun d ↦ mem_near _, ?_⟩
  intro d e hde
  obtain ⟨x, hx⟩ := endpoints hc hd d.property
  obtain ⟨y, hy⟩ := endpoints hc hd e.property
  change Disjoint (near d.val) (near e.val)
  apply disjoint_left.mpr
  intro z hz hw
  rw [← hx] at hz
  rw [← hy] at hw
  apply hde
  apply Subtype.ext
  rw [← hx, ← hy]
  cases z with
  | hub i => simp at hz
  | endpoint r => exact ((near_endpoint _).mp hz).trans ((near_endpoint _).mp hw).symm
  | tip r b i => exact congrArg endpoint ((tip_endpoint.mp hz).symm.trans (tip_endpoint.mp hw))

private theorem maximal_point {F : Set Space} (hf : F.Nonempty) :
    ∃ x ∈ F, ∀ y ∈ F, y ∈ near x → x ∈ near y := by
  by_cases h : ∃ x b i, tip x b i ∈ F
  · obtain ⟨x, b, i, hi⟩ := h
    refine ⟨tip x b i, hi, ?_⟩
    rintro y _ ⟨j, rfl⟩
    simp
  obtain ⟨x, hx⟩ := hf
  refine ⟨x, hx, fun y hy hyx ↦ ?_⟩
  cases y with
  | hub i =>
    obtain ⟨j, rfl⟩ := (near_hub x).mp hyx
    simp
  | endpoint t => rw [(near_endpoint x).mp hyx]; exact mem_near _
  | tip t b i => exact (h ⟨t, b, i, hy⟩).elim

/-- A tip in an irreducible closed set is generic. If none occurs, any member is generic. -/
theorem quasiSober : QuasiSober Space := by
  constructor
  intro F hi hc
  obtain ⟨x, hx, hm⟩ := maximal_point hi.nonempty
  refine ⟨x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
  intro T ht hxt y hy
  obtain ⟨z, hz, hzx, hzy⟩ := hi.2 _ _ (near_open x) (near_open y)
    ⟨x, hx, mem_near x⟩ ⟨y, hy, mem_near y⟩
  exact ((spec.mpr (hm z hz hzx)).trans (spec.mpr hzy)).mem_closed ht hxt

end TopologyByExample.PairedFan
