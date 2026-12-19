/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# A distinguished connected summand

Suppose a connected summand occurs just once among the clopen components
of a sum. Every homeomorphism of the sum preserves it. In particular, its
fixed point property for homeomorphisms passes to the sum, and distinct
orbits in the summand stay distinct in the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection

open HomeoGroups

/-- No clopen subspace of `Y` is homeomorphic to `X`. For connected `X` any such
subspace would be a whole connected component of `Y`. -/
@[expose] def MarkerAvoids (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ S : Set Y, IsClopen S → ¬ Nonempty (X ≃ₜ S)

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

namespace MarkerAvoids

variable [ConnectedSpace X]

/-- For a connected second summand it suffices to distinguish the two spaces. -/
theorem of_connected [ConnectedSpace Y] (hne : ¬ Nonempty (X ≃ₜ Y)) : MarkerAvoids X Y := by
  rintro S hs ⟨e⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have hS := hs.eq_univ ⟨_, (e x).property⟩
  subst S
  exact hne ⟨e.trans (Homeomorph.Set.univ Y)⟩

private theorem subset_left (hz : MarkerAvoids X Z) {S : Set (Y ⊕ Z)} (hs : IsClopen S)
    (e : X ≃ₜ S) : S ⊆ range Sum.inl := by
  have hc : IsConnected S := isConnected_iff_connectedSpace.mpr
    (e.surjective.connectedSpace e.continuous)
  obtain ⟨y | z, h⟩ := hc.nonempty
  · exact hc.isPreconnected.subset_isClopen isClopen_range_inl ⟨.inl y, h, y, rfl⟩
  have hsub : S ⊆ range Sum.inr :=
    hc.isPreconnected.subset_isClopen isClopen_range_inr ⟨.inr z, h, z, rfl⟩
  exact (hz _ (hs.preimage continuous_inr)
    ⟨e.trans (IsEmbedding.inr.homeomorphOfSubsetRange hsub).symm⟩).elim

/-- A connected clopen copy cannot straddle the two summands. -/
theorem sum (hy : MarkerAvoids X Y) (hz : MarkerAvoids X Z) : MarkerAvoids X (Y ⊕ Z) := by
  rintro S hs ⟨e⟩
  have hsub := hz.subset_left hs e
  exact hy _ (hs.preimage continuous_inl)
    ⟨e.trans (IsEmbedding.inl.homeomorphOfSubsetRange hsub).symm⟩

/-- The first summand is invariant under every homeomorphism of the sum. -/
theorem invariant (h : MarkerAvoids X Y) :
    ∀ e : X ⊕ Y ≃ₜ X ⊕ Y, e '' range Sum.inl = range Sum.inl := by
  have keep (e : X ⊕ Y ≃ₜ X ⊕ Y) : e '' range Sum.inl ⊆ range Sum.inl := by
    have hi : IsEmbedding (Sum.inl : X → X ⊕ Y) := .inl
    have hc : IsClopen (range (Sum.inl : X → X ⊕ Y)) := isClopen_range_inl
    exact h.subset_left ⟨e.isClosedMap _ hc.isClosed, e.isOpenMap _ hc.isOpen⟩
      (hi.toHomeomorph.trans (e.image _))
  intro e
  refine Subset.antisymm (keep e) fun z hz ↦ ?_
  exact ⟨_, keep e.symm (mem_image_of_mem _ hz), e.apply_symm_apply z⟩

/-- The marker controls the orbit, homogeneity, fixed point and local compactness
properties independently of the size or separation properties of the remainder. -/
theorem profile (h : MarkerAvoids X Y) (horb : ¬ FinitelyManyOrbitsSpace X)
    (hfix : HomeomorphismFixedPointProperty X) (hloc : ¬ NowhereLocallyCompactSpace X) :
    ¬ FinitelyManyOrbitsSpace (X ⊕ Y) ∧ ¬ StronglyLocallyHomogeneousSpace (X ⊕ Y) ∧
    HomeomorphismFixedPointProperty (X ⊕ Y) ∧ ¬ NowhereLocallyCompactSpace (X ⊕ Y) := by
  refine ⟨fun _ ↦ horb (sum_finitelyManyOrbits_reflects_of_inv h.invariant).1,
    ?_, sum_hfpp_of_left_of_inv h.invariant,
    fun hn ↦ hloc (PolishSpaces.sum_nowhereLocallyCompact_iff.mp hn).1⟩
  intro hs
  have := (sum_slh_iff.mp hs).1
  have := slh_openOrbits (X := X)
  have := openOrbits_connected_homogeneous (X := X)
  exact horb homogeneous_finitelyManyOrbits

end MarkerAvoids

/-- Interchanging the copies of any space gives a fixed-point-free homeomorphism. -/
theorem not_hfpp_double (X : Type) [TopologicalSpace X] :
    ¬ HomeomorphismFixedPointProperty (X ⊕ X) := by
  intro h
  obtain ⟨x | x, hx⟩ := h.out (Homeomorph.sumComm X X)
  · exact Sum.inr_ne_inl hx
  · exact Sum.inl_ne_inr hx

end TopologyByExample.IndependentProjection
