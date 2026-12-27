/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphCompact
public import TopologyByExample.Spaces.JonesGraphOrder
public import TopologyByExample.Theorems.CDHBernsteinGrid
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures

/-!
# Compactness, cuts and dimension of Jones graphs

The first coordinate separates any two points and its range is
the whole line. Deleting one fibre gives a cut, and deleting the
fibres over the rationals leaves a totally disconnected subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Theorems.DispersionSetOnlyMainClosures Cardinal

namespace Example

variable (A : Example)

theorem cut : CutPointSpace A.graph where
  cut x := by
    intro h
    obtain ⟨a, ha⟩ := exists_lt (A.axis x)
    obtain ⟨b, hb⟩ := exists_gt (A.axis x)
    obtain ⟨y, rfl⟩ := A.axis.surjective a
    obtain ⟨z, rfl⟩ := A.axis.surjective b
    have hy : y ∉ ({x} : Set A.graph) := fun he ↦ ha.ne (congrArg A.axis he)
    have hz : z ∉ ({x} : Set A.graph) := fun he ↦ hb.ne' (congrArg A.axis he)
    obtain ⟨w, hw, he⟩ := h.intermediate_value hy hz A.continuous_axis.continuousOn
      (show A.axis x ∈ Icc (A.axis y) (A.axis z) from ⟨ha.le, hb.le⟩)
    exact hw (A.axis.injective he)

theorem dispersion : HasCountableDispersionSet A.graph :=
  hasCountableDispersionSet_of_continuous_injective A.continuous_axis A.axis.injective
    hasCountableDispersionSet_real

theorem nowhere : NowhereLocallyCompactSpace A.graph := by
  refine ⟨fun K hk ↦ ?_⟩
  by_contra hn
  have ht := A.open_card isOpen_interior (ne_empty_iff_nonempty.mp hn)
  exact aleph0_lt_continuum.not_ge
    (ht.symm.trans_le (le_aleph0_iff_set_countable.mpr
      ((A.compact_countable K hk).mono interior_subset)))

theorem punctiform : PunctiformSpace A.graph := by
  refine ⟨fun K hk hc ↦ ?_⟩
  have bound (x y) (hx : x ∈ K) (hy : y ∈ K) : A.axis y ≤ A.axis x := by
    apply Cardinal.Real.Ioo_countable_iff.mp
    apply ((A.compact_countable K hk).image A.axis).mono
    intro t ht
    exact hc.intermediate_value hx hy A.continuous_axis.continuousOn (Ioo_subset_Icc_self ht)
  exact fun x hx y hy ↦ A.axis.injective ((bound y x hy hx).antisymm (bound x y hx hy))

theorem dimension : DimAtMostOneSpace A.graph := by
  have := A.punctiform
  exact CDHBernstein.planar IsEmbedding.subtypeVal

end Example

end TopologyByExample.JonesGraph
