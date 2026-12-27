/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionTorontoInitial
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.Inequalities
import Mathlib.Tactic.TypeStar

/-!
# Cardinal functions of the Toronto spaces with deletions

The deletion bound gives the extent. The isolated points determine
cellularity, density, hereditary density and spread. The whole ordinal
is needed for the Lindelöf degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Ordinal
open Cardinal hiding univ

namespace TopologyByExample.DeletionToronto

noncomputable section

variable {μ : Cardinal.{0}}

open Cardinals

/-- Every isolated subfamily is discrete. -/
theorem discrete_part {D : Set (Space μ)} (hd : D ⊆ Iio (pivot μ)) : IsDiscrete D := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  exact ⟨_, isolated (hd hx), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

/-- Every set of size at most the deletion bound is discrete. -/
theorem discrete_small {D : Set (Space μ)} (hd : #D ≤ bound μ) : IsDiscrete D := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  have hc := closed_small ((mk_le_mk_of_subset (sdiff_subset (s := D) (t := {x}))).trans hd)
  refine ⟨_, hc.isOpen_compl, ?_⟩
  ext y
  by_cases h : y = x <;> simp [h, hx]

theorem extent_eq (μ : Cardinal.{0}) : extent (Space μ) = bound μ := by
  apply le_antisymm
  · rw [extent_le_iff (aleph0_le_bound μ)]
    intro D hc hd
    by_contra! hn
    obtain ⟨B, hb, he⟩ := smaller_subset (show width μ ≤ #D from Order.succ_le_iff.mpr hn)
    obtain ⟨x, hx⟩ := bounded he.le
    have hcl : x ∈ closure B := by
      apply mem_closure_iff.mpr
      intro U ho hu
      by_contra hem
      have hs : B ⊆ Iic x \ U :=
        fun y hy ↦ ⟨(hx y hy).le, fun h ↦ hem ⟨y, h, hy⟩⟩
      exact (bound_lt μ).not_ge (he.ge.trans ((mk_le_mk_of_subset hs).trans (ho _ hu)))
    obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x
      (closure_minimal hb hc hcl)
    obtain ⟨y, hy, hyb⟩ := mem_closure_iff.mp hcl U ho
      (show x ∈ U ∩ D by rw [hu]; exact mem_singleton _).1
    exact (hx y hyb).ne (show y ∈ ({x} : Set (Space μ)) by rw [← hu]; exact ⟨hy, hb hyb⟩)
  obtain ⟨D, _, he⟩ := smaller_subset ((bound_lt μ).le.trans (pivot_size μ).ge)
  exact he.ge.trans (mk_le_extent (closed_small he.le) (discrete_small he.le))

theorem width_le_cellularity (μ : Cardinal.{0}) : width μ ≤ cellularity (Space μ) := by
  let f : Iio (pivot μ) → Set (Space μ) := fun x ↦ {x.val}
  have hi : Function.Injective f := fun _ _ he ↦ Subtype.ext (singleton_injective he)
  refine (pivot_size μ).ge.trans ((mk_congr (Equiv.ofInjective f hi)).le.trans
    (mk_le_cellularity (forall_mem_range.mpr fun x ↦
      ⟨isolated x.property, singleton_nonempty _⟩) ?_))
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hn
  exact disjoint_left.mpr fun _ hi hj ↦ hn
    (congrArg f (Subtype.ext ((mem_singleton_iff.mp hi).symm.trans (mem_singleton_iff.mp hj))))

theorem density_eq (μ : Cardinal.{0}) : density (Space μ) = width μ :=
  ((density_le_iff (aleph0_le_width μ)).mpr ⟨_, dense μ, (pivot_size μ).le⟩).antisymm
    ((width_le_cellularity μ).trans (cellularity_le_density _))

theorem cellularity_eq (μ : Cardinal.{0}) : cellularity (Space μ) = width μ :=
  (width_le_cellularity μ).antisymm' ((cellularity_le_density _).trans (density_eq μ).le)

theorem hd_eq (μ : Cardinal.{0}) : hereditaryDensity (Space μ) = width μ := by
  refine le_antisymm ?_ ((density_eq μ).ge.trans (density_le_hereditaryDensity _))
  rw [hereditaryDensity_le_iff (aleph0_le_width μ)]
  intro D
  rcases le_or_gt #D (width μ) with h | h
  · exact (density_le_card _).trans (max_le (aleph0_le_width μ) h)
  have he : #(Space μ) = #D :=
    ((size μ).le.trans (Order.succ_le_iff.mpr h)).antisymm (mk_set_le _)
  obtain ⟨e⟩ := (toronto μ).out D (Cardinal.eq.mp he)
  exact (density_homeomorph e).ge.trans (density_eq μ).le

theorem spread_eq (μ : Cardinal.{0}) : spread (Space μ) = width μ :=
  ((spread_le_hereditaryDensity _).trans (hd_eq μ).le).antisymm
    ((width_le_cellularity μ).trans (cellularity_le_spread _))


theorem network_le (μ : Cardinal.{0}) :
    networkWeight (Space μ) ≤ Order.succ (width μ) := by
  refine (networkWeight_le_card _).trans (max_le ?_ (size μ).le)
  exact (aleph0_le_width μ).trans (Order.le_succ _)

theorem lindelof_eq (μ : Cardinal.{0}) :
    lindelofDegree (Space μ) = Order.succ (width μ) := by
  refine le_antisymm ((lindelofDegree_le_hereditaryLindelof _).trans
    ((hereditaryLindelof_le_networkWeight _).trans (network_le μ))) ?_
  apply Order.succ_le_iff.mpr
  by_contra! hn
  have hc : ⋃₀ range (Iic : Space μ → Set (Space μ)) = Set.univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨Iic x, mem_range_self _, self_mem_Iic⟩
  obtain ⟨V, hv, hm, hcov⟩ := exists_subcover_mk_le_lindelofDegree
    (forall_mem_range.mpr initial_open) hc
  have hi (i : V) : #i.val ≤ width μ := by
    obtain ⟨x, hx⟩ := hv i.property
    rw [← hx]
    exact initial_size x
  have h := Cardinals.mk_iUnion_le_of_bounds (aleph0_le_width μ) (hm.trans hn) hi
  rw [← sUnion_eq_iUnion, hcov, mk_univ, size] at h
  exact (Order.lt_succ _).not_ge h

theorem hl_eq (μ : Cardinal.{0}) :
    hereditaryLindelof (Space μ) = Order.succ (width μ) :=
  ((hereditaryLindelof_le_networkWeight _).trans (network_le μ)).antisymm
    ((lindelof_eq μ).ge.trans (lindelofDegree_le_hereditaryLindelof _))

theorem network_eq (μ : Cardinal.{0}) :
    networkWeight (Space μ) = Order.succ (width μ) :=
  (network_le μ).antisymm ((hl_eq μ).ge.trans (hereditaryLindelof_le_networkWeight _))

/-- Three different cardinal levels occur in a single Toronto space. -/
theorem cardinal_profile (μ : Cardinal.{0}) :
    extent (Space μ) = bound μ ∧ cellularity (Space μ) = width μ ∧
    density (Space μ) = width μ ∧ hereditaryDensity (Space μ) = width μ ∧
    spread (Space μ) = width μ ∧ lindelofDegree (Space μ) = Order.succ (width μ) ∧
    hereditaryLindelof (Space μ) = Order.succ (width μ) ∧
    networkWeight (Space μ) = Order.succ (width μ) :=
  ⟨extent_eq μ, cellularity_eq μ, density_eq μ, hd_eq μ, spread_eq μ, lindelof_eq μ,
    hl_eq μ, network_eq μ⟩

end

end TopologyByExample.DeletionToronto
