/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CliqueComplex.Subdivision

/-!
# Relabelling a clique complex

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CliqueComplex

variable {V W : Type*} [Fintype V] [Fintype W] {R : V → V → Prop} {S : W → W → Prop}

private def pull (e : V ≃ W) (h : ∀ i j, R i j ↔ S (e i) (e j))
    (w : Realization S) : Realization R :=
  ⟨fun i ↦ w.val (e i), fun _ ↦ w.property.1 _, (Equiv.sum_comp e w.val).trans w.property.2.1,
    fun ⦃_ _⦄ hi hj ↦ (h _ _).mpr (w.property.2.2 hi hj)⟩

private theorem continuous_pull (e : V ≃ W) (h : ∀ i j, R i j ↔ S (e i) (e j)) :
    Continuous (pull e h) := by
  exact (continuous_pi (fun i ↦ (continuous_apply (e i)).comp
    (continuous_subtypeVal (p := fun w : W → ℝ ↦ (∀ x, 0 ≤ w x) ∧ (∑ x, w x) = 1 ∧
      ∀ ⦃x y⦄, 0 < w x → 0 < w y → S x y)))).subtype_mk _

/-- A bijection preserving and reflecting adjacency relabels barycentric coordinates. -/
def relabel (e : V ≃ W) (h : ∀ i j, R i j ↔ S (e i) (e j)) :
    Realization R ≃ₜ Realization S where
  toFun := pull e.symm fun i j ↦ by simpa using (h (e.symm i) (e.symm j)).symm
  invFun := pull e h
  left_inv w := by
    apply Subtype.ext
    funext i
    change w.val (e.symm (e i)) = w.val i
    rw [e.symm_apply_apply]
  right_inv u := by
    apply Subtype.ext
    funext i
    change u.val (e (e.symm i)) = u.val i
    rw [e.apply_symm_apply]
  continuous_toFun := continuous_pull _ _
  continuous_invFun := continuous_pull _ _

end TopologyByExample.CliqueComplex
