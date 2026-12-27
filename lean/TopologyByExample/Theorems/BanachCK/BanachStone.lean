/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneC0
public import TopologyByExample.Theorems.BanachCK.Restriction

/-!
# The real Banach–Stone theorem on compact spaces

The sign in the representation of a surjective linear isometry
between scalar C(K) spaces is the image of the constant one function.
In particular a unital isometry onto the target is precomposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]

/-- The isometry induced by a homeomorphism of compact domains. -/
def precompHomeomorph {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (h : L ≃ₜ K) :
    C(K, E) ≃ₗᵢ[ℝ] C(L, E) :=
  ((vectorCompactEquivZeroAtInfty E).trans (C0.precompHomeomorph h)).trans
    (vectorCompactEquivZeroAtInfty E).symm

/-- Precomposition acts by the given homeomorphism. -/
@[simp] theorem precompHomeomorph_apply {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (h : L ≃ₜ K) (f : C(K, E)) (y : L) : precompHomeomorph h f y = f (h y) := rfl

variable [T2Space K] [T2Space L]

/-- **Banach–Stone** for compact Hausdorff spaces. -/
theorem banachStone (T : C(K, ℝ) ≃ₗᵢ[ℝ] C(L, ℝ)) :
    ∃ h : L ≃ₜ K, (∀ y, ‖T 1 y‖ = 1) ∧ ∀ f y, T f y = T 1 y * f (h y) := by
  let u := (compactEquivZeroAtInfty.symm.trans T).trans compactEquivZeroAtInfty
  obtain ⟨h, a, ha, he⟩ := C0.banachStone u
  have hf (f : C(K, ℝ)) (y : L) : T f y = a y * f (h y) := he (compactEquivZeroAtInfty f) y
  have h₁ (y : L) : T 1 y = a y := (hf 1 y).trans (mul_one _)
  exact ⟨h, fun y ↦ by rw [h₁, ha], fun f y ↦ by rw [h₁, hf]⟩

/-- The unital version of Banach–Stone. -/
theorem banachStone_unital (T : C(K, ℝ) ≃ₗᵢ[ℝ] C(L, ℝ)) (hT : T 1 = 1) :
    ∃ h : L ≃ₜ K, T = precompHomeomorph h := by
  obtain ⟨h, -, he⟩ := banachStone T
  refine ⟨h, LinearIsometryEquiv.ext fun f ↦ ContinuousMap.ext fun y ↦ ?_⟩
  rw [he, hT]
  exact one_mul _

/-- Compact Hausdorff domains are homeomorphic iff their real function
spaces are linearly isometric. -/
theorem nonempty_linearIsometryEquiv_iff_homeomorph :
    Nonempty (C(K, ℝ) ≃ₗᵢ[ℝ] C(L, ℝ)) ↔ Nonempty (K ≃ₜ L) := by
  constructor
  · rintro ⟨T⟩
    obtain ⟨h, -⟩ := banachStone T
    exact ⟨h.symm⟩
  rintro ⟨h⟩
  exact ⟨precompHomeomorph h.symm⟩

/-- Mixed form, with a compact domain on just one side. -/
theorem nonempty_linearIsometryEquiv_zeroAtInfty_iff_homeomorph {X : Type*}
    [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    Nonempty (C(K, ℝ) ≃ₗᵢ[ℝ] C₀(X, ℝ)) ↔ Nonempty (K ≃ₜ X) := by
  rw [← C0.nonempty_linearIsometryEquiv_iff_homeomorph]
  exact ⟨fun ⟨T⟩ ↦ ⟨compactEquivZeroAtInfty.symm.trans T⟩,
    fun ⟨T⟩ ↦ ⟨compactEquivZeroAtInfty.trans T⟩⟩

end TopologyByExample.BanachCK
