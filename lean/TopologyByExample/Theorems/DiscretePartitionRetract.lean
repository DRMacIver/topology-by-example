/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Closed discrete sets in ultraparacompact spaces

An open partition can be chosen so that no piece meets the discrete
subspace twice. This gives a locally constant retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.UltraparacompactSpace

/-- A nonempty closed discrete subspace admits a retraction constant on an open partition. -/
theorem discrete_retract {X : Type*} [TopologicalSpace X] [h : UltraparacompactSpace X]
    {D : Set X} [Nonempty D] (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ g : X → D, LeftInverse g Subtype.val ∧
      ∀ x, ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, g y = g x := by
  classical
  let U := {V : Set X | IsOpen V ∧ ∃ z : D, ∀ d : D, d.val ∈ V → d = z}
  have hcov : ⋃₀ U = univ := by
    apply univ_subset_iff.mp
    intro x _
    by_cases hx : x ∈ D
    · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      have hmem : x ∈ V ∩ D := he.symm ▸ mem_singleton x
      refine ⟨V, ⟨hv, ⟨x, hx⟩, fun d hV ↦ Subtype.ext ?_⟩, hmem.1⟩
      exact mem_singleton_iff.mp (he ▸ (show d.val ∈ V ∩ D from ⟨hV, d.property⟩))
    exact ⟨Dᶜ, ⟨hc.isOpen_compl, Classical.arbitrary D, fun d h ↦ (h d.property).elim⟩, hx⟩
  obtain ⟨V, hv, hdisj⟩ := h.refineCover U (fun _ h ↦ h.1) hcov
  have pick (x : X) : ∃ W ∈ V 0, x ∈ W :=
    mem_sUnion.mp (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
  choose W hw hx using pick
  have aux (A : Set X) (ha : A ∈ V 0) : ∃ z : D, ∀ d : D, d.val ∈ A → d = z := by
    obtain ⟨B, hB, hsub⟩ := (hv 0).refines A ha
    obtain ⟨z, hz⟩ := hB.2
    exact ⟨z, fun d hd ↦ hz d (hsub hd)⟩
  choose! r hr using aux
  refine ⟨fun x ↦ r (W x), fun d ↦ (hr _ (hw _) d (hx _)).symm,
    fun x ↦ ⟨W x, (hv 0).isOpen _ (hw x), hx x, fun y hy ↦ ?_⟩⟩
  exact congrArg r (hdisj y (show W y ∈ {v ∈ V 0 | y ∈ v} from ⟨hw y, hx y⟩) ⟨hw x, hy⟩)

end TopologyByExample.UltraparacompactSpace
