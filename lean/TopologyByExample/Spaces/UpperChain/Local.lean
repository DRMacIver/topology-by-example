/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperChain.Base
public import TopologyByExample.Theorems.CompactOpenSaturatedCover
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.TinyBundle060

/-!
# Subspaces and homeomorphisms below a Scott chain

A nontrivial Hausdorff subspace cannot meet the chain. If the original
space is compact Hausdorff, the homeomorphism groups of the two pieces
control the compact-open topology on the combined space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperChain

variable {K : Type} [TopologicalSpace K]

local notation "ι₀" => Point.lower (K := K)
local notation "ι₁" => Point.upper (K := K)

/-- Every point of the chain is comparable with every other point. -/
theorem comparable (u : NatTopScottSpace) (v : Point K) : ι₁ u ⤳ v ∨ v ⤳ ι₁ u := by
  cases v with
  | lower x => exact .inl (upper_specializes_lower u x)
  | upper x =>
    rcases le_total x.val u.val with h | h
    · exact Or.inl (upperEmbedding.isInducing.specializes_iff.mpr
        (specLE_iff_specializes.mp (NatTopScottSpace.specLE_iff.mpr h)))
    · exact Or.inr (upperEmbedding.isInducing.specializes_iff.mpr
        (specLE_iff_specializes.mp (NatTopScottSpace.specLE_iff.mpr h)))

/-- Any copy of βℕ lies entirely in the original space. -/
theorem noBeta (h : ¬ContainsBetaNat K) : ¬ContainsBetaNat (Point K) := by
  intro hh
  obtain ⟨f, hf⟩ := hh.out
  apply h
  apply lift_betaNat lowerEmbedding.isEmbedding hf
  intro z
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  obtain ⟨w, hw⟩ := exists_ne z
  cases he : f z with
  | lower x => exact mem_range_self _
  | upper x =>
    have hc := comparable x (f w)
    rw [← he] at hc
    rcases hc with hc | hc
    · exact (hw (hf.isInducing.specializes_iff.mp hc).eq.symm).elim
    · exact (hw (hf.isInducing.specializes_iff.mp hc).eq).elim

/-- The closed lower subspace witnesses failure of pseudoradiality. -/
theorem not_pseudo (h : ¬RadialMore.Pseudo K) : ¬RadialMore.Pseudo (Point K) :=
  fun _ ↦ h (RadialMore.Pseudo.of_closedEmbedding (lowerEmbedding (K := K)))

/-- The compact-open homeomorphism group is controlled by the two invariant parts. -/
theorem compactOpen_of_invariant [CompactOpenHomeoGroup K]
    (inv : ∀ (e : Point K ≃ₜ Point K) (z : Point K), e z ∈ range ι₀ ↔ z ∈ range ι₀) :
    CompactOpenHomeoGroup (Point K) := by
  have : CompactOpenHomeoGroup NatTopScottSpace := compactOpen_of_noetherian
  refine HomeoGroups.compactOpenHomeoGroup_of_saturated_cover lowerEmbedding.isEmbedding
    upperEmbedding.isEmbedding cover (fun h _ ↦ lowerEmbedding.isCompact_preimage h)
    (fun _ _ ↦ NoetherianSpace.isCompact _) inv ?_
  have he : range ι₁ = (range ι₀)ᶜ := by ext z; cases z <;> simp
  intro e z
  rw [he, mem_compl_iff, mem_compl_iff, inv]

/-- A nonempty T₁ lower layer is the set of closed points. -/
theorem compactOpen_of_base [Nonempty K] [T1Space K] [CompactOpenHomeoGroup K] :
    CompactOpenHomeoGroup (Point K) := by
  apply compactOpen_of_invariant
  intro e z
  rw [lower_iff, lower_iff, ← image_singleton, e.isClosed_image]

/-- A compact Hausdorff lower layer has a topological homeomorphism group. -/
theorem compactOpen [Nonempty K] [CompactSpace K] [T2Space K] :
    CompactOpenHomeoGroup (Point K) := by
  have : CompactOpenHomeoGroup K := HomeoGroups.compact_t2_compactOpenHomeoGroup
  exact compactOpen_of_base

end TopologyByExample.UpperChain
