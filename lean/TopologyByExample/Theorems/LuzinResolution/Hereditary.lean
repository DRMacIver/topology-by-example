/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.ZeroLayers
public import TopologyByExample.Theorems.LuzinResolution.Partition
public import TopologyByExample.Theorems.LuzinResolution.Model
public import TopologyByExample.Theorems.LuzinResolution.Perfect
public import TopologyByExample.Theorems.LuzinResolution.SlabDimension
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.LocalAtTarget
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Tactic.NormNum

/-!
# The hereditary dimension bound for thin sets of sites

All subspaces of these resolutions have covering dimension at most
three. Every subspace containing the positive part attains the bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {Y : Type*} [TopologicalSpace Y]

/-- In a thin resolution, even nonclosed subspaces have covering
dimension at most three. -/
theorem Thin.subdimension (h : Thin E) {f : Y → Space E} (hf : IsEmbedding f) :
    CoveringDimLe Y 3 := by
  have := h.perfect
  have : HereditarilyLindelofSpace (Space E) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have := hf.isInducing.completelyNormalSpace
  obtain ⟨A, hc, hz⟩ := ZeroLayers.cover E
  refine ZeroLayers.dimension (fun i ↦ f ⁻¹' A i) ?_ ?_ ?_
  · rw [← preimage_iUnion, hc, preimage_univ]
  · intro i
    exact isLindelof_iff_lindelofSpace.mp
      (hf.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _))
  intro i
  exact ((A i).restrictPreimage_isInducing hf.isInducing).hasSmallInductiveDimensionLT (hz i)

/-- Each model contains a closed three-cube. -/
theorem Model.cube (A : Model E Y) :
    ∃ f : (Fin 3 → I) → Y, IsClosedEmbedding f := by
  obtain ⟨e⟩ := slab_cube E (r := 1/2) (by constructor <;> norm_num)
  have hi : IsEmbedding (Subtype.val ∘ e) := IsEmbedding.subtypeVal.comp e.isEmbedding
  have hj := hi.codRestrict (range A.map) fun x ↦ A.covers _ <|
    (show (0 : ℝ) < 1/2 by norm_num).trans_le (e x).property
  have hk := A.embed.toHomeomorph.symm.isEmbedding.comp hj
  have := A.embed.t2Space
  exact ⟨_, hk.continuous.isClosedEmbedding hk.injective⟩

/-- In a thin resolution the dimension of any model is exactly three. -/
theorem Model.dimension (A : Model E Y) (h : Thin E) (n : ℕ) :
    CoveringDimLe Y n ↔ 3 ≤ n := by
  refine ⟨fun hd ↦ ?_, fun hn ↦ (h.subdimension A.embed).mono hn⟩
  obtain ⟨f, hf⟩ := A.cube
  by_contra! hn
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval 2
    ((PolishSpaces.coveringDimLe_of_isClosedEmbedding hf hd).mono (Nat.le_of_lt_succ hn))

/-- In a thin resolution every subspace has dimension at most three,
and those containing all positive heights have dimension exactly three. -/
theorem Thin.subspace_dimensions (h : Thin E) :
    (∀ S : Set (Space E), CoveringDimLe S 3) ∧
      ∀ S : Set (Space E), {p | 0 < v p} ⊆ S → ∀ n, CoveringDimLe S n ↔ 3 ≤ n :=
  ⟨fun _ ↦ h.subdimension IsEmbedding.subtypeVal, fun _ hS n ↦
    Model.dimension ⟨Subtype.val, IsEmbedding.subtypeVal, fun p hp ↦ ⟨⟨p, hS hp⟩, rfl⟩⟩ h n⟩

end TopologyByExample.LuzinResolution
