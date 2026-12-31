/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeThreeCompact
public import TopologyByExample.Theorems.FrechetCompact
public import TopologyByExample.Theorems.KOneHausdorff
public import TopologyByExample.Theorems.SparseTwin047

/-!
# Sequences near compact sets of countable character

We introduce a local condition on sequences that holds in regular
countably compact spaces. Shrinking an open set on a given compact
set will supply the condition in preregular spaces of pointwise
countable type. A compact test also yields α₄ in the k₁-Hausdorff case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X : Type*} [TopologicalSpace X]

/-- A diagonal selection from the neighbourhoods must cluster in U. -/
def Clusters (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : ℕ → Set X, Antitone V ∧ (∀ n, V n ∈ 𝓝 x) ∧
    ∀ a : ℕ → X, (∀ n, a n ∈ V n) → ∃ z ∈ U, MapClusterPt z atTop a

/-- A closed neighbourhood inside U suffices. -/
theorem clusters_regular [RegularSpace X] [CountablyCompactSpace X] : Clusters X := by
  intro U hu x hx
  obtain ⟨F, hf, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
  refine ⟨fun _ ↦ F, antitone_const, fun _ ↦ hf, fun a ha ↦ ?_⟩
  obtain ⟨z, hz, h⟩ := (CountablyCompactSpace.isCountablyCompact_univ.of_isClosed_subset
    hc (subset_univ _)).seq_clusterPt a (Eventually.of_forall ha)
  exact ⟨z, hs hz, h⟩

/-- Shrink a neighbourhood on a compact subspace, using preregularity. -/
theorem shrink [R1Space X] {K U : Set X} (hk : IsCompact K) (hu : IsOpen U)
    {x : X} (hx : x ∈ U) : ∃ V ∈ 𝓝 x, K ∩ closure V ⊆ U := by
  have hs : closure (K \ U) ⊆ Uᶜ := closure_minimal (fun _ hy ↦ hy.2) hu.isClosed_compl
  have hd : Disjoint {x} (closure (K \ U)) := disjoint_singleton_left.mpr fun h ↦ hs h hx
  obtain ⟨V, W, hv, hw, hxv, hkw, hd⟩ := SeparatedNhds.of_isCompact_isCompact_isClosed
    isCompact_singleton (hk.diff hu).closure isClosed_closure hd
  refine ⟨V, hv.mem_nhds (hxv rfl), fun y hy ↦ ?_⟩
  by_contra hny
  exact disjoint_left.mp (hd.closure_left hw) hy.2 (hkw (subset_closure ⟨hy.1, hny⟩))

/-- For the α₄ consequence it is enough that compact subspaces be Hausdorff,
even in the absence of preregularity. -/
theorem four_of_type [CompactTests.KOneHausdorff X] [FrechetUrysohnSpace X]
    (h : PointwiseCountableType X) : Space .four X := by
  refine of_pointwise_compact h fun K hk ↦ ?_
  have := isCompact_iff_compactSpace.mp hk
  have := CompactTests.KOneHausdorff.regular K hk
  have : FrechetUrysohnSpace K := IsEmbedding.subtypeVal.isInducing.frechetUrysohnSpace
  exact StronglyFrechetUrysohn.of_countablyCompact.alphaFour

end TopologyByExample.Alpha.CompactProducts
