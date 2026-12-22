/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareTrace
import all TopologyByExample.Spaces.CWSquareTrace
import all TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# Simultaneous evaluations of degree-two squares on products

Choose a product of two copies of one two-cycle. Each linear functional on
the second homology of the target yields a functional in degree four testing
all images of this product under maps whose axes agree on second homology.

The proof adapts the pairing calculation of Lucas Wiman in `ComplexPlane`
and its application in `SquareTrace`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWFrame

open ComplexPlane SquareTrace OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluating on the chosen representative gives the same result as evaluating
on any homogeneous cycle representing the class. -/
private theorem evaluate {n : ℕ} (b : Total ℚ Y →ₗ[ℚ] ℚ) (hb : ∀ v, b (bd v) = 0)
    (g : C(X, Y)) (w : Total ℚ X) (hw : bd w = 0) (hn : part n w = w) :
    (b.comp (rep n)) (singularHomologyMap ℚ g n (hc n w)) = b (push g w) := by
  obtain ⟨v, hv⟩ := rep_hc n (push g w) (by rw [bd_push, hw, map_zero])
    (show part n (push g w) = push g w by rw [part_push, hn])
  have h := congrArg b hv
  rw [map_sub, hb, sub_eq_zero, hc_push n g w hw] at h
  exact h.symm

/-- A single product class tests every square simultaneously for every map whose
two axes induce the same map in degree two. -/
theorem square_pair (Y : Type) [TopologicalSpace Y] {X : Type} [TopologicalSpace X]
    [PathConnectedSpace X] (h₁ : Subsingleton (SingularHomology ℚ X 1)) (o : X)
    (z : SingularHomology ℚ X 2) :
    ∃ w : SingularHomology ℚ (X × X) 4, ∀ l : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ,
      ∃ b : SingularHomology ℚ Y 4 →ₗ[ℚ] ℚ, ∀ g : C(X × X, Y),
        singularHomologyMap ℚ (g.comp (alongSecond o)) 2 =
          singularHomologyMap ℚ (g.comp (alongFirst o)) 2 →
        b (singularHomologyMap ℚ g 4 w) =
          2 * l (singularHomologyMap ℚ (g.comp (alongFirst o)) 2 z) ^ 2 := by
  let x := rep 2 z
  have hx : bd x = 0 := bd_rep _ _
  have hx₂ : part 2 x = x := inc_proj_rep 2 z
  have hx₀ : aug x = 0 := by rw [← hx₂, aug_part_succ]
  obtain ⟨F⟩ := exists_cross ℚ X
  let j := ContinuousMap.id X
  let w := F.app j j x x
  have hw : bd w = 0 := by
    simp only [w, F.boundary, diff_apply, hx, map_zero, LinearMap.zero_apply, add_zero]
  have hw₄ : part 4 w = w := F.degree j j 2 2 x x hx₂ hx₂
  refine ⟨hc 4 w, fun l ↦ ?_⟩
  rcases isEmpty_or_nonempty Y with h | hy
  · exact ⟨0, fun g _ ↦ (h.false (g (o, o))).elim⟩
  obtain ⟨y⟩ := hy
  let a := l.comp (hc 2)
  have ha (v) : a (bd v) = 0 := by simp only [a, LinearMap.comp_apply, hc_bd, map_zero]
  have heven (v) : a (parity v) = (-1 : ℚ) ^ 2 * a v := by
    simp only [a, LinearMap.comp_apply, parity_two, neg_one_sq, one_mul]
  have hcap := exists_cap a ha 2 heven y
  rw [neg_one_sq] at hcap
  obtain ⟨D⟩ := hcap
  let b := a.comp (D.app (ContinuousMap.id Y))
  have hb (v) : b (bd v) = 0 := by
    rw [LinearMap.comp_apply, ← one_smul ℚ (D.app _ _), ← D.boundary, ha]
  refine ⟨b.comp (rep 4), fun g hg ↦ ?_⟩
  have pair : b (push g w) = 2 * a (push (g.comp (alongFirst o)) x) ^ 2 := by
    refine square_pairing D F g (g.comp (alongFirst o)) ha ?_ x hx hx₀
    intro u v hu hv
    simp only [a, LinearMap.comp_apply, axes_homology h₁ F g o hg u v hu hv, map_add,
      map_smul, smul_eq_mul]
  rw [evaluate b hb g w hw hw₄, pair, LinearMap.comp_apply, hc_push 2 _ x hx,
    show hc 2 x = z from hc_rep 2 z]

end TopologyByExample.CWFrame
