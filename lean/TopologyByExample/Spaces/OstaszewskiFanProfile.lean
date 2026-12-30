/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFanAlpha
public import TopologyByExample.Theorems.OstaszewskiFanDimension
public import TopologyByExample.Spaces.OstaszewskiFanExample
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.CutPoints

/-!
# Further properties of the compact fan

The contraction fixes the apex, and deleting the apex recovers the
cylinder on the base. The example also has small covering dimension
and the strongest of the α-properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open _root_.OnePoint

variable {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Constant multiplication at the apex has a two-sided homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (Fan X) := by
  obtain ⟨H⟩ := pointed (X := X)
  exact CWComplexes.admitsHSpaceStructure_of_strongContractible ∞ H.symm

/-- A disconnected base makes the apex a cut point. -/
theorem apex_cut (h : ¬PreconnectedSpace X) : HasCutPoint (Fan X) := by
  have : ContractibleSpace (Fan X) := contractible
  refine { exists_point := ⟨∞, fun hc ↦ h ⟨?_⟩⟩ }
  have hp : IsPreconnected (univ : Set (X × Height)) := by
    rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image,
      image_univ, ← OnePoint.compl_infty]
    exact hc
  have he : Prod.fst '' (univ : Set (X × Height)) = univ :=
    univ_subset_iff.mp fun x _ ↦ ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), trivial, rfl⟩
  exact he ▸ hp.image Prod.fst continuous_fst.continuousOn

open Ostaszewski OrdinalCombinatorics

variable (h : Diamond)

theorem alphaOne : Alpha.Space .one (Space h) := alpha

theorem dimOne : DimAtMostOneSpace (Space h) := dimension

theorem hSpace : AdmitsHSpaceStructure (Space h) := admitsHSpace

theorem cut : HasCutPoint (Space h) := by
  apply apex_cut
  intro hc
  have : Subsingleton (OstaszewskiSpace h) :=
    subsingleton_of_preconnected_totallyDisconnected
  exact base_uncountable h inferInstance

end TopologyByExample.OstaszewskiFan
