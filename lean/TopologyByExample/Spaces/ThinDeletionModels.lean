/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionPlane
public import TopologyByExample.Spaces.ThinDeletionLargeGDelta
public import TopologyByExample.Spaces.DeletionMetric
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Common hypotheses for the Polish examples

The four originals are crowded uncountable Polish spaces. Each
is bihomogeneous and countable dense homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal PolishSpaces

theorem torus_perfect : PerfectSpace (Circle × Circle) := by
  have := Circle.nontrivial
  infer_instance

theorem torus_polish : PolishSpace (Circle × Circle) := by
  let := metrizableSpaceMetric (Circle × Circle)
  infer_instance

theorem torus_large : Uncountable (Circle × Circle) := by
  have := torus_perfect
  refine CountableDeletion.uncountable ?_
  rintro ⟨x, hx⟩
  exact dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x) hx

theorem plane_noncompact : ¬CompactSpace (ℝ × ℝ) :=
  not_compactSpace_iff.mpr inferInstance

theorem baire_perfect : PerfectSpace (ℕ → ℕ) := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  rw [← mem_closure_iff_nhdsWithin_neBot]
  exact (dense_compl_singleton_iff_not_open.mpr
    (fun h ↦ CountableDeletion.power_crowded ⟨x, h⟩)) x

theorem cantor_large : Uncountable Cantor := by
  rw [← aleph0_lt_mk_iff, cantor_size]
  exact aleph0_lt_continuum

theorem baire_large : Uncountable (ℕ → ℕ) :=
  CountableDeletion.uncountable CountableDeletion.power_crowded

theorem plane_bihomogeneous : BihomogeneousSpace (ℝ × ℝ) :=
  have := plane_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

theorem torus_bihomogeneous : BihomogeneousSpace (Circle × Circle) :=
  have := torus_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

theorem cantor_bihomogeneous : BihomogeneousSpace Cantor :=
  have := cantorSet_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

theorem baire_bihomogeneous : BihomogeneousSpace (ℕ → ℕ) :=
  have := baireSpace_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

end TopologyByExample.ThinDeletion
