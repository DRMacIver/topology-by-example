/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionAlpha
public import TopologyByExample.Operators.NowhereDenseRefinement

/-!
# Comparison with the α-topology

Every bounded refinement lies between the original space
and its nowhere dense refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ μ : Cardinal.{0}}

theorem monotone (h : κ ≤ μ) {A : Set X}
    (ha : IsOpen (toBase (J := ideal X κ) ⁻¹' A)) :
    IsOpen (toBase (J := ideal X μ) ⁻¹' A) := by
  refine isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hx, E, he, hs⟩ := isOpen_iff.mp ha (toBase.symm (toBase x)) hx
  exact ⟨U, hu, hx, E, ⟨(mem_ideal.mp he).1, (mem_ideal.mp he).2.trans
    (max_le_max_left _ h)⟩, hs⟩

theorem into_alpha {A : Set X} (h : IsOpen (toBase (J := ideal X κ) ⁻¹' A)) :
    IsOpen (NowhereDenseRefinement.forget ⁻¹' A) :=
  NowhereDenseRefinement.isOpen_iff.mpr (alpha h)

theorem full_ideal (h : #X ≤ κ) : ideal X κ = nowhereDenseIdeal X := by
  ext E
  exact ⟨fun he ↦ (mem_ideal.mp he).1, fun he ↦ full_mem h he⟩

theorem at_full (h : #X ≤ κ) {A : Set X} :
    IsOpen (toBase (J := ideal X κ) ⁻¹' A) ↔
      IsOpen (NowhereDenseRefinement.forget ⁻¹' A) :=
  (full_iff h).trans NowhereDenseRefinement.isOpen_iff.symm

/-- The refinements increase with the bound, from the original topology to the α-topology. -/
theorem order (A : Set X) :
    (IsOpen A → IsOpen (toBase (J := ideal X κ) ⁻¹' A)) ∧
      (κ ≤ μ → IsOpen (toBase (J := ideal X κ) ⁻¹' A) →
        IsOpen (toBase (J := ideal X μ) ⁻¹' A)) ∧
      (IsOpen (toBase (J := ideal X κ) ⁻¹' A) →
        IsOpen (NowhereDenseRefinement.forget ⁻¹' A)) ∧
      (#X ≤ κ → (IsOpen (toBase (J := ideal X κ) ⁻¹' A) ↔
        IsOpen (NowhereDenseRefinement.forget ⁻¹' A))) :=
  ⟨fun h ↦ h.preimage continuous_toBase, fun h ↦ monotone h, into_alpha, fun h ↦ at_full h⟩

end TopologyByExample.ThinDeletion
