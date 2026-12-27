/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionNowhere
public import TopologyByExample.Operators.MaximalIdealRefinement

/-!
# Closed discrete subspaces of the refinement

Every permitted deletion is closed discrete. In a crowded
Hausdorff space one can find an infinite such subspace in
any infinite set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem closed_discrete {N : Set X} (hn : N ∈ ideal X κ) :
    IsClosed (toBase (J := ideal X κ) ⁻¹' N) ∧ IsDiscrete (toBase (J := ideal X κ) ⁻¹' N) := by
  let p : Space X κ ≃ X := toBase
  have h (S : Set (Space X κ)) (hs : S ⊆ p ⁻¹' N) : IsClosed S := by
    have he := isClosed_of_mem (mem_mono hn (image_subset_iff.mpr hs))
    rwa [preimage_image_eq _ p.injective] at he
  refine ⟨isClosed_of_mem hn, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_⟩
  let A := p ⁻¹' N
  refine ⟨_, (h (A \ {x}) sdiff_subset).isOpen_compl, ?_⟩
  ext y
  change (¬(y ∈ A ∧ y ∉ ({x} : Set (Space X κ)))) ∧ y ∈ A ↔ y = x
  by_cases hxy : y = x
  · subst y
    exact iff_of_true ⟨fun hy ↦ hy.2 rfl, hx⟩ rfl
  exact iff_of_false (fun h ↦ h.1 ⟨h.2, hxy⟩) hxy

theorem anticompact [T2Space X] [PerfectSpace X] : AnticompactSpace (Space X κ) := by
  refine ⟨fun K hk ↦ ?_⟩
  by_contra hi
  let p : Space X κ ≃ X := toBase
  obtain ⟨N, hn, hN, hd⟩ := exists_infinite_isNowhereDense
    ((show K.Infinite from hi).image p.injective.injOn)
  obtain ⟨D, hs, hc, hD⟩ := hN.exists_subset_countable_infinite
  obtain ⟨hcl, hdisc⟩ := closed_discrete (κ := κ) (countable_mem (hd.mono hs) hc)
  have hs' : p ⁻¹' D ⊆ K := (preimage_mono (hs.trans hn)).trans
    (preimage_image_eq K p.injective).subset
  have hf := ((hk.of_isClosed_subset hcl hs').finite hdisc).image p
  exact hD (by rwa [image_preimage_eq _ p.surjective] at hf)

end TopologyByExample.ThinDeletion
