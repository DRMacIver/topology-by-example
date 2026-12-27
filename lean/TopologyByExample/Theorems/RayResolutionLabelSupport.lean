/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionMaps
public import TopologyByExample.Theorems.RayResolutionCompactSets
public import TopologyByExample.Theorems.RayResolutionBasis
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# Countable sets of labels supporting maps

Every Lindelöf subset of a ray space uses only countably many labels.
It is therefore second countable, and every map from a Lindelöf domain
factors through a countable suborder. In particular even a ray space with
uncountably many labels has only metrizable compact Hausdorff subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P Z : Type*} [PartialOrder P] [TopologicalSpace Z] {K : Set (Space P)}

private theorem countable_labels_high (hk : IsLindelof K) {r : ℝ} (hr : 0 < r) :
    (label '' high K r).Countable := by
  obtain ⟨F, hf, hs⟩ := hk.elim_countable_subcover (fun p ↦ region p univ r)
    (fun _ ↦ isOpen_region isOpen_univ hr)
    (fun y _ ↦ mem_iUnion.mpr ⟨y.label, .inl ⟨rfl, trivial⟩⟩)
  apply hf.mono
  rintro _ ⟨y, ⟨hy, ht⟩, rfl⟩
  obtain ⟨p, hp, hm⟩ := mem_iUnion₂.mp (hs hy)
  exact (hm.resolve_right (fun h ↦ ht.not_gt h.2)).1.symm ▸ hp

/-- The labels of any Lindelöf subset are countable. -/
theorem countable_labels (hk : IsLindelof K) : (label '' K).Countable := by
  let F (n : ℕ) := label '' high K (1 / (n + 1 : ℝ))
  have hc (n : ℕ) : (F n).Countable := countable_labels_high hk (by positivity)
  apply (countable_iUnion hc).mono
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const x.pos).exists
  exact mem_iUnion.mpr ⟨n, x, ⟨hx, hn.le⟩, rfl⟩

/-- A subspace is second countable precisely when it uses countably many labels. -/
theorem secondCountable_subspace_iff :
    SecondCountableTopology K ↔ (label '' K).Countable := by
  refine ⟨fun _ ↦ countable_labels (.of_coe), fun h ↦ ?_⟩
  have : Countable (label '' K) := h.to_subtype
  have := secondCountable (P := (label '' K))
  let f := restrictLabels (ContinuousMap.subtypeVal K)
    (A := label '' K) (fun z ↦ mem_image_of_mem label z.property)
  have hf : IsEmbedding f := (IsEmbedding.of_comp_iff
    (isEmbedding_inclusion (label '' K))).mp IsEmbedding.subtypeVal
  exact hf.secondCountableTopology

/-- A subspace is Lindelöf if and only if it is second countable. -/
theorem isLindelof_iff : IsLindelof K ↔ SecondCountableTopology K := by
  refine ⟨fun h ↦ secondCountable_subspace_iff.mpr (countable_labels h), fun _ ↦ ?_⟩
  exact .of_coe

/-- Every compact Hausdorff subspace of the ray space is metrizable. -/
theorem metrizable_of_compact [T2Space K] (hk : IsCompact K) : MetrizableSpace K := by
  have := isCompact_iff_compactSpace.mp hk
  have := isLindelof_iff.mp hk.isLindelof
  infer_instance

/-- A map with Lindelöf domain factors through the rays of a countable suborder. -/
theorem factor_countable [LindelofSpace Z] (f : C(Z, Space P)) :
    ∃ A : Set P, A.Countable ∧ ∃ g : C(Z, Space A), (inclusion A).comp g = f :=
  ⟨_, countable_labels (isLindelof_range f.continuous),
    restrictLabels f (fun z ↦ mem_image_of_mem label (mem_range_self z)), rfl⟩

/-- A ray space is σ-compact precisely when its labels are countable. -/
theorem sigmaCompact_iff : SigmaCompactSpace (Space P) ↔ Countable P := by
  refine ⟨fun _ ↦ countable_of_lindelof, fun _ ↦ ?_⟩
  have : LocallyCompactSpace (Ioi (0 : ℝ)) := isOpen_Ioi.locallyCompactSpace
  apply isSigmaCompact_univ_iff.mp
  have he : (univ : Set (Space P)) = ⋃ p : P, range (ray p) := by
    symm
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.label, ⟨x.height, x.pos⟩, rfl⟩
  rw [he]
  exact isSigmaCompact_iUnion _ fun p ↦ isSigmaCompact_range (isEmbedding_ray p).continuous

end TopologyByExample.RayResolution
