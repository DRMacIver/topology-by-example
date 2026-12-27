/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BanachStoneMetric
public import TopologyByExample.Theorems.BanachCK.StoneCech

/-!
# Banach–Stone for bounded continuous functions

The real bounded continuous functions determine the Stone–Čech
compactification of the domain up to homeomorphism. No separation
axioms on the original spaces are needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped BoundedContinuousFunction

namespace TopologyByExample.BanachCK

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The signed composition representation on the two compactifications. -/
theorem banachStone_bounded (T : (X →ᵇ ℝ) ≃ₗᵢ[ℝ] (Y →ᵇ ℝ)) :
    ∃ h : StoneCech Y ≃ₜ StoneCech X, (∀ y, ‖T 1 y‖ = 1) ∧
      ∀ f y, T f y = T 1 y * (stoneCechEquiv (𝕜 := ℝ)).symm f (h (stoneCechUnit y)) := by
  let e := stoneCechEquiv (X := X) (𝕜 := ℝ) (E := ℝ)
  let d := stoneCechEquiv (X := Y) (𝕜 := ℝ) (E := ℝ)
  let U := (e.trans T).trans d.symm
  obtain ⟨h, ha, he⟩ := banachStone U
  have hu (f : C(StoneCech X, ℝ)) (y : Y) : U f (stoneCechUnit y) = T (e f) y :=
    stoneCechEquiv_symm_apply _ _
  have h₁ : e 1 = 1 := BoundedContinuousFunction.ext fun _ ↦ rfl
  refine ⟨h, fun y ↦ ?_, fun f y ↦ ?_⟩
  · have := ha (stoneCechUnit y)
    rwa [hu, h₁] at this
  have := he (e.symm f) (stoneCechUnit y)
  rwa [hu, e.apply_symm_apply, hu, h₁] at this

/-- Linear isometry of bounded continuous real functions is equivalent to
homeomorphism of Stone–Čech compactifications. -/
theorem nonempty_linearIsometryEquiv_bounded_iff_homeomorph :
    Nonempty ((X →ᵇ ℝ) ≃ₗᵢ[ℝ] (Y →ᵇ ℝ)) ↔ Nonempty (StoneCech X ≃ₜ StoneCech Y) := by
  rw [← nonempty_linearIsometryEquiv_iff_homeomorph]
  exact ⟨fun ⟨T⟩ ↦ ⟨(stoneCechEquiv.trans T).trans stoneCechEquiv.symm⟩,
    fun ⟨T⟩ ↦ ⟨(stoneCechEquiv.symm.trans T).trans stoneCechEquiv⟩⟩

/-- Metric classification of bounded continuous real functions. -/
theorem nonempty_isometryEquiv_bounded_iff_homeomorph :
    Nonempty ((X →ᵇ ℝ) ≃ᵢ (Y →ᵇ ℝ)) ↔ Nonempty (StoneCech X ≃ₜ StoneCech Y) :=
  nonempty_isometryEquiv_iff_linear.trans nonempty_linearIsometryEquiv_bounded_iff_homeomorph

end TopologyByExample.BanachCK
