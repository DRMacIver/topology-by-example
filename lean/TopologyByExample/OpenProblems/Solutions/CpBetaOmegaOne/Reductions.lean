/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne.Core
public import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Main

/-!
# `C_p(βω₁)` is neither metacompact nor orthocompact

A metacompact space is submetacompact (repeat one point-finite refinement in every layer), so
`C_p(βω₁)` is not metacompact. Since an orthocompact `C_p(X)` over a Tychonoff space is
metacompact (`TbeOp3534.metacompactSpace_of_isOrthocompact`), `C_p(βω₁)` is not orthocompact
either, and orthocompactness is invariant under homeomorphisms, so no space homeomorphic to it,
such as the subspace `univ`, is orthocompact. These reductions are standard, written up here by
the agents.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne

open TkachukCpOpenProblems

/-- A metacompact space is submetacompact. -/
theorem isSubmetacompact_of_metacompactSpace {Z : Type*} [TopologicalSpace Z]
    [MetacompactSpace Z] : IsSubmetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, hopen, hcov', hfin, href⟩ :=
    MetacompactSpace.pointFinite_refinement 𝒰 h𝒰 hcov
  refine ⟨fun _ ↦ 𝒱, fun _ ↦ ⟨fun V hV ↦ ⟨hopen V hV, href V hV⟩, hcov'⟩, fun z ↦ ⟨0, ?_⟩⟩
  have := (hfin z).image (Subtype.val : 𝒱 → Set Z)
  refine this.subset fun V hV ↦ ⟨⟨V, hV.1⟩, hV.2, rfl⟩

/-- Orthocompactness is invariant under homeomorphisms. -/
theorem isOrthocompact_of_homeomorph {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Y ≃ₜ Z) (hY : IsOrthocompact Y) : IsOrthocompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hcov', hint⟩ := hY (preimage e '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (h𝒰 U hU).preimage e.continuous)
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨U, hU, hy⟩ := mem_sUnion.1 (hcov ▸ mem_univ (e y))
      exact ⟨_, ⟨U, hU, rfl⟩, hy⟩)
  refine ⟨preimage e.symm '' 𝒱, ?_, ?_, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := h𝒱 V hV
    exact ⟨hVo.preimage e.symm.continuous, U, hU, fun z hz ↦ by simpa using hVU hz⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨V, hV, hz⟩ := mem_sUnion.1 (hcov' ▸ mem_univ (e.symm z))
    exact ⟨_, ⟨V, hV, rfl⟩, hz⟩
  · intro 𝒲 h𝒲
    have : ⋂₀ 𝒲 = e.symm ⁻¹' ⋂₀ {V ∈ 𝒱 | e.symm ⁻¹' V ∈ 𝒲} := by
      ext z
      simp only [mem_sInter, mem_preimage, mem_ofPred_eq]
      refine ⟨fun h V hV ↦ h _ hV.2, fun h W hW ↦ ?_⟩
      obtain ⟨V, hV, rfl⟩ := h𝒲 hW
      exact h V ⟨hV, hW⟩
    rw [this]
    exact (hint {V ∈ 𝒱 | e.symm ⁻¹' V ∈ 𝒲} fun V hV ↦ hV.1).preimage e.symm.continuous

/-- The space `C_p(βω₁)` is not orthocompact. -/
theorem not_isOrthocompact : ¬ IsOrthocompact (CpSpace BetaOmegaOne) := fun h ↦ by
  have := TbeOp3534.metacompactSpace_of_isOrthocompact h
  exact not_isSubmetacompact isSubmetacompact_of_metacompactSpace

end TopologyByExample.OpenProblems.Solutions.CpBetaOmegaOne
