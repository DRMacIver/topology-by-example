/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialInverseLimit
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Changing the coordinate models of an inverse limit

Coordinate homeomorphisms intertwining the bonding maps induce an actual
homeomorphism between the two inverse limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.SequentialInverseLimit

variable {X Y : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, TopologicalSpace (Y n)]

/-- Coordinate conjugacies give a homeomorphism of sequential inverse limits. -/
def homeomorphOfConjugacy (f : ∀ n, C(X (n + 1), X n)) (g : ∀ n, C(Y (n + 1), Y n))
    (e : ∀ n, X n ≃ₜ Y n) (he : ∀ n x, g n (e (n + 1) x) = e n (f n x)) :
    Limit f ≃ₜ Limit g where
  toFun x := ⟨fun n ↦ e n (x.val n), fun n ↦ (he n _).trans (congrArg (e n) (x.property n))⟩
  invFun y := ⟨fun n ↦ (e n).symm (y.val n), fun n ↦ by
    apply (e n).injective
    rw [← he n, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply]
    exact y.property n⟩
  left_inv x := by
    apply Subtype.ext
    funext n
    exact (e n).symm_apply_apply (x.val n)
  right_inv y := by
    apply Subtype.ext
    funext n
    exact (e n).apply_symm_apply (y.val n)
  continuous_toFun := (continuous_pi fun n ↦
    (e n).continuous.comp (projection f n).continuous).subtype_mk _
  continuous_invFun := (continuous_pi fun n ↦
    (e n).symm.continuous.comp (projection g n).continuous).subtype_mk _

/-- Conjugate the bonding maps by specified coordinate homeomorphisms. -/
def conjugateBonding (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n) (n : ℕ) :
    C(Y (n + 1), Y n) :=
  (e n).toContinuousMap.comp ((f n).comp (e (n + 1)).symm.toContinuousMap)

/-- The conjugated bonding maps satisfy the intertwining equation. -/
theorem conjugateBonding_apply (f : ∀ n, C(X (n + 1), X n)) (e : ∀ n, X n ≃ₜ Y n)
    (n : ℕ) (x : X (n + 1)) : conjugateBonding f e n (e (n + 1) x) = e n (f n x) := by
  simp only [conjugateBonding, ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap,
    Homeomorph.symm_apply_apply]

/-- Conjugating onto bonding maps keeps them onto. -/
theorem surjective_conjugateBonding (f : ∀ n, C(X (n + 1), X n))
    (e : ∀ n, X n ≃ₜ Y n) (hf : ∀ n, Function.Surjective (f n)) (n : ℕ) :
    Function.Surjective (conjugateBonding f e n) :=
  (e n).surjective.comp ((hf n).comp (e (n + 1)).symm.surjective)

end TopologyByExample.SequentialInverseLimit
