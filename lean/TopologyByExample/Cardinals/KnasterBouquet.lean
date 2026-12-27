/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BouquetNeighbourhoods
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Cardinal functions of Knaster–Kuratowski bouquets

Open petals and a closed discrete common level give lower bounds.
The fan copies provide a network with the matching size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.KnasterDowkerBouquet

open Cardinals

universe u

variable (D : Type u) [TopologicalSpace D]

/-- The fan copies and the apex give a network with at most the
normalised cardinality of the index. -/
theorem network_le : networkWeight (KnasterDowkerBouquet D) ≤ max ℵ₀ #D := by
  let F (d : D) := (fun A : Set K ↦ iota d '' A) '' countableBasis K
  let N : Set (Set (KnasterDowkerBouquet D)) := {{apex}} ∪ ⋃ d, F d
  refine (networkWeight_le_iff (le_max_left _ _)).mpr ⟨N, ?_, ?_⟩
  · have aux (d : D) (z : K) (U : Set (KnasterDowkerBouquet D)) (ho : IsOpen U)
        (hm : iota d z ∈ U) : ∃ V ∈ N, iota d z ∈ V ∧ V ⊆ U := by
      obtain ⟨B, hb, hz, hs⟩ := (isBasis_countableBasis K).exists_subset_of_mem_open
        (show z ∈ iota d ⁻¹' U from hm) (ho.preimage (continuous_iota d))
      exact ⟨_, Or.inr (mem_iUnion.mpr ⟨d, mem_image_of_mem _ hb⟩), mem_image_of_mem _ hz,
        image_subset_iff.mpr hs⟩
    intro x U ho hu
    cases x with
    | apex =>
      exact ⟨_, Or.inl rfl, rfl, singleton_subset_iff.mpr hu⟩
    | base d =>
      rw [← iota_kBase d] at hu ⊢
      exact aux _ _ U ho hu
    | petal d z =>
      rw [← iota_of_inner d z] at hu ⊢
      exact aux _ _ U ho hu
  refine mk_union_le_of_bounds (le_max_left _ _) (le_trans mk_le_aleph0 (le_max_left _ _))
    (mk_iUnion_le_of_bounds (le_max_left _ _) (le_max_right _ _) fun d ↦ ?_)
  exact (le_aleph0_iff_set_countable.mpr ((countable_countableBasis K).image _)).trans
    (le_max_left _ _)

/-- The open petals supply a cellular family indexed by the base. -/
theorem le_cellularity : max ℵ₀ #D ≤ cellularity (KnasterDowkerBouquet D) := by
  let F (d : D) := range (petal d)
  have hi : Injective F := by
    intro d e he
    obtain ⟨_, hw⟩ := (show petal d witnessInner ∈ F e from he ▸
      (show petal d witnessInner ∈ F d from mem_range_self _))
    exact (petal.inj hw).1.symm
  refine max_le (aleph0_le_cellularity _) ((mk_congr (Equiv.ofInjective F hi)).trans_le
    (mk_le_cellularity (forall_mem_range.mpr fun d ↦
      ⟨(isOpenEmbedding_petal d).isOpen_range, _, mem_range_self witnessInner⟩) ?_))
  rintro _ ⟨d, rfl⟩ _ ⟨e, rfl⟩ hn
  apply disjoint_left.mpr
  rintro _ ⟨_, rfl⟩ ⟨_, he⟩
  exact hn (congrArg F (petal.inj he).1.symm)

/-- One mark on each petal supplies a closed discrete set indexed by the base. -/
theorem le_extent : max ℵ₀ #D ≤ extent (KnasterDowkerBouquet D) := by
  let f (d : D) := petal d witnessInner
  have hi : Injective f := fun _ _ h ↦ (petal.inj h).1
  refine max_le (aleph0_le_extent _) ((mk_congr (Equiv.ofInjective f hi)).trans_le
    (mk_le_extent (closed_level witnessInner) ?_))
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨d, rfl⟩
  refine ⟨_, (isOpenEmbedding_petal d).isOpen_range, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_range_self witnessInner, mem_range_self d⟩)⟩
  rintro _ ⟨⟨z, he⟩, a, rfl⟩
  exact congrArg f (petal.inj he).1.symm

/-- The network weight is exactly the normalised cardinality of the index. -/
theorem network_eq : networkWeight (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  (network_le D).antisymm ((le_cellularity D).trans
    ((cellularity_le_density _).trans (density_le_networkWeight _)))

/-- A countable index suffices for a countable network. -/
theorem countable_network [Countable D] : CountableNetwork (KnasterDowkerBouquet D) :=
  networkWeight_eq_aleph0_iff.mp ((network_eq D).trans (max_eq_left mk_le_aleph0))

/-- Cellularity attains the full network bound. -/
theorem cellularity_eq : cellularity (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  (le_cellularity D).antisymm'
    ((cellularity_le_density _).trans ((density_le_networkWeight _).trans (network_le D)))

/-- Extent attains the full network bound. -/
theorem extent_eq : extent (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  (le_extent D).antisymm'
    ((extent_le_lindelofDegree _).trans ((lindelofDegree_le_networkWeight _).trans (network_le D)))

/-- The Lindelöf degree attains the full network bound. -/
theorem lindelof_eq : lindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ((le_extent D).trans (extent_le_lindelofDegree _)).antisymm'
    ((lindelofDegree_le_networkWeight _).trans (network_le D))


/-- The density is determined by the number of petals. -/
theorem density_eq : density (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ((le_cellularity D).trans (cellularity_le_density _)).antisymm'
    ((density_le_networkWeight _).trans (network_le D))

/-- The spread is determined by the number of petals. -/
theorem spread_eq : spread (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ((le_extent D).trans (extent_le_spread _)).antisymm'
    ((spread_le_hereditaryDensity _).trans ((hereditaryDensity_le_networkWeight _).trans
      (network_le D)))

/-- Hereditary density is determined by the number of petals. -/
theorem hereditaryDensity_eq : hereditaryDensity (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ((spread_eq D).symm.trans_le (spread_le_hereditaryDensity _)).antisymm'
    ((hereditaryDensity_le_networkWeight _).trans (network_le D))

/-- Hereditary Lindelöf degree is determined by the number of petals. -/
theorem hereditaryLindelof_eq : hereditaryLindelof (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ((spread_eq D).symm.trans_le (spread_le_hereditaryLindelof _)).antisymm'
    ((hereditaryLindelof_le_networkWeight _).trans (network_le D))

/-- Eight normalised cardinal functions of the bouquet agree with the number of petals,
floored at ℵ₀. -/
theorem covering_cardinals :
    cellularity (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    density (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    extent (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    spread (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    lindelofDegree (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    hereditaryDensity (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    hereditaryLindelof (KnasterDowkerBouquet D) = max ℵ₀ #D ∧
    networkWeight (KnasterDowkerBouquet D) = max ℵ₀ #D :=
  ⟨cellularity_eq D, density_eq D, extent_eq D, spread_eq D, lindelof_eq D,
    hereditaryDensity_eq D, hereditaryLindelof_eq D, network_eq D⟩

end TopologyByExample.KnasterDowkerBouquet
