/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStone
public import Mathlib.Analysis.Normed.Affine.MazurUlam

/-!
# Metric isometries of real function spaces

Mazur–Ulam shows exactly how to pass from a linear isometry to an
arbitrary metric isometry. A translation is the only extra term in
the Banach–Stone representation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

/-- Existence of a metric isometry between real normed spaces is equivalent
to existence of a linear isometry onto the target. -/
theorem nonempty_isometryEquiv_iff_linear {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] :
    Nonempty (E ≃ᵢ F) ↔ Nonempty (E ≃ₗᵢ[ℝ] F) :=
  ⟨fun h ↦ h.map IsometryEquiv.toRealLinearIsometryEquiv,
    fun h ↦ h.map LinearIsometryEquiv.toIsometryEquiv⟩

namespace C0

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  [TopologicalSpace Y] [T2Space Y] [WeaklyLocallyCompactSpace Y]

/-- Banach–Stone for arbitrary metric isometries of real C₀ spaces. -/
theorem banachStone_metric (T : C₀(X, ℝ) ≃ᵢ C₀(Y, ℝ)) :
    ∃ (h : Y ≃ₜ X) (a : C(Y, ℝ)), (∀ y, ‖a y‖ = 1) ∧
      ∀ f y, T f y = a y * f (h y) + T 0 y := by
  obtain ⟨h, a, ha, he⟩ := banachStone T.toRealLinearIsometryEquiv
  refine ⟨h, a, ha, fun f y ↦ sub_eq_iff_eq_add.mp ?_⟩
  have := he f y
  rw [IsometryEquiv.toRealLinearIsometryEquiv_apply] at this
  exact this

/-- The metric classification of real C₀ spaces. -/
theorem nonempty_isometryEquiv_iff_homeomorph :
    Nonempty (C₀(X, ℝ) ≃ᵢ C₀(Y, ℝ)) ↔ Nonempty (X ≃ₜ Y) :=
  nonempty_isometryEquiv_iff_linear.trans nonempty_linearIsometryEquiv_iff_homeomorph

end C0

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]

/-- Banach–Stone for arbitrary metric isometries on compact domains. -/
theorem banachStone_metric (T : C(K, ℝ) ≃ᵢ C(L, ℝ)) :
    ∃ h : L ≃ₜ K, (∀ y, ‖T 1 y - T 0 y‖ = 1) ∧
      ∀ f y, T f y = (T 1 y - T 0 y) * f (h y) + T 0 y := by
  obtain ⟨h, ha, he⟩ := banachStone T.toRealLinearIsometryEquiv
  simp_rw [IsometryEquiv.toRealLinearIsometryEquiv_apply] at ha he
  exact ⟨h, ha, fun f y ↦ sub_eq_iff_eq_add.mp (he f y)⟩

/-- The metric classification of real C(K) spaces. -/
theorem nonempty_isometryEquiv_iff_homeomorph :
    Nonempty (C(K, ℝ) ≃ᵢ C(L, ℝ)) ↔ Nonempty (K ≃ₜ L) :=
  nonempty_isometryEquiv_iff_linear.trans nonempty_linearIsometryEquiv_iff_homeomorph

/-- A C(K) space is isometric to a C₀ space exactly when the domains are homeomorphic. -/
theorem nonempty_isometryEquiv_zeroAtInfty_iff_homeomorph {X : Type*}
    [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    Nonempty (C(K, ℝ) ≃ᵢ C₀(X, ℝ)) ↔ Nonempty (K ≃ₜ X) :=
  nonempty_isometryEquiv_iff_linear.trans nonempty_linearIsometryEquiv_zeroAtInfty_iff_homeomorph

end TopologyByExample.BanachCK
