/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionExtent

/-!
# Hereditary density of the restricted refinements

Take up to one successor cardinal of points in each member
of a countable original base. The lower bounds come from
tightness below the continuum and spread at the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem density_upper [SecondCountableTopology X] :
    hereditaryDensity (Space X κ) ≤ Order.succ (max ℵ₀ κ) := by
  have hk : ℵ₀ ≤ Order.succ (max ℵ₀ κ) := (le_max_left _ _).trans (Order.le_succ _)
  refine (hereditaryDensity_le_iff hk).mpr fun S ↦ (density_le_iff hk).mpr ?_
  let p : S → X := fun x ↦ toBase x.val
  have hi : Injective p := toBase.injective.comp Subtype.val_injective
  obtain ⟨B, hb, -, he⟩ := exists_countable_basis X
  choose D hD hc ht using fun V : B ↦ clip (p ⁻¹' V.val) (max ℵ₀ κ)
  refine ⟨⋃ V, D V, ?_, (mk_iUnion_le D).trans (Cardinal.mul_le_of_le hk
    ((le_aleph0_iff_set_countable.mpr hb).trans hk) (ciSup_le' hc))⟩
  rw [dense_iff_inter_open]
  rintro W hw ⟨x, hx⟩
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨V, hv, hxv, E, hE, hn, h⟩ := IdealRefinement.mem_nhds_iff.mp
    (hu.mem_nhds (show x.val ∈ U from hx))
  obtain ⟨T, hit, hxT, hs⟩ := he.exists_subset_of_mem_open hxv hv
  have hh := ht ⟨T, hit⟩ (p ⁻¹' E)
    ((mk_preimage_of_injective p _ hi).trans (mem_ideal.mp hE).2)
  obtain ⟨y, hy, hy'⟩ := not_subset.mp (fun hsub ↦ hn (hh hsub (a := x) hxT))
  exact ⟨y, h ⟨hs (hD _ hy), hy'⟩, mem_iUnion.mpr ⟨_, hy⟩⟩

theorem density [PolishSpace X] [Uncountable X] :
    hereditaryDensity (Space X κ) = min (Order.succ (max ℵ₀ κ)) 𝔠 := by
  refine (le_min density_upper ((hereditaryDensity_le_card _).trans_eq card_eq)).antisymm ?_
  rcases lt_or_ge κ 𝔠 with h | h
  · exact (min_le_left _ _).trans ((tightness_below h).ge.trans
      (tightness_le_hereditaryDensity _))
  have hs := le_min (h.trans (le_max_right ℵ₀ κ)) le_rfl
  exact (min_le_right _ _).trans ((hs.trans extent_lower).trans
    ((extent_le_spread _).trans (spread_le_hereditaryDensity _)))

end TopologyByExample.ThinDeletion
