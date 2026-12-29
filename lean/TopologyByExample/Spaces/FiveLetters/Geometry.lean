/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Fibre
public import TopologyByExample.Spaces.FiveLetters.Universal
public import TopologyByExample.Theorems.FlatBundle.Euler
public import TopologyByExample.Spaces.Octagon.Manifold
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# The geometry of the five-letter surface bundle

The total space is a compact twenty-six-dimensional manifold. The
product cells in the fibre give a finite CW structure upstairs over
the cells of the octagon, and the cell count gives the Euler number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon

attribute [local instance] Octagon.cw

theorem compact : CompactSpace Space :=
  FlatBundle.compact base_cover fibre_paved

theorem hausdorff : T2Space Space :=
  FlatBundle.t2 (F := Fibre) base_cover

theorem finite_and_euler : CWComplexSpace Space ∧ HasEuler Space (-4096) :=
  FlatBundle.finite base_cover fibre_paved degree_invariant Octagon.euler fibre_euler

theorem cw : CWComplexSpace Space := finite_and_euler.1

theorem euler : HasEuler Space (-4096) := finite_and_euler.2

theorem not_eulerCharacteristicZero : ¬ EulerCharacteristicZeroSpace Space :=
  fun h ↦ (by decide : (-4096 : ℤ) ≠ 0) (euler.zero_iff.mp h)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {n : ℕ} {x : X}

theorem pull_chart (hf : IsLocalHomeomorph f) (h : Chart n (f x)) : Chart n x := by
  obtain ⟨e, he, rfl⟩ := hf x
  obtain ⟨d, hd⟩ := h
  exact ⟨e.trans d, he, hd⟩

theorem push_chart (hf : IsLocalHomeomorph f) (h : Chart n x) : Chart n (f x) := by
  obtain ⟨e, he, rfl⟩ := hf x
  obtain ⟨d, hd⟩ := h
  refine ⟨e.symm.trans d, e.map_source he, ?_⟩
  change e.symm (e x) ∈ d.source
  rwa [e.left_inv he]

theorem chart (z : Space) : Chart 26 z := by
  have hp := FlatBundle.cover (F := Fibre) base_cover
  obtain ⟨⟨u, y⟩, rfl⟩ := hp.surjective z
  have hu : Chart 6 u := pull_chart base_cover.isLocalHomeomorph (Octagon.chart u.proj)
  exact push_chart hp.isLocalHomeomorph (Chart.product hu (fibre_chart y))

theorem fixed : LocalModels.Fixed false Space := ⟨26, chart⟩

theorem homogeneous : HomogeneousSpace Space := by
  have := hausdorff
  have := path_connected
  exact LocalModels.homogeneous fixed

end TopologyByExample.FiveLetters
