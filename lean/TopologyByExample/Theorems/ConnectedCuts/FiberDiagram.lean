/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.FiberCore
public import Mathlib.Topology.DiscreteSubset

/-!
# The off-diagonal relation near a compact fiber

Remove the pairs inside one fiber. If the off-diagonal relation is
closed discrete then the remainder is closed. The tube lemma gives a
neighborhood in which no other fiber contributes a pair. After passage
to the core the exceptional images are therefore closed discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {q : X → Y}

/-- Pairs of distinct points having equal images. -/
def pairs (q : X → Y) : Set (X × X) := {p | p.1 ≠ p.2 ∧ q p.1 = q p.2}

/-- The images with at least two preimages in the core. -/
def exceptional (q : X → Y) : Set Y := {y | (core q ∩ q ⁻¹' {y}).Nontrivial}

omit [TopologicalSpace Y] in
theorem fiber_tube {y : Y} (hf : IsCompact (q ⁻¹' {y}))
    (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) :
    ∃ U : Set X, IsOpen U ∧ q ⁻¹' {y} ⊆ U ∧
      ∀ x ∈ U, ∀ z ∈ U, x ≠ z → q x = q z → q x = y := by
  let F := q ⁻¹' {y}
  let A := pairs q \ (F ×ˢ F)
  have hA : IsClosed A := isClosed_of_subset_discrete_closed sdiff_subset hd hc
  have hs : F ×ˢ F ⊆ Aᶜ := fun _ h h' ↦ h'.2 h
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ :=
    generalized_tube_lemma hf hf hA.isOpen_compl hs
  refine ⟨U ∩ V, hu.inter hv, subset_inter hU hV, ?_⟩
  intro x hx z hz hn he
  by_contra hy
  exact h (show (x, z) ∈ U ×ˢ V from ⟨hx.1, hz.2⟩) ⟨⟨hn, he⟩, fun h' ↦ hy h'.1⟩

variable [ZeroDimensionalSpace X] [T2Space Y] [FrechetUrysohnSpace Y]

theorem exceptional_neighborhood (hq : IsQuotientMap q) {y : Y}
    (hf : IsCompact (q ⁻¹' {y})) (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) :
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ t ∈ V, t ∈ exceptional q → t = y := by
  obtain ⟨U, hu, hs, he⟩ := fiber_tube hf hc hd
  obtain ⟨V, hv, hy, ht⟩ := core_neighborhood hq hf hu hs
  refine ⟨V, hv, hy, ?_⟩
  rintro t hm ⟨x, ⟨hx, hx'⟩, z, ⟨hz, hz'⟩, hn⟩
  change q x = t at hx'
  change q z = t at hz'
  have h₁ := ht x hx (hx'.symm ▸ hm)
  have h₂ := ht z hz (hz'.symm ▸ hm)
  exact hx'.symm.trans (he x h₁ z h₂ hn (hx'.trans hz'.symm))

theorem exceptional_closed_discrete (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) :
    IsClosed (exceptional q) ∧ IsDiscrete (exceptional q) := by
  have hall : ∀ A ⊆ exceptional q, IsClosed A := by
    intro A hA
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨V, hv, hm, he⟩ := exceptional_neighborhood hq (hf y) hc hd
    exact ⟨V, fun t ht ha ↦ hy ((he t ht (hA ha)) ▸ ha), hv, hm⟩
  exact ⟨hall _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun s hs ↦ ⟨s, hall s hs, inter_eq_self_of_subset_left hs⟩)⟩

end SmallFibers

end TopologyByExample.ConnectedCuts
