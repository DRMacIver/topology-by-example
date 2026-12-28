/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeModel
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Countable products of intermediate support spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {J : Type} {X D : J → Type} {Y : Type}
    [∀ j, TopologicalSpace (X j)] [TopologicalSpace Y] [Zero Y]

/-- A product with the same coordinate target uses the disjoint union of
the sets of coordinates. -/
def product [Countable J] (M : ∀ j, Model (X j) (D j) Y) :
    Model (∀ j, X j) (Σ j, D j) Y where
  f x p := (M p.1).f (x p.1) p.2
  embedding := by
    let e : (∀ j, D j → Y) ≃ₜ ((Σ j, D j) → Y) := {
      toFun := fun z p ↦ z p.1 p.2
      invFun := fun z j d ↦ z ⟨j, d⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun p ↦ (continuous_apply p.2).comp (continuous_apply p.1)
      continuous_invFun := continuous_pi fun j ↦
        continuous_pi fun d ↦ continuous_apply (⟨j, d⟩ : Σ j, D j)
    }
    exact e.isEmbedding.comp (IsEmbedding.piMap fun j ↦ (M j).embedding)
  small x := by
    refine (countable_iUnion fun j ↦ ((M j).small (x j)).image (Sigma.mk j)).mono ?_
    rintro ⟨j, d⟩ h
    exact mem_iUnion.mpr ⟨j, d, h, rfl⟩
  finite y hy := by
    choose x hx using fun j ↦ (M j).finite (fun d ↦ y ⟨j, d⟩)
      (hy.preimage sigma_mk_injective.injOn)
    exact ⟨x, funext fun p ↦ congrFun (hx p.1) p.2⟩

end Model

end TopologyByExample.SparseCube
