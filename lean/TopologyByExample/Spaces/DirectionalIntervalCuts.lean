/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCompact
public import TopologyByExample.Spaces.DirectionalIntervalPaths
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Cut points and injective paths in a directional interval

The ordinary point over a level separates the two open sides. A path
that returns to a given level must retrace an ordinary point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Connected subsets which pass a level must contain its ordinary label. -/
theorem ordinary_mem {S : Set Point} (hs : IsPreconnected S) {u v : Point}
    (hu : u ∈ S) (hv : v ∈ S) {t : ℝ} (hut : coord u < t) (htv : t < coord v) :
    ordinary t ∈ S := by
  by_contra hn
  have hcover : S ⊆ sector (left t) ∪ sector (right t) := by
    intro z hz
    rcases lt_trichotomy (coord z) t with h | h | h
    · exact Or.inl (Or.inr h)
    · subst t
      cases z with
      | left _ => exact Or.inl (mem_sector _)
      | right _ => exact Or.inr (mem_sector _)
      | ordinary _ => exact (hn hz).elim
    exact Or.inr (Or.inr h)
  obtain ⟨z, -, hl, hr⟩ := hs _ _ (isOpen_sector _) (isOpen_sector _) hcover
    ⟨u, hu, Or.inr hut⟩ ⟨v, hv, Or.inr htv⟩
  rcases hl with rfl | hl <;> rcases hr with he | hr
  · cases he
  · exact lt_irrefl t hr
  · subst z
    exact lt_irrefl t hl
  exact lt_asymm (show coord z < t from hl) hr

/-- Every injective path has injective real projection. A repeated coordinate
would force two visits to the same ordinary point. -/
theorem coord_injective {f : I → Point} (hc : Continuous f) (hi : Function.Injective f) :
    Function.Injective (coord ∘ f) := by
  suffices key : ∀ s t : I, s < t → coord (f s) ≠ coord (f t) by
    intro s t he
    exact le_antisymm (not_lt.mp fun h ↦ key t s h he.symm)
      (not_lt.mp fun h ↦ key s t h he)
  intro s t hst he
  obtain ⟨m, ⟨hsm, hmt⟩, hm⟩ := (Ioo_infinite hst).exists_notMem_finite
    ((finite_fibre (coord (f s))).preimage hi.injOn)
  have h₁ := isPreconnected_Icc.image f (s := Icc s m) hc.continuousOn
  have h₂ := isPreconnected_Icc.image f (s := Icc m t) hc.continuousOn
  have hs := mem_image_of_mem f (left_mem_Icc.mpr hsm.le)
  have ht := mem_image_of_mem f (right_mem_Icc.mpr hmt.le)
  have hm₁ := mem_image_of_mem f (right_mem_Icc.mpr hsm.le)
  have hm₂ := mem_image_of_mem f (left_mem_Icc.mpr hmt.le)
  have key {c : ℝ} (hcm : coord (f m) ≠ c) (hc₁ : ordinary c ∈ f '' Icc s m)
      (hc₂ : ordinary c ∈ f '' Icc m t) : False := by
    obtain ⟨u, hu, he₁⟩ := hc₁
    obtain ⟨v, hv, he₂⟩ := hc₂
    obtain rfl : u = v := hi (he₁.trans he₂.symm)
    obtain rfl := hu.2.antisymm hv.1
    exact hcm (congrArg coord he₁)
  rcases lt_or_gt_of_ne (show coord (f m) ≠ coord (f s) from hm) with h | h
  · obtain ⟨c, hmc, hcs⟩ := exists_between h
    exact key hmc.ne (ordinary_mem h₁ hm₁ hs hmc hcs)
      (ordinary_mem h₂ hm₂ ht hmc (hcs.trans_eq he))
  obtain ⟨c, hsc, hcm⟩ := exists_between h
  exact key hcm.ne' (ordinary_mem h₁ hs hm₁ hsc hcm)
    (ordinary_mem h₂ ht hm₂ (he.symm.trans_lt hsc) hcm)

/-- Blocks are open and path connected. -/
instance : LocallyPathConnectedSpace Point where
  path_connected_basis x := by
    rw [hasBasis_self]
    intro U hu
    obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨B, hb, h⟩ := Block.refine_open hv hx
    exact ⟨B.carrier, B.isOpen.mem_nhds hb, B.isPathConnected, h.trans hs⟩

instance : LocallyPathConnectedSpace Space :=
  (isOpen_segment zero_lt_one).locallyPathConnectedSpace

instance : PathConnectedSpace Space :=
  isPathConnected_iff_pathConnectedSpace.mp Block.unit.isPathConnected

end TopologyByExample.DirectionalInterval
