/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.FiniteClassification
public import TopologyByExample.Theorems.BanachCK.LipschitzRank
public import TopologyByExample.Cardinals.ScatteredWeight
public import TopologyByExample.Cardinals.ContinuousMapDensity
public import TopologyByExample.Theorems.BanachCK.DualReindex
public import TopologyByExample.Theorems.Banach.BasicGroups
public import TopologyByExample.Theorems.Banach.BasicPowers

/-!
# Classifying the function spaces of compacta of finite rank

For compact Hausdorff K and L of finite Cantor–Bendixson rank, C(K) and
C(L) are homeomorphic exactly when K and L have the same number of points.
In that case they are even bi-Lipschitz equivalent. The necessity holds
for all scattered compacta and follows from density in the infinite case
and invariance of dimension in the finite case. The duals of homeomorphic
function spaces on scattered compacta are always linearly isometric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Topology

namespace TopologyByExample.BanachCK

open Banach Cardinals

universe u v

variable {K : Type u} {L : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- A topological embedding of function spaces compares weights of the compacta. -/
theorem weight_le_of_isEmbedding {f : C(K, ℝ) → C(L, ℝ)} (hf : IsEmbedding f) :
    lift.{v} (weight K) ≤ lift.{u} (weight L) := by
  rw [← density_continuousMap_real, ← density_continuousMap_real L]
  exact lift_density_le_of_isEmbedding hf

/-- A continuous map with dense range gives the reverse comparison. -/
theorem weight_le_of_denseRange {f : C(K, ℝ) → C(L, ℝ)} (hf : Continuous f) (hd : DenseRange f) :
    lift.{u} (weight L) ≤ lift.{v} (weight K) := by
  rw [← density_continuousMap_real, ← density_continuousMap_real K]
  exact lift_density_le_of_denseRange hf hd

section

variable [ScatteredSpace K] [ScatteredSpace L]

/-- An embedding between function spaces on scattered compacta bounds the number
of points, with no finite exceptions. -/
theorem nonempty_embedding_of_isEmbedding {f : C(K, ℝ) → C(L, ℝ)} (hf : IsEmbedding f) :
    Nonempty (K ↪ L) := by
  rcases finite_or_infinite L with hl | hl
  · have := finiteDimensional_continuousMap_real_iff.mpr hl
    obtain ⟨h, hm⟩ := finiteDimensional_of_continuous_injective hf.continuous hf.injective
    have := finiteDimensional_continuousMap_real_iff.mp h
    let := Fintype.ofFinite K
    let := Fintype.ofFinite L
    rw [finrank_continuousMap_real, finrank_continuousMap_real,
      Nat.card_eq_fintype_card, Nat.card_eq_fintype_card] at hm
    exact Function.Embedding.nonempty_of_card_le hm
  have h := weight_le_of_isEmbedding hf
  rw [weight_eq_card_of_scattered, weight_eq_card_of_scattered, card_eq_mk L] at h
  exact lift_mk_le'.mp ((lift_le.mpr (mk_le_card K)).trans h)

/-- Homeomorphic function spaces on scattered compacta force equipotence. -/
theorem nonempty_equiv_of_homeomorph (e : C(K, ℝ) ≃ₜ C(L, ℝ)) : Nonempty (K ≃ L) := by
  obtain ⟨i⟩ := nonempty_embedding_of_isEmbedding e.isEmbedding
  obtain ⟨j⟩ := nonempty_embedding_of_isEmbedding e.symm.isEmbedding
  obtain ⟨f, hf⟩ := Function.Embedding.schroeder_bernstein i.injective j.injective
  exact ⟨Equiv.ofBijective f hf⟩

/-- Their duals are therefore linearly isometric, even for arbitrary rank. -/
theorem nonempty_dual_isometry_of_homeomorph (e : C(K, ℝ) ≃ₜ C(L, ℝ)) :
    Nonempty ((C(K, ℝ) →L[ℝ] ℝ) ≃ₗᵢ[ℝ] (C(L, ℝ) →L[ℝ] ℝ)) :=
  ⟨dualReindex (nonempty_equiv_of_homeomorph e).some⟩

end

variable [FiniteCantorBendixsonRankSpace K] [FiniteCantorBendixsonRankSpace L]

/-- The homeomorphism type at finite rank is determined exactly by the number of points. -/
theorem homeomorph_iff_of_finiteRank :
    Nonempty (C(K, ℝ) ≃ₜ C(L, ℝ)) ↔ Nonempty (K ≃ L) := by
  have : ScatteredSpace K := scatteredSpace_of_finiteCantorBendixsonRankSpace
  have : ScatteredSpace L := scatteredSpace_of_finiteCantorBendixsonRankSpace
  exact ⟨fun ⟨e⟩ ↦ nonempty_equiv_of_homeomorph e,
    fun ⟨e⟩ ↦ (biLipschitzEquivalent_of_finiteRank e).nonempty_homeomorph⟩

/-- Even the bi-Lipschitz type at finite rank has the same classification. -/
theorem biLipschitzEquivalent_iff_of_finiteRank :
    BiLipschitzEquivalent C(K, ℝ) C(L, ℝ) ↔ Nonempty (K ≃ L) :=
  ⟨fun h ↦ homeomorph_iff_of_finiteRank.mp h.nonempty_homeomorph,
    fun ⟨e⟩ ↦ biLipschitzEquivalent_of_finiteRank e⟩

/-- Every Cartesian power of C(K) is basically homogeneous when K is infinite
and has finite rank. -/
theorem basicallyHomogeneous_power_of_finiteRank (K : Type*) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [FiniteCantorBendixsonRankSpace K] [Infinite K] (I : Type*) :
    BasicallyHomogeneous (I → C(K, ℝ)) :=
  (BasicallyHomogeneous.of_seminormed ℝ C(K, ℝ)).power
    (biLipschitzEquivalent_square_of_finiteRank K).nonempty_homeomorph.some I

end TopologyByExample.BanachCK
