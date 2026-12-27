/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPowerNatural
public import TopologyByExample.Spaces.CWSquareTrace
import all TopologyByExample.Spaces.CWSquareTrace
import all TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# Natural cup squares evaluated on a product

A two-cycle gives a four-cycle on the cartesian square. For every map
out of that product with the same action on the two axes, the natural
cup square evaluates on the image as twice the square of the original
evaluation on the axis.

This adapts the computation by Lucas Wiman in the complex projective
plane proof and its application in the four-square complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CupPower

open ComplexPlane SquareTrace OpenProblems.Solutions.HSpaceObstruction

variable {X : Type} [TopologicalSpace X]

/-- The product class is independent of the target, the map, and the
functional being squared. -/
theorem square_product [PathConnectedSpace X]
    (h₁ : Subsingleton (SingularHomology ℚ X 1)) (o : X) (z : SingularHomology ℚ X 2) :
    ∃ w : SingularHomology ℚ (X × X) 4,
      ∀ (Y : Type) [TopologicalSpace Y] [Nonempty Y] (g : C(X × X, Y)),
      singularHomologyMap ℚ (g.comp (alongSecond o)) 2 =
        singularHomologyMap ℚ (g.comp (alongFirst o)) 2 →
      ∀ l : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ,
        power even_two l 2 (singularHomologyMap ℚ g 4 w) =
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
  refine ⟨hc 4 w, ?_⟩
  intro Y _ _ g hg l
  let a := l.comp (hc 2)
  have ha (v) : a (bd v) = 0 := by simp only [a, LinearMap.comp_apply, hc_bd, map_zero]
  let D := operator even_two l
  have he : a (D.app (ContinuousMap.id Y) (push g w)) =
      2 * a (push (g.comp (alongFirst o)) x) ^ 2 := by
    refine square_pairing D F g (g.comp (alongFirst o)) ha ?_ x hx hx₀
    intro u v hu hv
    simp only [LinearMap.comp_apply, axes_homology h₁ F g o hg u v hu hv, map_add,
      map_smul, smul_eq_mul]
  have hp := power_evaluate even_two l D 2 g w hw hw₄
  rw [pair_succ, pair_one, push_id] at hp
  have hs : a (push (g.comp (alongFirst o)) x) =
      l (singularHomologyMap ℚ (g.comp (alongFirst o)) 2 z) := by
    rw [show a = l.comp (hc 2) from rfl, LinearMap.comp_apply, hc_push 2 _ x hx,
      show hc 2 x = z from hc_rep 2 z]
  rw [hs] at he
  exact hp.trans he

end TopologyByExample.CupPower
