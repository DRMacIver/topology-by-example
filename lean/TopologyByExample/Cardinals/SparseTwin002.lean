/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities

/-!
# `TopologyByExample.Cardinals.SparseTwin002`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.Bridges
section _Consolidated_001

/-!
# Cardinal functions and qualitative properties

The countability tests here use the hereditary properties of the space.
For a discrete space the singletons witness the full cellularity and the
whole space witnesses the full extent. Both bounds use the infinite floor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Hereditary separability as a countable bound on hereditary density. -/
theorem hereditaryDensity_countable_iff :
    hereditaryDensity X = ℵ₀ ↔ HereditarilySeparableSpace X :=
  hereditaryDensity_eq_aleph0_iff.trans ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- Hereditary Lindelöfness as a countable bound on the hereditary Lindelöf degree. -/
theorem hereditaryLindelof_countable_iff :
    hereditaryLindelof X = ℵ₀ ↔ HereditarilyLindelofSpace X := by
  rw [hereditaryLindelof_eq_aleph0_iff]
  exact ⟨fun h ↦ ⟨fun s _ ↦ isLindelof_iff_lindelofSpace.mpr (h s)⟩,
    fun _ s ↦ isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof s)⟩

/-- The singletons of a discrete space form a disjoint family of nonempty open sets. -/
theorem card_le_cellularity_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ cellularity X := by
  refine max_le (aleph0_le_cellularity X) ?_
  let f : X → Set X := fun x ↦ {x}
  rw [← Cardinal.mk_range_eq f singleton_injective]
  apply mk_le_cellularity
  · rintro _ ⟨x, rfl⟩
    exact ⟨isOpen_discrete _, singleton_nonempty _⟩
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact disjoint_singleton.mpr (fun e ↦ h (congrArg f e))

/-- A discrete space is itself closed and discrete. -/
theorem card_le_extent_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    card X ≤ extent X := by
  refine max_le (aleph0_le_extent X) ?_
  have hb : BddAbove {κ : Cardinal.{u} | ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ #D = κ} :=
    ⟨#X, by rintro _ ⟨D, _, _, rfl⟩; exact mk_set_le D⟩
  exact (le_csSup hb ⟨univ, isClosed_univ, inferInstance, mk_univ⟩).trans (le_max_right _ _)

/-- Bounding both arguments of the weight join law bounds the weight. -/
theorem weight_le_of_card_character {κ : Cardinal.{u}} (h : card X ≤ κ)
    (hχ : character X ≤ κ) : weight X ≤ κ :=
  (weight_le_max_card_character X).trans (max_le h hχ)

end TopologyByExample.Cardinals

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.Subspaces
section _Consolidated_002

/-!
# Subspaces and topological cardinal functions

Spread, hereditary density, hereditary Lindelöf degree and tightness are monotone
under embeddings. Extent is monotone under closed embeddings. In particular all
five are invariant under homeomorphisms. Restricting a network to each subspace
bounds both hereditary density and hereditary Lindelöf degree by network weight.
A dense subset of any subspace has the same closure as that subspace, so hereditary
density bounds tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
  {κ : Cardinal.{u}}

/-! ### Spread and extent -/

/-- Every discrete subset has cardinality at most the spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  have hb : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, _, rfl⟩; exact mk_set_le E⟩
  exact (le_csSup hb ⟨D, hd.to_subtype, rfl⟩).trans (le_max_right _ _)

/-- An infinite cardinal bounds the spread iff it bounds the sizes of all discrete subsets. -/
theorem spread_le_iff (hκ : ℵ₀ ≤ κ) :
    spread X ≤ κ ↔ ∀ D : Set X, IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hd ↦ (mk_le_spread hd).trans h, fun h ↦ ?_⟩
  refine max_le hκ (csSup_le ⟨0, ∅, inferInstance, by simp⟩ ?_)
  rintro _ ⟨D, hd, rfl⟩
  exact h D (isDiscrete_iff_discreteTopology.mpr hd)

/-- An infinite cardinal lies strictly below the spread iff some discrete set is larger. -/
theorem lt_spread_iff (hκ : ℵ₀ ≤ κ) :
    κ < spread X ↔ ∃ D : Set X, IsDiscrete D ∧ κ < #D := by
  simp only [← not_le, spread_le_iff hκ, not_forall, exists_prop]

/-- Spread is monotone under embeddings. -/
theorem spread_le_of_isEmbedding (hf : IsEmbedding f) : spread X ≤ spread Y := by
  rw [spread_le_iff (aleph0_le_spread Y)]
  intro D hd
  simpa only [mk_image_eq hf.injective] using mk_le_spread (hd.image hf.isInducing)

/-- Spread is invariant under homeomorphisms. -/
theorem spread_homeomorph (e : X ≃ₜ Y) : spread X = spread Y :=
  le_antisymm (spread_le_of_isEmbedding e.isEmbedding)
    (spread_le_of_isEmbedding e.symm.isEmbedding)

/-- Every closed discrete subset has cardinality at most the extent. -/
theorem mk_le_extent {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : #D ≤ extent X := by
  have hb : BddAbove {μ : Cardinal.{u} | ∃ E : Set X, IsClosed E ∧ DiscreteTopology E ∧ #E = μ} :=
    ⟨#X, by rintro _ ⟨E, _, _, rfl⟩; exact mk_set_le E⟩
  exact (le_csSup hb ⟨D, hc, hd.to_subtype, rfl⟩).trans (le_max_right _ _)

/-- An infinite cardinal bounds the extent iff it bounds the sizes of all closed discrete sets. -/
theorem extent_le_iff (hκ : ℵ₀ ≤ κ) :
    extent X ≤ κ ↔ ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ := by
  refine ⟨fun h _ hc hd ↦ (mk_le_extent hc hd).trans h, fun h ↦ ?_⟩
  refine max_le hκ (csSup_le ⟨0, ∅, isClosed_empty, inferInstance, by simp⟩ ?_)
  rintro _ ⟨D, hc, hd, rfl⟩
  exact h D hc (isDiscrete_iff_discreteTopology.mpr hd)

/-- An infinite cardinal lies strictly below the extent iff some closed discrete set is larger. -/
theorem lt_extent_iff (hκ : ℵ₀ ≤ κ) :
    κ < extent X ↔ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ κ < #D := by
  simp only [← not_le, extent_le_iff hκ, not_forall, exists_prop]

/-- A closed discrete subset of size at least the continuum gives the same bound on extent. -/
theorem continuum_le_extent_of_exists_closed_discrete
    (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : 𝔠 ≤ extent X := by
  obtain ⟨D, hc, hd, hD⟩ := h
  exact hD.trans (mk_le_extent hc hd)

/-- Extent is monotone under closed embeddings. -/
theorem extent_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) : extent X ≤ extent Y := by
  rw [extent_le_iff (aleph0_le_extent Y)]
  intro D hc hd
  simpa only [mk_image_eq hf.injective] using
    mk_le_extent (hf.isClosedMap D hc) (hd.image hf.isInducing)

/-- Extent is invariant under homeomorphisms. -/
theorem extent_homeomorph (e : X ≃ₜ Y) : extent X = extent Y :=
  le_antisymm (extent_le_of_isClosedEmbedding e.isClosedEmbedding)
    (extent_le_of_isClosedEmbedding e.symm.isClosedEmbedding)

/-! ### Hereditary invariants and networks -/

/-- An infinite cardinal bounds hereditary density iff it bounds the density of every subspace. -/
theorem hereditaryDensity_le_iff (hκ : ℵ₀ ≤ κ) :
    hereditaryDensity X ≤ κ ↔ ∀ S : Set X, density S ≤ κ := by
  rw [hereditaryDensity, max_le_iff, and_iff_right hκ, ciSup_le_iff bddAbove_of_small]

/-- The density of a subspace is bounded by the hereditary density of the ambient space. -/
theorem density_subspace_le_hereditaryDensity (S : Set X) : density S ≤ hereditaryDensity X :=
  (hereditaryDensity_le_iff (aleph0_le_hereditaryDensity X)).mp le_rfl S

/-- Hereditary density is monotone under embeddings. -/
theorem hereditaryDensity_le_of_isEmbedding (hf : IsEmbedding f) :
    hereditaryDensity X ≤ hereditaryDensity Y := by
  rw [hereditaryDensity_le_iff (aleph0_le_hereditaryDensity Y)]
  intro S
  rw [density_homeomorph (hf.homeomorphImage S)]
  exact density_subspace_le_hereditaryDensity _

/-- Hereditary density is invariant under homeomorphisms. -/
theorem hereditaryDensity_homeomorph (e : X ≃ₜ Y) :
    hereditaryDensity X = hereditaryDensity Y :=
  le_antisymm (hereditaryDensity_le_of_isEmbedding e.isEmbedding)
    (hereditaryDensity_le_of_isEmbedding e.symm.isEmbedding)

/-- An infinite bound on hereditary Lindelöf degree amounts to that bound on every subspace. -/
theorem hereditaryLindelof_le_iff (hκ : ℵ₀ ≤ κ) :
    hereditaryLindelof X ≤ κ ↔ ∀ S : Set X, lindelofDegree S ≤ κ := by
  rw [hereditaryLindelof, max_le_iff, and_iff_right hκ, ciSup_le_iff bddAbove_of_small]

/-- The Lindelöf degree of each subspace is bounded by the hereditary Lindelöf degree. -/
theorem lindelofDegree_subspace_le_hereditaryLindelof (S : Set X) :
    lindelofDegree S ≤ hereditaryLindelof X :=
  (hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof X)).mp le_rfl S

/-- Hereditary Lindelöf degree is monotone under embeddings. -/
theorem hereditaryLindelof_le_of_isEmbedding (hf : IsEmbedding f) :
    hereditaryLindelof X ≤ hereditaryLindelof Y := by
  rw [hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof Y)]
  intro S
  rw [lindelofDegree_homeomorph (hf.homeomorphImage S)]
  exact lindelofDegree_subspace_le_hereditaryLindelof _

/-- Hereditary Lindelöf degree is invariant under homeomorphisms. -/
theorem hereditaryLindelof_homeomorph (e : X ≃ₜ Y) :
    hereditaryLindelof X = hereditaryLindelof Y :=
  le_antisymm (hereditaryLindelof_le_of_isEmbedding e.isEmbedding)
    (hereditaryLindelof_le_of_isEmbedding e.symm.isEmbedding)

/-- Pulling back a network along an inducing map gives a network. -/
theorem IsNetwork.preimage {N : Set (Set Y)} (hN : IsNetwork N) (hf : IsInducing f) :
    IsNetwork ((fun V ↦ f ⁻¹' V) '' N) := by
  intro x U hU hx
  obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.mp hU
  obtain ⟨B, hB, hfx, hBV⟩ := hN (f x) V hV hx
  exact ⟨f ⁻¹' B, mem_image_of_mem _ hB, hfx, preimage_mono hBV⟩

/-- Network weight is monotone under inducing maps. -/
theorem networkWeight_le_of_isInducing (hf : IsInducing f) :
    networkWeight X ≤ networkWeight Y := by
  rw [networkWeight_le_iff (aleph0_le_networkWeight Y)]
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight Y
  exact ⟨_, hN.preimage hf, mk_image_le.trans hcard⟩

/-- `hd(X) ≤ nw(X)`. -/
theorem hereditaryDensity_le_networkWeight (X : Type u) [TopologicalSpace X] :
    hereditaryDensity X ≤ networkWeight X := by
  rw [hereditaryDensity_le_iff (aleph0_le_networkWeight X)]
  exact fun S ↦ (density_le_networkWeight S).trans (networkWeight_le_of_isInducing .subtypeVal)

/-- `hL(X) ≤ nw(X)`. -/
theorem hereditaryLindelof_le_networkWeight (X : Type u) [TopologicalSpace X] :
    hereditaryLindelof X ≤ networkWeight X := by
  rw [hereditaryLindelof_le_iff (aleph0_le_networkWeight X)]
  exact fun S ↦ (lindelofDegree_le_networkWeight S).trans
    (networkWeight_le_of_isInducing .subtypeVal)

/-! ### Tightness -/

/-- Tightness is monotone under embeddings. -/
theorem tightness_le_of_isEmbedding (hf : IsEmbedding f) : tightness X ≤ tightness Y := by
  rw [tightness_le_iff (aleph0_le_tightness Y)]
  intro A x hx
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hB, hcard, hcl⟩ :=
    (tightness_le_iff (aleph0_le_tightness Y)).mp le_rfl (f '' A) (f x) hx
  refine ⟨f ⁻¹' B, ?_, (mk_preimage_of_injective f B hf.injective).trans hcard, ?_⟩
  · exact (preimage_mono hB).trans (preimage_image_eq A hf.injective).subset
  · rw [hf.closure_eq_preimage_closure_image,
      image_preimage_eq_of_subset (hB.trans (image_subset_range f A))]
    exact hcl

/-- Tightness is invariant under homeomorphisms. -/
theorem tightness_homeomorph (e : X ≃ₜ Y) : tightness X = tightness Y :=
  le_antisymm (tightness_le_of_isEmbedding e.isEmbedding)
    (tightness_le_of_isEmbedding e.symm.isEmbedding)

/-- A dense subset of a subspace has the same closure, so `t(X) ≤ hd(X)`. -/
theorem tightness_le_hereditaryDensity (X : Type u) [TopologicalSpace X] :
    tightness X ≤ hereditaryDensity X := by
  rw [tightness_le_iff (aleph0_le_hereditaryDensity X)]
  intro A x hx
  obtain ⟨D, hd, hcard⟩ := exists_dense_mk_le_density A
  refine ⟨Subtype.val '' D, Subtype.coe_image_subset A D,
    mk_image_le.trans (hcard.trans (density_subspace_le_hereditaryDensity A)), ?_⟩
  refine closure_minimal ?_ isClosed_closure hx
  simpa only [Subtype.range_coe] using continuous_subtypeVal.range_subset_closure_image_dense hd

/-- `t(X) ≤ nw(X)`. -/
theorem tightness_le_networkWeight (X : Type u) [TopologicalSpace X] :
    tightness X ≤ networkWeight X :=
  (tightness_le_hereditaryDensity X).trans (hereditaryDensity_le_networkWeight X)

/-- `t(X) ≤ card(X)` with the usual infinite floor. -/
theorem tightness_le_card (X : Type u) [TopologicalSpace X] :
    tightness X ≤ card X :=
  (tightness_le_hereditaryDensity X).trans (hereditaryDensity_le_card X)

end TopologyByExample.Cardinals

end
end _Consolidated_002
