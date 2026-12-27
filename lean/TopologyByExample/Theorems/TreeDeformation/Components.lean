/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular

/-!
# An open cut across a prescribed region

When no subcontinuum of a closed set joins a given point to a prescribed
closed target, a relatively clopen separation in that closed set extends to an
open cut in the ambient compact space. The boundary of the cut misses the
original closed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

variable {X : Type*} [TopologicalSpace X]

/-- A preconnected set crossing out of an open set hits its boundary. -/
lemma cross {A U : Set X} (ha : IsPreconnected A) (hu : IsOpen U)
    {x y : X} (hx : x ∈ A) (hy : y ∈ A) (hxu : x ∈ U) (hyu : y ∉ U) :
    ∃ z ∈ A, z ∈ Uᶜ ∩ closure U := by
  have hc : A ⊆ Uᶜ ∪ closure U := fun z _ =>
    (em (z ∈ U)).elim (fun h => Or.inr (subset_closure h)) Or.inl
  exact isPreconnected_closed_iff.mp ha _ _ hu.isClosed_compl isClosed_closure hc
    ⟨y, hy, hyu⟩ ⟨x, hx, subset_closure hxu⟩

/-- A preconnected set avoiding the boundary stays inside when it starts inside. -/
lemma stay {A U : Set X} (ha : IsPreconnected A) (hu : IsOpen U)
    {x : X} (hx : x ∈ A) (hxu : x ∈ U) (hd : Disjoint A (Uᶜ ∩ closure U)) : A ⊆ U := by
  intro y hy
  by_contra hyu
  obtain ⟨z, hz, hz'⟩ := cross ha hu hx hy hxu hyu
  exact Set.disjoint_left.mp hd hz hz'

variable [T2Space X] [CompactSpace X]

lemma closed_component {K : Set X} (hk : IsClosed K) {x : X} (hx : x ∈ K) :
    IsClosed (connectedComponentIn K x) := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  rw [connectedComponentIn_eq_image hx]
  exact (isClosed_connectedComponent.isCompact.image continuous_subtypeVal).isClosed

private lemma clopen_separator {A : Set X} (ha : IsClosed A) {x : X}
    (hd : Disjoint A (connectedComponent x)) :
    ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ Disjoint A V := by
  rw [connectedComponent_eq_iInter_isClopen x] at hd
  obtain ⟨s, hs⟩ := ha.isCompact.elim_finite_subfamily_closed _
    (fun v : {v : Set X // IsClopen v ∧ x ∈ v} => v.property.1.isClosed) hd
  exact ⟨⋂ i ∈ s, i.val, isClopen_biInter_finset (fun v _ => v.property.1),
    mem_iInter₂.mpr (fun v _ => v.property.2), hs⟩

/-- A point can be separated from a closed target with boundary disjoint from K,
provided there is no subcontinuum of K linking them. -/
theorem open_cut {K C : Set X} (hk : IsClosed K) (hc : IsClosed C)
    {x : X} (hx : x ∈ K)
    (h : ∀ A : Set X, IsClosed A → IsPreconnected A → x ∈ A → A ⊆ K → Disjoint A C) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) C ∧ Uᶜ ∩ closure U ⊆ Kᶜ := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  let y : K := ⟨x, hx⟩
  have hd := h (connectedComponentIn K x) (closed_component hk hx)
    isPreconnected_connectedComponentIn (mem_connectedComponentIn hx)
    (connectedComponentIn_subset _ _)
  rw [connectedComponentIn_eq_image hx] at hd
  obtain ⟨v, hv, hyv, hv'⟩ := clopen_separator (hc.preimage
    (show Continuous (Subtype.val : K → X) from continuous_subtypeVal))
    (x := y) (Set.disjoint_left.mpr fun z hz h' =>
      Set.disjoint_left.mp hd (mem_image_of_mem _ h') hz)
  have h₁ : IsClosed (Subtype.val '' v : Set X) :=
    (hv.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have h₂ : IsClosed (C ∪ (Subtype.val '' vᶜ : Set X)) :=
    hc.union (hv.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have h₃ : Subtype.val '' v ⊆ (C ∪ (Subtype.val '' vᶜ : Set X))ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ (hzc | ⟨w, hw, hwz⟩)
    · exact Set.disjoint_left.mp hv' hzc hz
    · exact hw ((Subtype.ext hwz : w = z).symm ▸ hz)
  obtain ⟨U, hu, hu₁, hu₂⟩ := normal_exists_closure_subset h₁ h₂.isOpen_compl h₃
  refine ⟨U, hu, hu₁ ⟨y, hyv, rfl⟩,
    Set.disjoint_left.mpr (fun z hz hzc => hu₂ hz (Or.inl hzc)), ?_⟩
  rintro z ⟨hz, hz'⟩ hzk
  by_cases hv : (⟨z, hzk⟩ : K) ∈ v
  · exact hz (hu₁ ⟨_, hv, rfl⟩)
  exact hu₂ hz' (Or.inr ⟨⟨z, hzk⟩, hv, rfl⟩)

end TopologyByExample.TreeDeformation
