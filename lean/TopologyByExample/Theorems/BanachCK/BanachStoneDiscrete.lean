/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneBounded
public import TopologyByExample.Theorems.BanachCK.DiscreteBoundary

/-!
# Isometries on discrete domains

For a discrete domain both scalar C₀ and scalar bounded continuous
function spaces determine the cardinality of the domain. In both
cases every surjective linear isometry is a signed permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty BoundedContinuousFunction

namespace TopologyByExample.BanachCK

/-- Precomposition by a homeomorphism on bounded continuous functions. -/
def boundedPrecompHomeomorph {X Y E 𝕜 : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E] (h : Y ≃ₜ X) :
    (X →ᵇ E) ≃ₗᵢ[𝕜] (Y →ᵇ E) where
  toFun f := f.compContinuous h.toContinuousMap
  invFun g := g.compContinuous h.symm.toContinuousMap
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv f := BoundedContinuousFunction.ext fun x ↦ congrArg f (h.apply_symm_apply x)
  right_inv g := BoundedContinuousFunction.ext fun y ↦ congrArg g (h.symm_apply_apply y)
  norm_map' f := by
    refine le_antisymm (f.norm_compContinuous_le _) ((f.norm_le (norm_nonneg _)).mpr ?_)
    intro x
    obtain ⟨y, rfl⟩ := h.surjective x
    exact (f.compContinuous h.toContinuousMap).norm_coe_le_norm y

variable {I J : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J]

/-- Surjective linear isometries of c₀ are signed permutations. -/
theorem C0.exists_signed_permutation (T : C₀(I, ℝ) ≃ₗᵢ[ℝ] C₀(J, ℝ)) :
    ∃ (e : J ≃ I) (a : J → ℝ), (∀ j, ‖a j‖ = 1) ∧ ∀ f j, T f j = a j * f (e j) := by
  obtain ⟨h, a, ha, he⟩ := C0.banachStone T
  exact ⟨h.toEquiv, a, ha, he⟩

/-- The isometry type of c₀ on an arbitrary index set. -/
theorem C0.nonempty_isometryEquiv_iff_equiv :
    Nonempty (C₀(I, ℝ) ≃ᵢ C₀(J, ℝ)) ↔ Nonempty (I ≃ J) := by
  rw [C0.nonempty_isometryEquiv_iff_homeomorph]
  exact ⟨fun ⟨h⟩ ↦ ⟨h.toEquiv⟩,
    fun ⟨e⟩ ↦ ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩⟩

/-- The Stone–Čech compactification of a discrete space recovers all
permutations needed to describe a surjective isometry of the bounded functions. -/
theorem exists_signed_permutation_bounded (T : (I →ᵇ ℝ) ≃ₗᵢ[ℝ] (J →ᵇ ℝ)) :
    ∃ e : J ≃ I, (∀ j, ‖T 1 j‖ = 1) ∧ ∀ f j, T f j = T 1 j * f (e j) := by
  obtain ⟨h, ha, he⟩ := banachStone_bounded T
  obtain ⟨e, hp⟩ := exists_equiv_of_stoneCech_homeomorph h
  refine ⟨e, ha, fun f j ↦ ?_⟩
  rw [he f j, ← hp, stoneCechEquiv_symm_apply]

/-- Bounded scalar functions on two discrete sets are isometric precisely
when the index sets have the same cardinality. -/
theorem nonempty_isometryEquiv_bounded_iff_equiv :
    Nonempty ((I →ᵇ ℝ) ≃ᵢ (J →ᵇ ℝ)) ↔ Nonempty (I ≃ J) := by
  rw [nonempty_isometryEquiv_iff_linear]
  constructor
  · rintro ⟨T⟩
    obtain ⟨e, -⟩ := exists_signed_permutation_bounded T
    exact ⟨e.symm⟩
  rintro ⟨e⟩
  exact ⟨boundedPrecompHomeomorph
    ⟨e.symm, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

/-- Stone–Čech compactifications of discrete domains are homeomorphic
exactly when the domains have the same cardinality. -/
theorem nonempty_stoneCech_homeomorph_iff_equiv :
    Nonempty (StoneCech I ≃ₜ StoneCech J) ↔ Nonempty (I ≃ J) :=
  nonempty_isometryEquiv_bounded_iff_homeomorph.symm.trans nonempty_isometryEquiv_bounded_iff_equiv

end TopologyByExample.BanachCK
