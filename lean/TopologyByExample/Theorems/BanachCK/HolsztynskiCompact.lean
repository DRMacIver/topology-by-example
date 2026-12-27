/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Holsztynski
public import TopologyByExample.Theorems.BanachCK.Restriction
public import TopologyByExample.Theorems.ScatteredImages

/-!
# Holsztyński's theorem on compact domains

If C(K) embeds linearly and isometrically into C(L), then a closed
subset of L maps continuously onto K. On this closed subset the
embedding is signed composition. In particular scatteredness of L
implies scatteredness of K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK

variable {K L : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L]

/-- **Holsztyński's theorem** for real continuous functions on compact spaces. -/
theorem holsztynski (T : C(K, ℝ) →ₗᵢ[ℝ] C(L, ℝ)) :
    ∃ (S : Set L) (p : C(S, K)), IsClosed S ∧ Surjective p ∧
      (∀ y : S, ‖T 1 y‖ = 1) ∧ ∀ f (y : S), T f y = T 1 y * f (p y) := by
  let i := (compactEquivZeroAtInfty (K := K)).symm.toLinearIsometry
  let j := (compactEquivZeroAtInfty (K := L)).toLinearIsometry
  let u := j.comp (T.comp i)
  obtain ⟨p, a, hs, ha, he⟩ := C0.holsztynski u
  have hf (f : C(K, ℝ)) (y : C0.signedEvalSet u) : T f y = a y * f (p y) :=
    he (compactEquivZeroAtInfty f) y
  have h₁ (y : C0.signedEvalSet u) : T 1 y = a y := (hf 1 y).trans (mul_one _)
  exact ⟨_, p, C0.isClosed_signedEvalSet u, hs, fun y ↦ by rw [h₁, ha],
    fun f y ↦ by rw [h₁, hf]⟩

/-- A linear isometric embedding into C(L) with L scattered forces the
source domain to be scattered. -/
theorem scatteredSpace_of_linearIsometry [ScatteredSpace L] (T : C(K, ℝ) →ₗᵢ[ℝ] C(L, ℝ)) :
    ScatteredSpace K := by
  obtain ⟨S, p, hc, hp, -⟩ := holsztynski T
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  have : ScatteredSpace S := ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact ScatteredSpace.of_continuous_surjective p.continuous hp

end TopologyByExample.BanachCK
