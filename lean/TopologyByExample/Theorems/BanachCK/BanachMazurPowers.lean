/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachMazur
public import TopologyByExample.Theorems.BanachCK.BanachStonePowers
public import TopologyByExample.Theorems.BanachCK.ConnectedCopies
public import TopologyByExample.Theorems.BanachCK.TensorPower
import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Powers of continuous function spaces on compact metrizable domains

For a nonempty compact metrizable K, an isometric linear embedding may
reduce a positive finite exponent exactly when K is uncountable. For
connected K, isometries onto the target still determine that exponent.
Thus on nontrivial connected compact metrizable domains, all positive
finite powers are linearly isomorphic and mutually isometrically
embeddable while having distinct metric isometry types.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Filter TopologicalSpace

namespace TopologyByExample.BanachCK

variable {K L I J : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L] [Fintype I] [Fintype J]

/-- For connected compacta a metric isometry of positive powers determines
the exponent as well as the homeomorphism type of the underlying space. -/
theorem nonempty_isometryEquiv_powers_iff_of_connected [ConnectedSpace K]
    [ConnectedSpace L] [Nonempty I] :
    Nonempty ((I → C(K, ℝ)) ≃ᵢ (J → C(L, ℝ))) ↔
      Fintype.card I = Fintype.card J ∧ Nonempty (K ≃ₜ L) := by
  let : TopologicalSpace I := ⊥
  let : TopologicalSpace J := ⊥
  have := discreteTopology_bot I
  have := discreteTopology_bot J
  rw [nonempty_isometryEquiv_powers_iff_homeomorph, ConnectedCopies.nonempty_homeomorph_iff,
    Fintype.card_eq]

variable [MetrizableSpace K]

/-- Exact comparison of powers under linear isometric embeddings for compact
metrizable domains. -/
theorem nonempty_linearIsometry_powers_iff_of_metrizable [Nonempty K] [Nonempty J] :
    Nonempty ((I → C(K, ℝ)) →ₗᵢ[ℝ] (J → C(K, ℝ))) ↔
      Fintype.card I ≤ Fintype.card J ∨ ¬ Countable K := by
  by_cases h : ScatteredSpace K
  · rw [nonempty_linearIsometry_powers_iff, ← not_scattered_iff_not_countable]
    simp [h]
  refine iff_of_true ?_ (Or.inr (not_scattered_iff_not_countable.mp h))
  obtain ⟨a⟩ := nonempty_linearIsometry_of_not_scattered h (I → C(K, ℝ))
  have hc : Fintype.card Unit ≤ Fintype.card J := by
    rw [Fintype.card_unit]
    exact Fintype.card_pos
  obtain ⟨j⟩ := Embedding.nonempty_of_card_le hc
  exact ⟨(Banach.finiteCoordinateEmbedding j).comp
    (Banach.uniquePowerIsometry.symm.toLinearIsometry.comp a)⟩

/-- The square embeds linearly and isometrically exactly in the uncountable case. -/
theorem nonempty_linearIsometry_square_iff [Nonempty K] :
    Nonempty ((C(K, ℝ) × C(K, ℝ)) →ₗᵢ[ℝ] C(K, ℝ)) ↔ ¬ Countable K := by
  rw [← not_scattered_iff_not_countable]
  exact ⟨fun h _ ↦ not_linearIsometry_square h,
    fun h ↦ nonempty_linearIsometry_of_not_scattered h _⟩

/-- Positive powers for uncountable compact metrizable K have a single
linear isomorphism type and admit isometric embeddings in both directions. -/
theorem compare_powers_of_uncountable (h : ¬ Countable K) (I J : Type*) [Fintype I] [Fintype J]
    [Nonempty I] [Nonempty J] :
    let E := I → C(K, ℝ)
    let F := J → C(K, ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ Nonempty (E →ₗᵢ[ℝ] F) ∧ Nonempty (F →ₗᵢ[ℝ] E) := by
  have : Nonempty K := by
    by_contra! hn
    exact h inferInstance
  obtain ⟨e⟩ := nonempty_equiv_selfC0_of_uncountable h
  let a := (doubleSelf e).symm
  exact ⟨⟨(nonempty_power_equiv_of_square a I).some.trans
    (nonempty_power_equiv_of_square a J).some.symm⟩,
    nonempty_linearIsometry_powers_iff_of_metrizable.mpr (Or.inr h),
    nonempty_linearIsometry_powers_iff_of_metrizable.mpr (Or.inr h)⟩

/-- On any nontrivial continuum, different positive powers give linearly
isomorphic, mutually isometrically embeddable, non-isometric spaces. -/
theorem compare_powers_of_connected (K : Type*) [TopologicalSpace K] [CompactSpace K]
    [MetrizableSpace K] [ConnectedSpace K] [Nontrivial K] (I J : Type*)
    [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] (hne : Fintype.card I ≠ Fintype.card J) :
    let E := I → C(K, ℝ)
    let F := J → C(K, ℝ)
    Nonempty (E ≃L[ℝ] F) ∧ Nonempty (E →ₗᵢ[ℝ] F) ∧ Nonempty (F →ₗᵢ[ℝ] E) ∧
      ¬ Nonempty (E ≃ᵢ F) := by
  have h : ¬ ScatteredSpace K := by
    intro hs
    obtain ⟨x, -, V, hv, hsub⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := K))
    have ho : IsOpen ({x} : Set K) := by
      rw [inter_univ] at hsub
      exact isOpen_iff_mem_nhds.mpr <| by
        rintro _ rfl
        exact mem_of_superset hv hsub
    have he := (show IsClopen ({x} : Set K) from ⟨isClosed_singleton, ho⟩).eq_univ
      (singleton_nonempty _)
    obtain ⟨y, hy⟩ := exists_ne x
    exact hy (show y ∈ ({x} : Set K) by rw [he]; exact mem_univ _)
  obtain ⟨a, b, c⟩ := compare_powers_of_uncountable
    (not_scattered_iff_not_countable.mp h) I J
  exact ⟨a, b, c, fun e ↦ hne (nonempty_isometryEquiv_powers_iff_of_connected.mp e).1⟩

end TopologyByExample.BanachCK
