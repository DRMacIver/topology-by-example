/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth
public import TopologyByExample.Theorems.Kunneth.SlantCross
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A retraction for integral cross products

An integral class admitting a dual functional gives a split injection
by crossing, provided the second space has projective homology. In
positive degree the image lies in the kernel of the first projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologyByExample.CWComplexes.Hopf

namespace TopologyByExample.Kunneth

universe u

attribute [local instance] integral

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]

/-- A functional evaluating to one on the chosen class splits the
cross product with it. -/
theorem cross_split [∀ n, Module.Projective ℤ (SingularHomology ℤ Y n)]
    (i j : ℕ) (y : SingularHomology ℤ Y j)
    (l : SingularHomology ℤ Y j →ₗ[ℤ] ℤ) (hl : l y = 1) :
    ∃ r : SingularHomology ℤ (X × Y) (i + j) →ₗ[ℤ] SingularHomology ℤ X i,
      ∀ x, r (cross X Y i j x y) = x := by
  refine ⟨slant X Y (evaluate Y j l) (evaluate_d Y j l) (i + j) i, fun x ↦ ?_⟩
  exact (slant_cross X Y i j l x y).trans (by rw [hl, one_smul])

/-- A positive-degree class on the second factor gives a cross product
in the kernel of the first projection. -/
theorem fst_cross (i j : ℕ) (hj : 0 < j) (x : SingularHomology ℤ X i)
    (y : SingularHomology ℤ Y j) :
    singularHomologyMap ℤ (ContinuousMap.fst : C(X × Y, X)) (i + j) (cross X Y i j x y) = 0 := by
  let p := ContinuousMap.const Y (PUnit.unit : PUnit.{u + 1})
  have h : Subsingleton (SingularHomology ℤ PUnit.{u + 1} j) :=
    contractible_singularHomology_subsingleton ℤ hj
  have he : (ContinuousMap.fst : C(X × Y, X)) =
      (ContinuousMap.fst : C(X × PUnit.{u + 1}, X)).comp ((ContinuousMap.id X).prodMap p) := rfl
  rw [he, singularHomologyMap_comp]
  change singularHomologyMap ℤ (ContinuousMap.fst : C(X × PUnit.{u + 1}, X)) (i + j)
    (singularHomologyMap ℤ ((ContinuousMap.id X).prodMap p) (i + j) _) = _
  rw [cross_natural, Subsingleton.elim (singularHomologyMap ℤ p j y) 0, map_zero, map_zero]

assert_standard_axioms cross_split
assert_standard_axioms fst_cross

end TopologyByExample.Kunneth
