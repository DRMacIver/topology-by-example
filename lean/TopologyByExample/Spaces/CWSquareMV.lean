/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMVAxes
public import TopologyByExample.Spaces.CWSquareMVStable

/-!
# Homology of the two attached cylinders

The product contributes its fourth homology, while its two coordinate axes
give the same isomorphism in degree two. Every other positive group vanishes.
The calculation holds for both integral and rational coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open FinitePoset.DoubleCylinder FinitePoset.HigmanAspherical.FreeSeam Function CylinderMV

variable (R : Type) [CommRing R]

private theorem incl_comp (n : ℕ) (x : SingularHomology R (B × B) n) :
    singularHomologyMap R (continuousMap incl) n x =
      singularHomologyMap R (atLeft stable attachment) n
        (singularHomologyMap R (atLeft f g) n x) := by
  rw [push]
  rfl

/-- Identifying the two axes makes their images in second homology equal. -/
theorem axes_equal (x : SingularHomology R B 2) :
    singularHomologyMap R ((continuousMap incl).comp (continuousMap axis₁)) 2 x =
      singularHomologyMap R ((continuousMap incl).comp (continuousMap axis₂)) 2 x := by
  rw [← push, ← push, incl_comp, incl_comp, axis₁_right, axis₂_right]

variable [Coeff R]

/-- Either coordinate axis carries all the homology in degree two. -/
theorem axis_second :
    Bijective (singularHomologyMap R ((continuousMap incl).comp (continuousMap axis₁)) 2) := by
  have eq : ⇑(singularHomologyMap R ((continuousMap incl).comp (continuousMap axis₁)) 2) =
      (singularHomologyMap R (atLeft stable attachment) 2) ∘
        (singularHomologyMap R (atRight f g) 2) := by
    funext x
    rw [← push, incl_comp, axis₁_right]
    rfl
  rw [eq]
  exact (attach_iso R 1 le_rfl).comp (right_second R)

/-- The product inclusion induces isomorphisms in all degrees above two. -/
theorem incl_higher (n : ℕ) (hn : 2 ≤ n) :
    Bijective (singularHomologyMap R (continuousMap incl) (n + 1)) := by
  have eq : ⇑(singularHomologyMap R (continuousMap incl) (n + 1)) =
      (singularHomologyMap R (atLeft stable attachment) (n + 1)) ∘
        (singularHomologyMap R (atLeft f g) (n + 1)) := funext (incl_comp R _)
  rw [eq]
  exact (attach_iso R n (by omega)).comp (left_higher R n hn)

/-- Fourth homology comes from the product of the two aspherical homology spheres. -/
theorem incl_fourth : Bijective (singularHomologyMap R (continuousMap incl) 4) :=
  incl_higher R 3 (by decide)

/-- Second homology is free of rank one, identified by the first coordinate axis. -/
def secondD : SingularHomology R D 2 ≃ₗ[R] R :=
  (LinearEquiv.ofBijective
    (singularHomologyMap R ((continuousMap incl).comp (continuousMap axis₁)) 2).hom
    (axis_second R)).symm.trans (second R)

/-- Fourth homology is free of rank one, identified by inclusion of the product. -/
def fourthD : SingularHomology R D 4 ≃ₗ[R] R :=
  (LinearEquiv.ofBijective (singularHomologyMap R (continuousMap incl) 4).hom
    (incl_fourth R)).symm.trans (fourth R)

/-- No other positive homology survives the attachments. -/
theorem vanishD (n : ℕ) (hn : 1 ≤ n) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
    Subsingleton (SingularHomology R D n) := by
  match n with
  | 0 | 2 => omega
  | 1 => exact first_vanish R
  | k + 3 =>
    have := vanish_prod R (k + 3) hn h₂ h₄
    exact (incl_higher R (k + 2) (by omega)).2.subsingleton

end TopologyByExample.CWSquare
