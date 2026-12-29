/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Coordinates

/-!
# Complementary pairs of pages

Use the winding triples (3,4,3) and (4,5,5), with a negative twist on
the first and third annuli in each page. The two boundary maps taken
together identify the integral first homology of the common surface
with the direct sum of the first homology of the two pages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

/-- The two triples of multiplicities on the cores. -/
def mult (b : Bool) : Fin 3 → ℕ := if b then ![4, 5, 5] else ![3, 4, 3]

/-- The twist signs on the three annuli. -/
def twist : Fin 3 → ℤ := ![-1, 1, -1]

theorem mult_large (b : Bool) (i : Fin 3) : 3 ≤ mult b i := by
  revert b i
  decide

theorem mult_pos (b : Bool) (i : Fin 3) : 0 < mult b i :=
  lt_of_lt_of_le (by decide) (mult_large b i)

theorem mult_consecutive (b : Bool) : mult b 1 = mult b 0 + 1 := by cases b <;> rfl

theorem twist_sign (i : Fin 3) : twist i = 1 ∨ twist i = -1 := by
  revert i
  decide

/-- The two spine types. -/
abbrev Core (b : Bool) := Spine (mult b)

/-- The attaching map of each page. -/
def attaching (b : Bool) : C(Surface, Core b) := Spine.boundary (mult b) twist

theorem core_aspherical (b : Bool) : AsphericalSpace (Core b) :=
  Spine.aspherical _ (mult_pos b)

theorem core_vanish (b : Bool) (n : ℕ) : Subsingleton (H (Core b) (n + 2)) :=
  Spine.vanish _ (mult_pos b) n

/-- The coordinate system on either spine. -/
def coreCoordinates (b : Bool) : H (Core b) 1 ≃ₗ[ℤ] ℤ × ℤ :=
  Spine.coordinates (mult b) (mult_consecutive b)

/-- The homomorphism induced by one boundary map. -/
def project (b : Bool) := hmap (attaching b) 1

/-- The pair of boundary homomorphisms. -/
def joint : H Surface 1 →ₗ[ℤ] H (Core false) 1 × H (Core true) 1 :=
  (project false).prod (project true)

/-- Coordinates of the two images in the four chosen core classes. -/
def jointCoordinates : (H (Core false) 1 × H (Core true) 1) ≃ₗ[ℤ] (ℤ × ℤ) × ℤ × ℤ :=
  (coreCoordinates false).prodCongr (coreCoordinates true)

/-- The boundary matrix. -/
def boundaryMatrix (z : (ℤ × ℤ) × ℤ × ℤ) : (ℤ × ℤ) × ℤ × ℤ :=
  let ((a, b), c, d) := z
  ((12 * a - 12 * b - 4 * c - 3 * d, 9 * a - 12 * b - 2 * c - 2 * d),
    20 * a - 20 * b - 5 * c - 4 * d, 20 * a - 25 * b - 4 * c - 4 * d)

/-- Its inverse has integral coefficients. -/
def inverseMatrix (z : (ℤ × ℤ) × ℤ × ℤ) : (ℤ × ℤ) × ℤ × ℤ :=
  let ((a, b), c, d) := z
  ((2 * a - 7 * b - 2 * c + 4 * d, 4 * a - 12 * b - 4 * c + 7 * d),
    20 * a - 60 * b - 21 * c + 36 * d, -35 * a + 100 * b + 36 * c - 60 * d)

theorem inverseMatrix_boundaryMatrix (z : (ℤ × ℤ) × ℤ × ℤ) :
    inverseMatrix (boundaryMatrix z) = z := by
  rcases z with ⟨⟨a, b⟩, c, d⟩
  simp only [inverseMatrix, boundaryMatrix, Prod.mk.injEq]
  exact ⟨⟨by ring, by ring⟩, by ring, by ring⟩

theorem boundaryMatrix_inverseMatrix (z : (ℤ × ℤ) × ℤ × ℤ) :
    boundaryMatrix (inverseMatrix z) = z := by
  rcases z with ⟨⟨a, b⟩, c, d⟩
  simp only [inverseMatrix, boundaryMatrix, Prod.mk.injEq]
  exact ⟨⟨by ring, by ring⟩, by ring, by ring⟩

theorem joint_combine (a b c d : ℤ) :
    jointCoordinates (joint (Surface.combine a b c d)) = boundaryMatrix ((a, b), c, d) := by
  change (Spine.coordinates (mult false) (mult_consecutive false)
      (hmap (Spine.boundary (mult false) twist) 1 (Surface.combine a b c d)),
    Spine.coordinates (mult true) (mult_consecutive true)
      (hmap (Spine.boundary (mult true) twist) 1 (Surface.combine a b c d))) = _
  rw [Spine.boundary_combine, Spine.boundary_combine,
    Spine.coordinates_sumCores, Spine.coordinates_sumCores]
  norm_num [mult, twist, boundaryMatrix]
  exact ⟨⟨by ring, by ring⟩, by ring, by ring⟩

theorem joint_bijective : Bijective joint := by
  constructor
  · intro z w he
    obtain ⟨a, b, c, d, rfl⟩ := Surface.span z
    obtain ⟨i, j, k, l, rfl⟩ := Surface.span w
    have hm := congrArg (fun x ↦ inverseMatrix (jointCoordinates x)) he
    change inverseMatrix (jointCoordinates (joint (Surface.combine a b c d))) =
      inverseMatrix (jointCoordinates (joint (Surface.combine i j k l))) at hm
    rw [joint_combine, joint_combine, inverseMatrix_boundaryMatrix, inverseMatrix_boundaryMatrix,
      Prod.mk.injEq, Prod.mk.injEq, Prod.mk.injEq] at hm
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := hm
    rfl
  intro x
  obtain ⟨⟨⟨a, b⟩, c, d⟩, he⟩ : ∃ z : (ℤ × ℤ) × ℤ × ℤ, boundaryMatrix z = jointCoordinates x :=
    ⟨_, boundaryMatrix_inverseMatrix _⟩
  exact ⟨Surface.combine a b c d, jointCoordinates.injective ((joint_combine a b c d).trans he)⟩

/-- The canonical complementary decomposition of the surface homology. -/
def split : H Surface 1 ≃ₗ[ℤ] H (Core false) 1 × H (Core true) 1 :=
  LinearEquiv.ofBijective joint joint_bijective

theorem split_apply (z : H Surface 1) : split z = (project false z, project true z) := rfl

end TopologyByExample.CWOctagon
