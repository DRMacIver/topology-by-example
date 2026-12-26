/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferCharts
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Countable subatlases of Prüfer surfaces

The union of the interior and any countable collection of boundary lines
is an open metrizable region. These regions will supply the local
separations for pseudonormality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

/-- An atlas with the interior chart and only the boundary charts over S. -/
def atlas (S : Set A) : Upper ⊕ (Σ _ : S, Half) → Space A :=
  Sum.elim (sky A) (fun p ↦ patch p.1.val p.2)

/-- Every chart is continuous. -/
theorem continuous_atlas (S : Set A) : Continuous (atlas S) :=
  (isOpenEmbedding_sky A).continuous.sumElim
    (continuous_sigma fun a ↦ (isOpenEmbedding_patch a.val).continuous)

/-- Chart images of open sets are open in the surface. -/
theorem isOpenMap_atlas (S : Set A) : IsOpenMap (atlas S) :=
  (isOpenEmbedding_sky A).isOpenMap.sumElim
    (isOpenMap_sigma.mpr fun a ↦ (isOpenEmbedding_patch a.val).isOpenMap)

/-- The open subspace comprising the interior and the boundary fibres over S. -/
def region (S : Set A) : Set (Space A) := range (atlas S)

/-- Each such part of the surface is open. -/
theorem isOpen_region (S : Set A) : IsOpen (region S) := (isOpenMap_atlas S).isOpen_range

/-- Interior points belong to every such region. -/
theorem sky_mem_region (S : Set A) (p : Upper) : sky A p ∈ region S :=
  ⟨.inl p, rfl⟩

/-- Precisely the boundary lines over S lie in its region. -/
theorem edge_mem_region {S : Set A} {a : A} {u : ℝ} : edge a u ∈ region S ↔ a ∈ S := by
  constructor
  · rintro ⟨(p | ⟨b, p⟩), hp⟩
    · exact (edge_ne_sky a u p hp.symm).elim
    exact (patch_eq_edge (a := b.val) (p := p) hp).1 ▸ b.property
  exact fun ha ↦ ⟨.inr ⟨⟨a, ha⟩, (u, ⟨0, le_rfl⟩)⟩, patch_zero a u⟩

/-- The whole surface is the open quotient of the disjoint union of its charts. -/
theorem isOpenQuotientMap_atlas (A : Set ℝ) :
    IsOpenQuotientMap (atlas (univ : Set A)) := by
  refine ⟨fun p ↦ ?_, continuous_atlas _, isOpenMap_atlas _⟩
  rcases cases_space p with ⟨x, rfl⟩ | ⟨a, u, rfl⟩
  · exact sky_mem_region univ x
  exact edge_mem_region.mpr (mem_univ a)

/-- A set is closed if it has closed preimages in all the charts. -/
theorem isClosed_of_charts {F : Set (Space A)} (h : IsClosed (sky A ⁻¹' F))
    (hp : ∀ a : A, IsClosed (patch a ⁻¹' F)) : IsClosed F := by
  apply (isOpenQuotientMap_atlas A).isQuotientMap.isClosed_preimage.mp
  exact isClosed_sum_iff.mpr ⟨h, isClosed_sigma_iff.mpr fun a ↦ hp a.val⟩

/-- Countably many boundary lines give a second countable region. -/
theorem secondCountable_region {S : Set A} (hs : S.Countable) :
    SecondCountableTopology (region S) := by
  have := hs.to_subtype
  have h : IsOpenQuotientMap (rangeFactorization (atlas S)) :=
    ⟨rangeFactorization_surjective, (continuous_atlas S).subtype_mk _,
      (isOpenMap_atlas S).codRestrict (mem_range_self)⟩
  exact h.secondCountableTopology

/-- If the set of centres is countable, so is the atlas. -/
theorem secondCountable (h : A.Countable) : SecondCountableTopology (Space A) := by
  have := h.to_subtype
  exact (isOpenQuotientMap_atlas A).secondCountableTopology

/-- All the surfaces are first countable. -/
theorem firstCountable (A : Set ℝ) : FirstCountableTopology (Space A) := by
  have := OpenProblems.Solutions.Sweep30E1.PruferHalf.firstCountableTopology
  infer_instance

/-- Each region with countably many boundary components is metrizable. -/
theorem metrizable_region {S : Set A} (hs : S.Countable) : MetrizableSpace (region S) := by
  have := t2 A
  have := locallyCompact A
  have := secondCountable_region hs
  infer_instance

/-- Countably many boundary components suffice for metrizability. -/
theorem metrizable (h : A.Countable) : MetrizableSpace (Space A) := by
  have := t2 A
  have := locallyCompact A
  have := secondCountable h
  infer_instance

end TopologyByExample.Pruefer
