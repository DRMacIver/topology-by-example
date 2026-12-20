/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameStageSquare

/-!
# Adjoining one product of spheres

Map the two spheres of the barbell into a product along its axes and
into the previous space by a single map on both spheres. Passing to the
double cylinder preserves second homology and adds one summand in degree
four. On second homology the two new axes both realise the chosen map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset DoubleCylinder CWSquare.CylinderMV Function

variable {B : Type} [PartialOrder B] (u : S →o B)

/-- Attach one square along a pair of identical maps. -/
abbrev Step := DoubleCylinder axes (pair u u rfl)

namespace Step

/-- The inclusion of the new product. -/
def square : S × S →o Step u := ⟨left, fun _ _ h ↦ h⟩

/-- The inclusion of the previous stage. -/
def prev : B →o Step u := ⟨right, fun _ _ h ↦ h⟩

variable [TopologicalSpace B] [Topology.IsUpperSet B]

/-- A step over a simply connected space is simply connected. -/
theorem simple [SimplyConnectedSpace B] : SimplyConnectedSpace (Step u) := by
  have := simpleA
  have := simpleSquare
  exact simplyConnected_doubleCylinder axes (pair u u rfl)

variable (R : Type) [CommRing R]

/-- The previous stage maps isomorphically onto the new one in degree two. -/
theorem second : Bijective (singularHomologyMap R (continuousMap (prev u)) 2) :=
  right_iso R axes (pair u u rfl) 1 (axes_injective R 1) (axes_bijective R)

/-- In degree four the new product contributes a free summand of rank one. -/
def fourth : SingularHomology R (Step u) 4 ≃ₗ[R] R × SingularHomology R B 4 := by
  have := vanishA R 4 (by decide) (by decide)
  exact (cylinderSum axes (pair u u rfl) R 3 (axes_injective R 3)).symm.trans
    ((fourthSquare R).prodCongr (LinearEquiv.refl R _))

/-- The other positive degrees stay zero if they were zero before. -/
theorem vanish (n : ℕ) (hn : 1 ≤ n) (h₂ : n ≠ 2) (h₄ : n ≠ 4)
    (hb : Subsingleton (SingularHomology R B n)) :
    Subsingleton (SingularHomology R (Step u) n) := by
  cases n with
  | zero => omega
  | succ k =>
    have := vanishA R (k + 1) hn h₂
    have := vanishSquare R (k + 1) hn h₂ h₄
    exact (cylinderSum axes (pair u u rfl) R k (axes_injective R k)).symm.toEquiv.subsingleton

private theorem both (x y : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (square u)) 2
      (singularHomologyMap R (continuousMap axis₁) 2 x +
        singularHomologyMap R (continuousMap axis₂) 2 y) =
    singularHomologyMap R (continuousMap (prev u)) 2
      (singularHomologyMap R (continuousMap u) 2 x +
        singularHomologyMap R (continuousMap u) 2 y) := by
  have h := commute R axes (pair u u rfl) 2 (secondA R (x, y))
  rw [axes, pair_second, pair_second] at h
  exact h

/-- The first axis agrees with the chosen map in degree two. -/
theorem axis₁_eq (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (square u)) 2
      (singularHomologyMap R (continuousMap axis₁) 2 x) =
    singularHomologyMap R (continuousMap (prev u)) 2
      (singularHomologyMap R (continuousMap u) 2 x) := by
  simpa only [map_zero, add_zero] using both u R x 0

/-- The second axis agrees with the chosen map in degree two. -/
theorem axis₂_eq (x : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap (square u)) 2
      (singularHomologyMap R (continuousMap axis₂) 2 x) =
    singularHomologyMap R (continuousMap (prev u)) 2
      (singularHomologyMap R (continuousMap u) 2 x) := by
  simpa only [map_zero, zero_add] using both u R 0 x

end Step

end TopologyByExample.CWFrame
