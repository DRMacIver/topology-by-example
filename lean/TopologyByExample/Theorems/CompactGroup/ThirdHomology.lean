/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Model
public import TopologyByExample.Spaces.CWGMVAxes
public import Mathlib.Geometry.Manifold.ChartedSpace
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import TopologyByExample.Theorems.RootCount.Dimension
import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.CompactSimple
import TopologyByExample.Theorems.CompactGroup.Faithful
import TopologyByExample.Theorems.CompactGroup.Dimensions
import TopologyByExample.Theorems.SevenSphere.Characters

/-!
# Obstruction to a topological group in dimension 42

A compact connected matrix group with trivial complex characters and cyclic
third integral homology cannot have dimension 42. On an abstract compact
simply connected manifold the chart dimension transfers to a faithful
matrix model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Module
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample

open MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

/-- With cyclic third homology and trivial characters, dimension 42 is impossible. -/
theorem MaltsevCompact.Lie.Model.finrank_ne_forty_two
    {G : Type} [TopologicalSpace G] [Group G] [CompactSpace G] [ConnectedSpace G]
    {ι : Type} [Fintype ι] [DecidableEq ι] (R : Model G ι)
    (hχ : ∀ χ : G →* ℂ, Continuous χ → ∀ g, χ g = 1)
    (h : IsAddCyclic (CWGMV.H G 3)) : finrank ℝ R.group.alg ≠ 42 := by
  intro he
  have := R.simple_of_cyclic hχ h (by omega)
  exact RootCount.finrank_ne_forty_two (L := R.group.cxLie) (R.group.cx_finrank.trans he)

/-- A compact simply connected Hausdorff manifold of positive dimension and finite
covering dimension has an infinite-order third homology class if it carries a
compatible group structure. -/
theorem CompactGroup.third_contains_int_of_chart
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [FiniteDimensionalSpace X]
    [SimplyConnectedSpace X] [ChartedSpace F X]
    (hd : 0 < finrank ℝ F) (h : AdmitsTopologicalGroupStructure X) :
    ∃ f : ℤ →ₗ[ℤ] CWGMV.H X 3, Function.Injective f := by
  obtain ⟨_, _⟩ := h
  have : LocallyPathConnectedSpace X := ChartedSpace.locallyPathConnectedSpace F X
  obtain ⟨ι, _, _, ⟨R⟩⟩ := faithful_model (G := X)
  exact R.third_contains_int (fun _ hχ ↦ SevenSphere.character_trivial hχ)
    (by rwa [R.finrank_eq_of_chart _ (mem_chart_source F (1 : X))])

/-- A compact simply connected Hausdorff 42-manifold of finite covering dimension
with cyclic third integral homology cannot carry a compatible group structure. -/
theorem CompactGroup.not_group_of_forty_two_chart
    {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [FiniteDimensionalSpace X]
    [SimplyConnectedSpace X] [ChartedSpace F X]
    (hd : finrank ℝ F = 42) (h : IsAddCyclic (CWGMV.H X 3)) :
    ¬AdmitsTopologicalGroupStructure X := by
  rintro ⟨_, _⟩
  have : LocallyPathConnectedSpace X := ChartedSpace.locallyPathConnectedSpace F X
  obtain ⟨ι, _, _, ⟨R⟩⟩ := faithful_model (G := X)
  exact R.finrank_ne_forty_two (fun _ hχ ↦ SevenSphere.character_trivial hχ) h
    ((R.finrank_eq_of_chart _ (mem_chart_source F (1 : X))).trans hd)

end TopologyByExample
