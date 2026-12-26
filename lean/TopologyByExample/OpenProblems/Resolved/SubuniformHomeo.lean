/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformInvariants
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.Topology.Compactification.StoneCech

/-!
# The spaces of subuniform ultrafilters

For infinite cardinals `α < κ` let `U_α(κ)` be the space of all ultrafilters on `κ` all of whose
members have size at least `α`. If `U_α(κ)` and `U_β(μ)` are homeomorphic, where `α < κ` and
`β < μ`, then `κ = μ` and `α = β`. This answers a question of W. W. Comfort (Problem C6 in the
problem lists of *Topology Proceedings* edited by E. Pearl). For `α = β = ω` the statement is
contained in a theorem of B. Balcar and R. Frankiewicz.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter Topology
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

variable {α β : Cardinal.{0}} {X Y : Type}

/-- Every set which is not small belongs to a subuniform ultrafilter. -/
theorem exists_mem_subuniform (hα : ℵ₀ ≤ α) {S : Set X} (hS : α ≤ #S) :
    ∃ u : SubuniformUltrafilterSpace X α, S ∈ u.val := by
  let F : Filter X :=
    { sets := {A | #(S \ A : Set X) < α}
      univ_sets := by
        change #(S \ univ : Set X) < α
        rw [sdiff_univ]
        simpa using aleph0_pos.trans_le hα
      sets_of_superset := fun {A B} hA hAB ↦
        (mk_le_mk_of_subset (sdiff_subset_sdiff_right hAB)).trans_lt hA
      inter_sets := fun {A B} hA hB ↦ by
        change #(S \ (A ∩ B) : Set X) < α
        rw [sdiff_inter]
        exact mk_union_lt hα hA hB }
  have hF : NeBot F := by
    refine ⟨fun hbot ↦ ?_⟩
    have h1 : ∅ ∈ F := hbot ▸ mem_bot
    have h2 : #(S \ ∅ : Set X) < α := h1
    rw [sdiff_empty] at h2
    exact absurd h2 (not_lt.2 hS)
  have hle := Ultrafilter.of_le F
  refine ⟨⟨Ultrafilter.of F, fun A hA ↦ not_lt.1 fun hlt ↦ ?_⟩, hle ?_⟩
  · refine Ultrafilter.compl_mem_iff_notMem.1 (hle ?_) hA
    change #(S \ Aᶜ : Set X) < α
    rw [sdiff_compl]
    exact (mk_le_mk_of_subset inter_subset_right).trans_lt hlt
  · change #(S \ S : Set X) < α
    rw [sdiff_self]
    simpa using aleph0_pos.trans_le hα

theorem small_iff (hα : ℵ₀ ≤ α) {S : Set X} :
    #S < α ↔ ∀ u : SubuniformUltrafilterSpace X α, S ∉ u.val := by
  refine ⟨fun h u hu ↦ not_lt.2 (u.property S hu) h, fun h ↦ not_le.1 fun hS ↦ ?_⟩
  obtain ⟨u, hu⟩ := exists_mem_subuniform hα hS
  exact h u hu

instance compactSpace_subuniform : CompactSpace (SubuniformUltrafilterSpace X α) := by
  have h1 : {U : Ultrafilter X | ∀ A ∈ U, α ≤ #A} =
      ⋂ A ∈ {A : Set X | #A < α}, {U : Ultrafilter X | A ∈ U}ᶜ := by
    ext U
    simp only [mem_iInter₂, mem_compl_iff, mem_ofPred_eq]
    exact ⟨fun h A hA hU ↦ not_lt.2 (h A hU) hA, fun h A hU ↦ not_lt.1 fun hA ↦ h A hA hU⟩
  have h2 : IsClosed {U : Ultrafilter X | ∀ A ∈ U, α ≤ #A} := by
    rw [h1]
    exact isClosed_biInter fun A _ ↦ (ultrafilter_isOpen_basic A).isClosed_compl
  exact isCompact_iff_compactSpace.1 h2.isCompact

/-- Clopen sets are given by subsets of the underlying set. -/
theorem exists_set_of_isClopen {C : Set (SubuniformUltrafilterSpace X α)} (hC : IsClopen C) :
    ∃ S : Set X, ∀ u, S ∈ u.val ↔ u ∈ C := by
  classical
  have h1 (u : SubuniformUltrafilterSpace X α) (hu : u ∈ C) :
      ∃ A ∈ u.val, ∀ v : SubuniformUltrafilterSpace X α, A ∈ v.val → v ∈ C := by
    obtain ⟨W, hW, rfl⟩ := hC.isOpen
    obtain ⟨_, ⟨A, rfl⟩, hA, hAW⟩ :=
      ultrafilterBasis_is_basis.mem_nhds_iff.1 (hW.mem_nhds hu)
    exact ⟨A, hA, fun v hv ↦ hAW hv⟩
  choose! A hA hAC using h1
  obtain ⟨t, ht, hCt⟩ := hC.isClosed.isCompact.elim_nhds_subcover
    (fun u ↦ {v | A u ∈ v.val}) fun u hu ↦
      ((ultrafilter_isOpen_basic (A u)).preimage continuous_subtypeVal).mem_nhds (hA u hu)
  refine ⟨⋃ u ∈ t, A u, fun v ↦ ?_⟩
  have h2 : (⋃ u ∈ t, A u) ∈ v.val ↔ ∃ u ∈ t, A u ∈ v.val :=
    Ultrafilter.finite_biUnion_mem_iff t.finite_toSet
  rw [h2]
  constructor
  · rintro ⟨u, hu, huv⟩
    exact hAC u (ht u hu) v huv
  · intro hv
    obtain ⟨u, hu, huv⟩ := mem_iUnion₂.1 (hCt hv)
    exact ⟨u, hu, huv⟩

private theorem exists_corresponding (h : SubuniformUltrafilterSpace X α ≃ₜ
    SubuniformUltrafilterSpace Y β) (S : Set X) :
    ∃ S' : Set Y, ∀ u, S ∈ u.val ↔ S' ∈ (h u).val := by
  have h1 : IsClopen {u : SubuniformUltrafilterSpace X α | S ∈ u.val} :=
    ⟨(ultrafilter_isClosed_basic S).preimage continuous_subtypeVal,
      (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal⟩
  obtain ⟨S', hS'⟩ := exists_set_of_isClopen (h1.preimage h.symm.continuous)
  refine ⟨S', fun u ↦ ?_⟩
  rw [hS' (h u), mem_preimage, h.symm_apply_apply]
  rfl

/-- A homeomorphism of spaces of subuniform ultrafilters gives an isomorphism of algebras. -/
theorem isIso_of_homeomorph (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β)
    (h : SubuniformUltrafilterSpace X α ≃ₜ SubuniformUltrafilterSpace Y β) :
    IsIso α β fun (S : Set X) (S' : Set Y) ↦ ∀ u, S ∈ u.val ↔ S' ∈ (h u).val where
  exists_right := exists_corresponding h
  exists_left S' := by
    obtain ⟨S, hS⟩ := exists_corresponding h.symm S'
    refine ⟨S, fun u ↦ ?_⟩
    rw [hS (h u), h.symm_apply_apply]
  compl hS u := by
    rw [Ultrafilter.compl_mem_iff_notMem, Ultrafilter.compl_mem_iff_notMem, hS u]
  inter hS hT u := by
    exact inter_mem_iff.trans ((and_congr (hS u) (hT u)).trans inter_mem_iff.symm)
  small {S S'} hS := by
    rw [small_iff hα, small_iff hβ]
    refine ⟨fun h1 v hv ↦ h1 (h.symm v) ?_, fun h1 u hu ↦ h1 (h u) ((hS u).1 hu)⟩
    rwa [hS, h.apply_symm_apply]
  congr {S S' T'} hS h1 h2 u := by
    rw [small_iff hβ] at h1 h2
    rw [hS u]
    constructor
    · intro h3
      have h4 := inter_mem h3 (Ultrafilter.compl_mem_iff_notMem.2 (h1 (h u)))
      refine mem_of_superset h4 fun x hx ↦ by_contra fun hxT ↦ hx.2 ⟨hx.1, hxT⟩
    · intro h3
      have h4 := inter_mem h3 (Ultrafilter.compl_mem_iff_notMem.2 (h2 (h u)))
      refine mem_of_superset h4 fun x hx ↦ by_contra fun hxT ↦ hx.2 ⟨hx.1, hxT⟩

/-- **Problem C6.** If `U_α(κ)` and `U_β(μ)` are homeomorphic, where `α < κ` and `β < μ`, then
`κ = μ` and `α = β`. -/
theorem op0983 : PearlC06SubuniformUltrafilterSpacesHomeoEqualCard := by
  rintro κ μ α β hα hακ hβ hβμ ⟨h⟩
  exact eq_and_eq hα hβ hακ hβμ ⟨κ, μ, _, rfl, rfl, isIso_of_homeomorph hα hβ h⟩

end TopologyByExample.OpenProblems.Resolved.Subuniform

end
