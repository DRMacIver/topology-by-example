/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Action
public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Axes

/-!
# A trace identity from the square of a degree-two class

Suppose the second and fourth rational homology groups of Y have rank one.
Let i : X → Y be surjective on second homology, and assume the two copies
of i extend from the axes to a map μ : X × X → Y. If X is path connected
with vanishing first rational homology, every self-map of Y acts in degree
four by the square of its scalar in degree two.

Choose a cycle on X pairing to one with a degree-two class pulled back from Y.
The square of that class evaluates to two on the image of the product cycle.
Postcomposing μ by the self-map computes the evaluation a second way.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [PathConnectedSpace X]

/-- An extension over the product detects the square of a degree-two generator. -/
theorem trace_square (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₂ : Module.finrank ℚ (SingularHomology ℚ Y 2) = 1)
    (h₄ : Module.finrank ℚ (SingularHomology ℚ Y 4) = 1)
    (i : C(X, Y)) (hi : Function.Surjective (singularHomologyMap ℚ i 2))
    (μ : C(X × X, Y)) (o : X) (hl : ∀ x, μ (o, x) = i x) (hr : ∀ x, μ (x, o) = i x)
    (f : C(Y, Y)) : tr f 4 = (tr f 2) ^ 2 := by
  obtain ⟨e⟩ := Module.nonempty_linearEquiv_of_finrank_eq_one h₂
  obtain ⟨v, hv⟩ := hi (e 1)
  let a : Total ℚ Y →ₗ[ℚ] ℚ := e.symm.toLinearMap.comp (hc 2)
  have ha (w) : a (bd w) = 0 := by simp [a]
  have heven (w) : a (parity w) = (-1 : ℚ) ^ 2 * a w := by simp [a, parity_two]
  have hcap := exists_cap a ha 2 heven (i o)
  rw [neg_one_sq] at hcap
  obtain ⟨D⟩ := hcap
  let b := a.comp (D.app (ContinuousMap.id Y))
  have hb (w) : b (bd w) = 0 := by
    rw [LinearMap.comp_apply, ← one_smul ℚ (D.app _ _), ← D.boundary, ha]
  let z := rep 2 v
  have hz : bd z = 0 := bd_rep _ _
  have hz₂ : part 2 z = z := inc_proj_rep 2 v
  have hz₀ : aug z = 0 := by rw [← hz₂, aug_part_succ]
  have hpair : a (push i z) = 1 := by
    simp only [a, LinearMap.comp_apply, hc_push _ _ _ hz, LinearEquiv.coe_toLinearMap]
    rw [show hc 2 z = v from hc_rep 2 v, hv, e.symm_apply_apply]
  obtain ⟨F⟩ := exists_cross ℚ X
  let j := ContinuousMap.id X
  let w := F.app j j z z
  have hw : bd w = 0 := by simp [w, F.boundary, diff_apply, hz]
  have hw₄ : part 4 w = w := F.degree j j 2 2 z z hz₂ hz₂
  have sq (g : C(X × X, Y)) (u : C(X, Y)) (gl : ∀ x, g (o, x) = u x)
      (gr : ∀ x, g (x, o) = u x) : b (push g w) = 2 * (a (push u z)) ^ 2 := by
    refine square_pairing D F g u ha ?_ z hz hz₀
    intro x y hx hy
    simp only [a, LinearMap.comp_apply, axes h₁ F g u o gl gr x y hx hy, map_add, map_smul,
      smul_eq_mul]
  have hw₂ := sq μ i hl hr
  rw [hpair, one_pow, mul_one] at hw₂
  have hf := sq (f.comp μ) (f.comp i) (fun x ↦ congrArg f (hl x)) (fun x ↦ congrArg f (hr x))
  rw [← push_push, ← push_push,
    eval_push h₄ f b hb _ (by simp [hw]) (by rw [part_push, hw₄]),
    eval_push h₂ f a ha _ (by simp [hz]) (by rw [part_push, hz₂]), hw₂, hpair] at hf
  linarith

end TopologyByExample.ComplexPlane
