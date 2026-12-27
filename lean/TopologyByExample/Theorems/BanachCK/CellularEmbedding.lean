/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.CellularLower
public import TopologyByExample.Theorems.BanachCK.CellularUpper
public import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# Isomorphic copies of c₀ and cellularity

In C₀(X), existence of an isomorphic copy of c₀(I) is equivalent
to existence of a linear isometric copy and to existence of a cellular
family indexed by I. In particular an isomorphic embedding of real
function spaces preserves all realizable cardinalities of disjoint
open families, including whether the supremum is attained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {X Y I : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  [TopologicalSpace Y] [T2Space Y] [TopologicalSpace I] [DiscreteTopology I]

namespace C0

/-- Existence of an isometric copy of real c₀(I) is a topological condition on X. -/
theorem nonempty_linearIsometry_iff_hasCellularFamily :
    Nonempty (C₀(I, ℝ) →ₗᵢ[ℝ] C₀(X, ℝ)) ↔ HasCellularFamily X I :=
  ⟨fun ⟨T⟩ ↦ hasCellularFamily_of_isEmbedding (T := T.toContinuousLinearMap)
    T.isometry.isEmbedding, fun h ↦ h.nonempty_linearIsometry ℝ⟩

/-- Existence of an isomorphic copy has exactly the same characterization. -/
theorem exists_embedding_iff_hasCellularFamily :
    (∃ T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ), IsEmbedding T) ↔ HasCellularFamily X I := by
  refine ⟨fun ⟨_, h⟩ ↦ hasCellularFamily_of_isEmbedding h, fun h ↦ ?_⟩
  obtain ⟨T⟩ := h.nonempty_linearIsometry ℝ
  exact ⟨T.toContinuousLinearMap, T.isometry.isEmbedding⟩

/-- An isomorphic copy of scalar c₀ produces an isometric copy of every
corresponding vector-valued c₀ sum. -/
theorem nonempty_vector_linearIsometry_of_c0_embedding (E : Type*)
    [NormedAddCommGroup E] [NormedSpace ℝ E] {T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ)}
    (h : IsEmbedding T) : Nonempty (C₀(I, E) →ₗᵢ[ℝ] C₀(X, E)) :=
  (hasCellularFamily_of_isEmbedding h).nonempty_linearIsometry E

omit [TopologicalSpace I] [DiscreteTopology I] in
/-- An embedding preserves every realizable cardinality of a cellular family. -/
theorem hasCellularFamily_mono {T : C₀(X, ℝ) →L[ℝ] C₀(Y, ℝ)} (h : IsEmbedding T)
    (hx : HasCellularFamily X I) : HasCellularFamily Y I := by
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := hx.nonempty_linearIsometry ℝ
  exact hasCellularFamily_of_isEmbedding (T := T.comp i.toContinuousLinearMap)
    (h.comp i.isometry.isEmbedding)

end C0

section

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- The isometry criterion for functions on compact spaces. -/
theorem nonempty_linearIsometry_c0_iff_hasCellularFamily :
    Nonempty (C₀(I, ℝ) →ₗᵢ[ℝ] C(K, ℝ)) ↔ HasCellularFamily K I := by
  rw [← C0.nonempty_linearIsometry_iff_hasCellularFamily]
  exact ⟨fun ⟨T⟩ ↦ ⟨compactEquivZeroAtInfty.toLinearIsometry.comp T⟩,
    fun ⟨T⟩ ↦ ⟨compactEquivZeroAtInfty.symm.toLinearIsometry.comp T⟩⟩

/-- The isomorphic embedding criterion for functions on compact spaces. -/
theorem exists_c0_embedding_iff_hasCellularFamily :
    (∃ T : C₀(I, ℝ) →L[ℝ] C(K, ℝ), IsEmbedding T) ↔ HasCellularFamily K I := by
  constructor
  · rintro ⟨T, h⟩
    have he := (compactEquivZeroAtInfty (K := K)).isometry.isEmbedding.comp h
    exact C0.hasCellularFamily_of_isEmbedding
      (T := compactEquivZeroAtInfty.toLinearIsometry.toContinuousLinearMap.comp T) he
  intro h
  obtain ⟨T⟩ := nonempty_linearIsometry_c0_iff_hasCellularFamily.mpr h
  exact ⟨T.toContinuousLinearMap, T.isometry.isEmbedding⟩

omit [TopologicalSpace I] [DiscreteTopology I] in
/-- Isomorphic embeddings of C(K) spaces preserve the sizes of disjoint open families. -/
theorem hasCellularFamily_mono {T : C(K, ℝ) →L[ℝ] C(L, ℝ)} (h : IsEmbedding T)
    (hk : HasCellularFamily K I) : HasCellularFamily L I := by
  let : TopologicalSpace I := ⊥
  have := discreteTopology_bot I
  obtain ⟨i⟩ := nonempty_linearIsometry_c0_iff_hasCellularFamily.mpr hk
  exact exists_c0_embedding_iff_hasCellularFamily.mp ⟨T.comp i.toContinuousLinearMap,
    h.comp i.isometry.isEmbedding⟩

end

end TopologyByExample.BanachCK
