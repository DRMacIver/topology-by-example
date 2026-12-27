/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Neighbourhood tests for hereditary local minimality

The test only mentions subgroups and the topology of the ambient group.
It is convenient to use it after passing to an embedded group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

/-- No small subgroups, in neighbourhood form. -/
def Small (G : Type*) [Group G] [TopologicalSpace G] : Prop :=
  ∃ U ∈ 𝓝 (1 : G), ∀ H : Subgroup G, (H : Set G) ⊆ U → H = ⊥

/-- A small closed normal subgroup missing a given subgroup also misses its closure. -/
def LocalTest (A : Type) [Group A] [TopologicalSpace A] [IsTopologicalGroup A] : Prop :=
  ∀ D : Subgroup A, ∃ U ∈ 𝓝 (1 : A), ∀ N : Subgroup A, N.Normal →
    IsClosed (N : Set A) → (N : Set A) ⊆ U →
    (∀ x ∈ N, x ∈ D → x = 1) → ∀ x ∈ N, x ∈ D.topologicalClosure → x = 1

/-- The local test is available on every embedded group. -/
def AllTest (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ {A : Type} [Group A] [TopologicalSpace A] [IsTopologicalGroup A] [T2Space A]
    (e : A →* G), IsEmbedding e → LocalTest A

variable {G A : Type} [Group G] [TopologicalSpace G] [Group A] [TopologicalSpace A]

/-- The hereditary test descends along group embeddings. -/
theorem AllTest.of_embedding (h : AllTest G) {e : A →* G} (he : IsEmbedding e) : AllTest A :=
  fun f hf ↦ h (e.comp f) (he.comp hf)

/-- In particular one can work inside any subgroup. -/
theorem AllTest.subgroup (h : AllTest G) (H : Subgroup G) : AllTest H :=
  h.of_embedding (e := H.subtype) IsEmbedding.subtypeVal

/-- A neighbourhood test pulls back along any injective continuous homomorphism. -/
theorem Small.of_injective (h : Small G) {e : A →* G} (he : Continuous e)
    (hi : Injective e) : Small A := by
  obtain ⟨U, hu, h⟩ := h
  refine ⟨e ⁻¹' U, he.continuousAt.preimage_mem_nhds (by rwa [map_one]), fun H hh ↦ ?_⟩
  have hb := h (H.map e) (by rintro _ ⟨x, hx, rfl⟩; exact hh hx)
  exact (H.map_eq_bot_iff_of_injective hi).mp hb

end TopologyByExample.HereditaryNss
