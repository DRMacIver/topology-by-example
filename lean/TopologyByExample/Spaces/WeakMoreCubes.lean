/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductSwitch
public import TopologyByExample.Theorems.PathToArc

/-!
# Closed finite cubes in mixed weak powers

An arc in the group, placed independently in finitely many positions,
gives each finite cube as a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] [T2Space G] {L : Set I}

/-- A copy of a cube along any given injection of its positions. -/
theorem cube_along {n : ℕ} (e : Fin n ↪ I) {p : unitInterval → G}
    (hp : Continuous p) (hi : Function.Injective p) :
    ∃ f : (Fin n → unitInterval) → Mixed G L, IsClosedEmbedding f ∧
      ∀ x j, (f x).val (e j) = Sum.inl (p (x j)) := by
  let r := Equiv.ofInjective e e.injective
  let v (x : Fin n → unitInterval) (i : range e) := (Sum.inl (p (x (r.symm i))) : Factor G)
  let f (x : Fin n → unitInterval) := fill (base G L) (finite_range e) (v x)
  have hc : Continuous f := (continuous_fill _ (finite_range e)).comp
    (continuous_pi fun i ↦ continuous_inl.comp (hp.comp (continuous_apply (r.symm i))))
  have he (x : Fin n → unitInterval) (j : Fin n) :
      (f x).val (e j) = Sum.inl (p (x j)) := by
    dsimp [f]
    rw [fill_in _ _ (mem_range_self j)]
    exact congrArg (fun k ↦ (Sum.inl (p (x k)) : Factor G)) (r.symm_apply_apply j)
  refine ⟨f, hc.isClosedEmbedding ?_, he⟩
  intro x y h
  funext j
  apply hi
  apply Sum.inl.inj (β := Unit)
  rw [← he x j, ← he y j, h]

variable [Infinite I] [Nontrivial G] [PathConnectedSpace G]

theorem closed_cubes (n : ℕ) :
    ∃ f : (Fin n → unitInterval) → Mixed G L, IsClosedEmbedding f := by
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  obtain ⟨q⟩ := PathConnectedSpace.joined a b
  obtain ⟨p, hp, _⟩ := PathLoopErasure.path_contains_injective q hn
  let e : Fin n ↪ I := (⟨Fin.val, Fin.val_injective⟩ : Fin n ↪ ℕ).trans (Infinite.natEmbedding I)
  obtain ⟨f, hf, _⟩ := cube_along (L := L) e p.continuous hp
  exact ⟨f, hf⟩

end TopologyByExample.WeakProduct.Switch
