/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.GeneralTopologyDefinitions

/-!
# Regular Lindelöf spaces have `σ`-discrete closed refinements

Every open cover of a regular Lindelöf space has a countable closed refinement, and a countable
family is `σ`-discrete (each singleton family is discrete). So every regular Lindelöf space is
subparacompact in the classical sense, `TopologyByExample.SigmaDiscreteClosedRefinable`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u

/-- Every regular Lindelöf space is subparacompact: every open cover has a countable closed
refinement, and each singleton closed family is discrete. -/
theorem SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace (X : Type u)
    [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] : SigmaDiscreteClosedRefinable X := by
  classical
  intro 𝒰 h𝒰o h𝒰cov
  -- For each `x ∈ X`, pick `U x ∈ 𝒰` containing `x` and a closed neighborhood `F x ⊆ U x`.
  have hex : ∀ x : X, ∃ (V : Set X) (U : Set X), U ∈ 𝒰 ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒰 := h𝒰cov.symm ▸ mem_univ x
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨F, ⟨hFx, hFcl⟩, hFU⟩ := (closed_nhds_basis x).mem_iff.mp ((h𝒰o U hU𝒰).mem_nhds hxU)
    obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFx
    exact ⟨V, U, hU𝒰, hVo, hxV, (closure_minimal hVF hFcl).trans hFU⟩
  choose V U hU𝒰 hVo hxV hVcl using hex
  -- By Lindelöfness, extract a countable subcover `{V x | x ∈ S}`.
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover V hVo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩)
  by_cases hSne : S.Nonempty
  · have : Countable S := hScnt.to_subtype
    have : Nonempty S := hSne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat S
    refine ⟨fun _ ↦ PUnit, fun n _ ↦ closure (V (enum n).val), fun n ↦ ?_, ?_⟩
    · refine ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ _ ↦ rfl⟩,
        fun _ ↦ ⟨isClosed_closure, U (enum n).val, hU𝒰 (enum n).val, hVcl (enum n).val⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨s, hsS, hxs⟩ := mem_iUnion₂.mp (hScov (mem_univ x))
      obtain ⟨n, hn⟩ := henum ⟨s, hsS⟩
      exact ⟨n, PUnit.unit, subset_closure (by simpa [congrArg Subtype.val hn] using hxs)⟩
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨fun _ ↦ PEmpty, fun _ e ↦ e.elim, fun _ ↦
      ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun i ↦ i.elim⟩, fun e ↦ e.elim⟩, ?_⟩
    ext x
    have hx := hScov (mem_univ x)
    simp [hSne] at hx

end TopologyByExample
