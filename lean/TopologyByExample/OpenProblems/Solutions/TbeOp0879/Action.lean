/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0879.Blocks
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Uniform displacement of an action on a compact metric space

The action need only be continuous in the space variable. We cover its inverse maps
by balls in the separable space of continuous self-maps with the uniform metric.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PestovUnitary

/-- The maximum distance moved by an element is a symmetric subadditive displacement.
Approximating the inverse maps gives the covering property for left quotients. -/
public theorem displacement_for_action {G X : Type} [Group G] [MetricSpace X] [CompactSpace X]
    [Nonempty X] (act : G → X → X) (hc : ∀ u, Continuous (act u))
    (ho : ∀ x, act 1 x = x) (hm : ∀ u v x, act (u * v) x = act u (act v x)) :
    ∃ L : Displacement G, ∀ u x, dist (act u x) x ≤ L.len u := by
  let F (g : G) : C(X, X) := ⟨act g, hc g⟩
  let len (g : G) := dist (F g) (ContinuousMap.id X)
  have hle (g : G) (x : X) : dist (act g x) x ≤ len g :=
    ContinuousMap.dist_apply_le_dist (f := F g) (g := ContinuousMap.id X) x
  have invle (g : G) : len g⁻¹ ≤ len g := by
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    change dist (act g⁻¹ x) x ≤ len g
    have h := hle g (act g⁻¹ x)
    rw [← hm, mul_inv_cancel, ho, dist_comm] at h
    exact h
  refine ⟨⟨len, fun g ↦ le_antisymm (invle g) (by simpa using invle g⁻¹), ?_, ?_⟩, hle⟩
  · intro u v
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    change dist (act (u * v) x) x ≤ _
    rw [hm]
    exact (dist_triangle _ (act v x) _).trans (add_le_add (hle u _) (hle v _))
  · intro ε hε
    have : Nonempty C(X, X) := ⟨ContinuousMap.id X⟩
    choose c h using fun u : G ↦ (denseRange_denseSeq C(X, X)).exists_dist_lt (F u⁻¹)
      (half_pos hε)
    refine ⟨c, fun u v huv ↦ ?_⟩
    have h₁ := h u
    rw [huv] at h₁
    have hd : dist (F u⁻¹) (F v⁻¹) ≤ ε :=
      (dist_triangle_right _ _ _).trans
        ((add_le_add h₁.le (h v).le).trans (le_of_eq (add_halves ε)))
    apply ContinuousMap.dist_le_iff_of_nonempty.mpr
    intro x
    have h₂ : dist (act u⁻¹ (act v x)) (act v⁻¹ (act v x)) ≤ ε :=
      ContinuousMap.dist_le_iff_of_nonempty.mp hd (act v x)
    rw [← hm, ← hm, inv_mul_cancel, ho] at h₂
    exact h₂

end TopologyByExample.OpenProblems.Solutions.PestovUnitary
