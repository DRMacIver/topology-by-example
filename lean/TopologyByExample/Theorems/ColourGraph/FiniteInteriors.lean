/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Empty compact interiors in crowded anticompact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- A finite set with nonempty interior gives an isolated point in
every T₀ space. -/
theorem isolated_of_finite_interior {K : Set X} (hk : K.Finite)
    (hi : (interior K).Nonempty) : HasIsolatedPoint X := by
  let F := {U : Set X | U ⊆ K ∧ IsOpen U ∧ U.Nonempty}
  have hf : F.Finite := hk.powerset.subset fun _ hu ↦ hu.1
  obtain ⟨U,hu⟩ := hf.exists_minimal ⟨_,interior_subset,isOpen_interior,hi⟩
  obtain ⟨x,hx⟩ := hu.prop.2.2
  have ha (V : Set X) (hv : IsOpen V) (hn : (U ∩ V).Nonempty) : U ⊆ V := by
    have h : U ⊆ U ∩ V := hu.le_of_le
      ⟨inter_subset_left.trans hu.prop.1,hu.prop.2.1.inter hv,hn⟩ inter_subset_left
    exact h.trans inter_subset_right
  have he : U = {x} := by
    refine eq_singleton_iff_unique_mem.mpr ⟨hx,fun y hy ↦ ?_⟩
    by_contra hne
    obtain ⟨V,hv,(⟨h1,h2⟩ | ⟨h1,h2⟩)⟩ := exists_isOpen_xor_mem hne
    · exact h2 (ha _ hv ⟨y,hy,h1⟩ hx)
    exact h2 (ha _ hv ⟨x,hx,h1⟩ hy)
  exact ⟨x,he ▸ hu.prop.2.1⟩

/-- Every crowded anticompact T₀ space is nowhere locally compact. -/
theorem nowhere_locally_compact [AnticompactSpace X] (hi : ¬ HasIsolatedPoint X) :
    NowhereLocallyCompactSpace X :=
  ⟨fun _ hk ↦ not_nonempty_iff_eq_empty.mp fun h ↦
    hi (isolated_of_finite_interior (AnticompactSpace.finite_of_isCompact _ hk) h)⟩

end TopologyByExample.ColourGraph
