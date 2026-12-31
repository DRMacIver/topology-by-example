/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Differences
public import TopologyByExample.OpenProblems.Resolved.FrechetGroups.Products
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.GroupCellularity

/-!
# Precompact sequential groups under the index-test dichotomy

Every countable set generates a countable precompact subgroup, which the
index-test dichotomy makes metrizable. Thus countable tightness suffices
to make the ambient group Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Precompactness is hereditary to subgroups. -/
public theorem subgroup_precompact (hp : IsPrecompactGroup G) (H : Subgroup G) :
    IsPrecompactGroup H := by
  classical
  have : IsTopologicalGroup G := hp.1
  refine ⟨inferInstance, fun U ho h1 ↦ ?_⟩
  have hn := ho.mem_nhds h1
  rw [nhds_subtype_eq_comap] at hn
  obtain ⟨V, hv, hsub⟩ := mem_comap.mp hn
  obtain ⟨W, hw, -, hinv, hmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hv
  obtain ⟨A, ha⟩ := hp.2 (interior W) isOpen_interior (mem_interior_iff_mem_nhds.mpr hw)
  choose! y hy using fun g : G ↦ fun h : ∃ z : H, g⁻¹ * z.val ∈ W ↦ h
  refine ⟨A.image y, eq_univ_of_forall fun x ↦ ?_⟩
  have hx : x.val ∈ ⋃ g ∈ A, (fun z ↦ g * z) '' interior W := ha.symm ▸ mem_univ _
  obtain ⟨g, hg, z, hz, he⟩ := mem_iUnion₂.mp hx
  have hgx : g⁻¹ * x.val ∈ W := by rw [← he]; simpa using interior_subset hz
  have hgy : (g⁻¹ * (y g).val)⁻¹ ∈ W := by
    simpa only [hinv] using inv_mem_inv.mpr (hy g ⟨x, hgx⟩)
  refine mem_iUnion₂.mpr ⟨y g, Finset.mem_image.mpr ⟨g, hg, rfl⟩,
    (y g)⁻¹ * x, hsub ?_, mul_inv_cancel_left _ _⟩
  change (y g).val⁻¹ * x.val ∈ V
  simpa [mul_assoc] using hmul (mul_mem_mul hgy hgx)

/-- A pseudocompact group is precompact. -/
public theorem precompact_of_pseudocompact [IsTopologicalGroup G] [PseudocompactSpace G] :
    IsPrecompactGroup G := by
  refine ⟨inferInstance, fun U ho h1 ↦ ?_⟩
  obtain ⟨A, ha⟩ := GroupCellularity.finite_cover U ho ⟨1, h1⟩
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨a, h, hx⟩ := ha x
  exact mem_iUnion₂.mpr ⟨a, h, a⁻¹ * x, hx, mul_inv_cancel_left _ _⟩

/-- In a precompact sequential Hausdorff group the index-test dichotomy
gives the Fréchet–Urysohn property. -/
public theorem StrongDichotomy.frechet_of_precompact (h : StrongDichotomy)
    [T2Space G] [SequentialSpace G] (hp : IsPrecompactGroup G) : FrechetUrysohnSpace G := by
  have : IsTopologicalGroup G := hp.1
  have : CountablyTightSpace G := CompactHausdorff.sequential_countablyTight
  apply frechet_of_countable_subspaces
  intro S hc
  let H := Subgroup.closure S
  have : Countable H := countable_generated hc
  have : MetrizableSpace H := OrderTwo.metrizable_of_precompact h (subgroup_precompact hp H)
  have : MetrizableSpace S := (IsEmbedding.inclusion
    (show S ⊆ (H : Set G) from Subgroup.subset_closure)).metrizableSpace
  infer_instance

/-- In particular, this applies to every pseudocompact sequential group. -/
public theorem StrongDichotomy.frechet_of_pseudocompact (h : StrongDichotomy)
    [IsTopologicalGroup G] [T2Space G] [SequentialSpace G] [PseudocompactSpace G] :
    FrechetUrysohnSpace G :=
  h.frechet_of_precompact precompact_of_pseudocompact

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
