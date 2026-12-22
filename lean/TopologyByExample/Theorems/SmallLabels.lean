/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCover
public import TopologyByExample.Theorems.SmallMotion
public import TopologyByExample.Theorems.SmallStabilizers
public import TopologyByExample.Theorems.SmallCoherent
import TopologyByExample.Theorems.SmallContraction
import TopologyByExample.Theorems.SmallHull

/-!
# Countable homogeneous classifying spaces

Within the upper labellings keep representatives for the motions, the
finite tests for open stabilizers, and the contractions. For finite label
groups also retain generators of pairwise intersections of least open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UpperLabels

variable {G : Type} [Group G]

/-- The properties preserved simultaneously in the subspace. -/
structure SmallModel (S : Set (Space G)) : Prop where
  /-- Only countably many orbits are needed. -/
  countable : Countable S
  /-- The motions restrict to the smaller space. -/
  homogeneous : HomogeneousSpace S
  /-- The compact-open topology is a group topology. -/
  compactOpen : CompactOpenHomeoGroup S
  /-- For finite groups, intersections of compact saturated sets are compact. -/
  coherent : Finite G → CoherentSpace S
  /-- Paths descend from the covering space. -/
  connected : PathConnectedSpace S
  /-- All higher homotopy groups vanish. -/
  aspherical : AsphericalSpace S
  /-- Lifting loops identifies the fundamental group. -/
  group : ∀ x : S, Nonempty (G ≃* FundamentalGroup S x)

private theorem optional_coherence :
    ∃ R : Finset (Space G) → Set (Space G), (∀ F, (R F).Countable) ∧
      ∀ S : Set (Space G), (∀ F : Finset (Space G), (F : Set (Space G)) ⊆ S → R F ⊆ S) →
        Finite G → CoherentSpace S := by
  by_cases h : Finite G
  · obtain ⟨R, hc, hr⟩ := coherent_operation (G := G)
    exact ⟨R, hc, fun S hs _ ↦ hr S hs⟩
  exact ⟨fun _ ↦ ∅, fun _ ↦ countable_empty, fun _ _ hf ↦ (h hf).elim⟩

/-- Countable nontrivial groups admit countable homogeneous aspherical models. -/
theorem small_model (G : Type) [Group G] [Nontrivial G] [Countable G] :
    ∃ S : Set (Space G), SmallModel S := by
  obtain ⟨M, hm, m⟩ := motion_operation (G := G)
  obtain ⟨A, ha, a⟩ := stabilizer_operation (G := G)
  obtain ⟨C, hc, c⟩ := contraction_operation (G := G)
  obtain ⟨D, hd, d⟩ := optional_coherence (G := G)
  obtain ⟨S, -, hs, h⟩ := countable_hull countable_empty
    (fun F ↦ (M F ∪ A F) ∪ (C F ∪ D F))
    fun F ↦ ((hm F).union (ha F)).union ((hc F).union (hd F))
  obtain ⟨hp, has, hg⟩ := small_cover S (c S fun F hf _ hx ↦ h F hf (.inr (.inl hx)))
  exact ⟨S, hs.to_subtype, m S (fun F hf _ hx ↦ h F hf (.inl (.inl hx))),
    a S (fun F hf _ hx ↦ h F hf (.inl (.inr hx))),
    d S (fun F hf _ hx ↦ h F hf (.inr (.inr hx))), hp, has, hg⟩

end TopologyByExample.UpperLabels
