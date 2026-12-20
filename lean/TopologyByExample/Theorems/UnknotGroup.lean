/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.ContinuousMap
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.TypeStar

/-!
# Two-sided convergence of homeomorphisms

Equip the homeomorphisms of a compact metrizable space with the compact-open
topology on both the map and its inverse. This is a closed subspace of the
product of two function spaces, so it admits a compatible complete metric.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Unknot

variable {X : Type*} [TopologicalSpace X]

/-- A homeomorphism as a pair of inverse continuous maps. -/
def directions (h : X ≃ₜ X) : C(X, X) × C(X, X) :=
  (h.toContinuousMap, h.symm.toContinuousMap)

/-- The topology of compact-open convergence on both maps and inverses. -/
scoped instance homeomorphTopology : TopologicalSpace (X ≃ₜ X) :=
  .induced directions inferInstance

theorem inducing_directions : IsInducing (directions (X := X)) := ⟨rfl⟩

theorem continuous_forward : Continuous fun h : X ≃ₜ X ↦ h.toContinuousMap :=
  inducing_directions.continuous.fst

theorem continuous_reverse : Continuous fun h : X ≃ₜ X ↦ h.symm.toContinuousMap :=
  inducing_directions.continuous.snd

theorem continuous_inverse : Continuous fun h : X ≃ₜ X ↦ h.symm :=
  inducing_directions.continuous_iff.mpr <| continuous_reverse.prodMk continuous_forward

theorem continuous_at_point (x : X) : Continuous fun h : X ≃ₜ X ↦ h x :=
  (show Continuous fun f : C(X, X) ↦ f x from continuous_eval_const _).comp continuous_forward

variable [CompactSpace X]

theorem continuous_trans [T2Space X] :
    Continuous fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2 :=
  inducing_directions.continuous_iff.mpr <|
    (ContinuousMap.continuous_comp'.comp
      ((continuous_forward.comp continuous_fst).prodMk
        (continuous_forward.comp continuous_snd))).prodMk
    (ContinuousMap.continuous_comp'.comp
      ((continuous_reverse.comp continuous_snd).prodMk
        (continuous_reverse.comp continuous_fst)))

/-- A compact-open limit of pairs of mutually inverse maps is again such a pair. -/
theorem closedEmbedding_directions [T2Space X] :
    IsClosedEmbedding (directions (X := X)) := by
  have he : range (directions (X := X)) =
      {p : C(X, X) × C(X, X) | p.2.comp p.1 = .id X ∧ p.1.comp p.2 = .id X} := by
    ext p
    constructor
    · rintro ⟨h, rfl⟩
      exact ⟨ContinuousMap.ext h.left_inv, ContinuousMap.ext h.right_inv⟩
    · rintro ⟨h₁, h₂⟩
      let h : X ≃ₜ X :=
        { toFun := p.1
          invFun := p.2
          left_inv := fun x ↦ DFunLike.congr_fun h₁ x
          right_inv := fun x ↦ DFunLike.congr_fun h₂ x }
      exact ⟨h, rfl⟩
  refine ⟨⟨inducing_directions, fun f g h ↦ ?_⟩, ?_⟩
  · exact Homeomorph.ext fun x ↦ congrArg (fun p : C(X, X) × C(X, X) ↦ p.1 x) h
  · rw [he, ofPred_and]
    exact (isClosed_eq ContinuousMap.continuous_comp' continuous_const).inter
      (isClosed_eq (ContinuousMap.continuous_comp'.comp continuous_swap) continuous_const)

/-- Complete metrizability of the homeomorphism group of a compact metrizable space. -/
scoped instance homeomorphCompletelyMetrizable [MetrizableSpace X] :
    IsCompletelyMetrizableSpace (X ≃ₜ X) := by
  let := metrizableSpaceMetric X
  exact closedEmbedding_directions.IsCompletelyMetrizableSpace

end TopologyByExample.Unknot
