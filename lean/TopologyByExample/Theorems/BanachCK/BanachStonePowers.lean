/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneMetric
public import TopologyByExample.Theorems.BanachCK.HolsztynskiCompact
public import TopologyByExample.Theorems.BanachCK.ScatteredCopies
public import TopologyByExample.Theorems.Banach.FiniteCoordinates
public import TopologyByExample.Theorems.BanachCK.DualPower

/-!
# Isometric embeddings of finite powers of real C(K)

For a nonempty compact scattered Hausdorff space, the m-th power
of the real function space embeds linearly and isometrically in
the n-th power exactly when m ≤ n. In particular distinct finite
powers are never isometric even as metric spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.BanachCK

open Banach

variable {K L I J : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L] [Fintype I] [Fintype J]

/-- The metric classification of finite powers for two arbitrary compacta. -/
theorem nonempty_isometryEquiv_powers_iff_homeomorph [TopologicalSpace I] [DiscreteTopology I]
    [TopologicalSpace J] [DiscreteTopology J] :
    Nonempty ((I → C(K, ℝ)) ≃ᵢ (J → C(L, ℝ))) ↔ Nonempty (I × K ≃ₜ J × L) := by
  let a := (finitePowerIsometry I K ℝ).toIsometryEquiv
  let b := (finitePowerIsometry J L ℝ).toIsometryEquiv
  rw [← nonempty_isometryEquiv_iff_homeomorph]
  exact ⟨fun ⟨T⟩ ↦ ⟨(a.trans T).trans b.symm⟩, fun ⟨T⟩ ↦ ⟨(a.symm.trans T).trans b⟩⟩

variable [Nonempty K] [ScatteredSpace K]

/-- An isometric linear embedding cannot decrease the number of copies
of a nonzero scattered compact function space. -/
theorem card_le_of_linearIsometry_powers (T : (I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(K, ℝ))) :
    Fintype.card I ≤ Fintype.card J := by
  let : TopologicalSpace I := ⊥
  let : TopologicalSpace J := ⊥
  have := discreteTopology_bot I
  have := discreteTopology_bot J
  let a := (finitePowerIsometry I K ℝ).toLinearIsometry
  let b := (finitePowerIsometry J K ℝ).symm.toLinearIsometry
  obtain ⟨S, p, hc, hp, -⟩ := holsztynski (b.comp (T.comp a))
  exact ScatteredSpace.card_le_of_closed_surjection hc p.continuous hp

/-- Exact comparison of finite powers under linear isometric embedding. -/
theorem nonempty_linearIsometry_powers_iff :
    Nonempty ((I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(K, ℝ))) ↔ Fintype.card I ≤ Fintype.card J := by
  refine ⟨fun ⟨T⟩ ↦ card_le_of_linearIsometry_powers T, fun h ↦ ?_⟩
  obtain ⟨e⟩ := Embedding.nonempty_of_card_le h
  exact ⟨finiteCoordinateEmbedding e⟩

/-- Exact comparison of finite powers up to metric isometry. -/
theorem nonempty_isometryEquiv_powers_iff :
    Nonempty ((I → C(K, ℝ)) ≃ᵢ (J → C(K, ℝ))) ↔ Fintype.card I = Fintype.card J := by
  rw [nonempty_isometryEquiv_iff_linear]
  constructor
  · rintro ⟨T⟩
    exact le_antisymm (card_le_of_linearIsometry_powers T.toLinearIsometry)
      (card_le_of_linearIsometry_powers T.symm.toLinearIsometry)
  intro h
  obtain ⟨e⟩ := Fintype.card_eq.mp h
  exact ⟨finiteCoordinateEquiv e⟩

/-- Not even the square embeds linearly and isometrically into the original space. -/
theorem not_linearIsometry_square :
    ¬ Nonempty ((C(K, ℝ) × C(K, ℝ)) →ₗᵢ[ℝ] C(K, ℝ)) := by
  rintro ⟨T⟩
  let a := (twoPowerIsometry (𝕜 := ℝ) (E := C(K, ℝ))).toLinearIsometry
  let b := (uniquePowerIsometry (𝕜 := ℝ) (I := Unit) (E := C(K, ℝ))).symm.toLinearIsometry
  have := card_le_of_linearIsometry_powers (b.comp (T.comp a))
  simp at this

/-- A nonzero scattered compact function space and its square are never isometric. -/
theorem not_isometryEquiv_square :
    ¬ Nonempty (C(K, ℝ) ≃ᵢ (C(K, ℝ) × C(K, ℝ))) :=
  fun ⟨e⟩ ↦ not_linearIsometry_square (K := K) ⟨e.symm.toRealLinearIsometryEquiv.toLinearIsometry⟩

end TopologyByExample.BanachCK
