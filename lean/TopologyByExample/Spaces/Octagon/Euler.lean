/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Assembly
public import TopologyByExample.Theorems.SparseTwin030

/-!
# Euler characteristic of the octagon

A two-page double has Euler characteristic zero, so each new product
attached along such a double contributes zero to the Euler sum. The
remaining central product has factors of Euler characteristic minus
two and two, respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

open CWComplexes Bridge

variable {X Y A : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace A]
  {a b c d : ℤ}

theorem euler_bridge (f : C(A, X)) (g : C(A, Y))
    (hx : HasEuler X a) (hy : HasEuler Y b) (ha : HasEuler A c) :
    HasEuler (Bridge f g) (a + b - c) :=
  HasEulerOver.union (openU _ _) (openV _ _) (cover _ _)
    (HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ (equivU _ _)) hx)
    (HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ (equivV _ _)) hy)
    (HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ (middle _ _)) ha)

theorem euler_sum (hx : HasEuler X a) (hy : HasEuler Y b) : HasEuler (X ⊕ Y) (a + b) := by
  let U := range (Sum.inl : X → X ⊕ Y)
  let V := range (Sum.inr : Y → X ⊕ Y)
  have hu : IsOpen U := isOpen_range_inl
  have hv : IsOpen V := isOpen_range_inr
  have hc : U ∪ V = univ := by
    apply eq_univ_of_forall
    rintro (x | y)
    · exact Or.inl ⟨x, rfl⟩
    exact Or.inr ⟨y, rfl⟩
  have : IsEmpty ↥(U ∩ V) := by
    constructor
    rintro ⟨_, ⟨x, rfl⟩, ⟨_, h⟩⟩
    cases h
  have hz : HasEuler ↥(U ∩ V) 0 := by
    simpa using HasEulerOver.of_discrete (K := ℚ) (Z := ↥(U ∩ V))
  let e : X ≃ₜ U := IsClosedEmbedding.inl.isEmbedding.toHomeomorph
  let d : Y ≃ₜ V := IsClosedEmbedding.inr.isEmbedding.toHomeomorph
  simpa only [sub_zero] using HasEulerOver.union hu hv hc
    (HasEulerOver.of_homeomorph e.symm hx) (HasEulerOver.of_homeomorph d.symm hy) hz

theorem euler_two {Z : Bool → Type} [∀ i, TopologicalSpace (Z i)]
    (hx : HasEuler (Z false) a) (hy : HasEuler (Z true) b) :
    HasEuler (Σ i, Z i) (a + b) :=
  HasEulerOver.of_homeomorph (two Z).symm (euler_sum hx hy)

theorem euler_three {Z : Fin 3 → Type} [∀ i, TopologicalSpace (Z i)]
    (hx : HasEuler (Z 0) a) (hy : HasEuler (Z 1) b) (hz : HasEuler (Z 2) c) :
    HasEuler (Σ i, Z i) (a + (b + c)) :=
  HasEulerOver.of_homeomorph (three Z).symm (euler_sum hx (euler_sum hy hz))

theorem euler_four {Z : Side → Type} [∀ i, TopologicalSpace (Z i)]
    (hx : HasEuler (Z (false, false)) a) (hy : HasEuler (Z (false, true)) b)
    (hz : HasEuler (Z (true, false)) c) (hw : HasEuler (Z (true, true)) d) :
    HasEuler (Σ i, Z i) ((a + b) + (c + d)) :=
  HasEulerOver.of_homeomorph (four Z).symm (euler_sum (euler_sum hx hy) (euler_sum hz hw))

theorem euler_unit : HasEuler Unit 1 := by
  simpa [Nat.card_eq_fintype_card] using HasEulerOver.of_discrete (K := ℚ) (Z := Unit)

theorem euler_theta : HasEuler Theta (-1) :=
  euler_bridge _ _ euler_unit euler_unit
    (euler_three (Z := fun _ ↦ Unit) euler_unit euler_unit euler_unit)

theorem euler_loop : HasEuler Loop 0 :=
  euler_bridge _ _ euler_unit euler_unit
    (euler_two (Z := fun _ ↦ Unit) euler_unit euler_unit)

theorem euler_circle : HasEuler Turn 0 := HasEulerOver.of_homeomorph angle.symm euler_loop

theorem euler_cuffs : HasEuler Cuffs 0 :=
  euler_three (Z := fun _ ↦ Turn) euler_circle euler_circle euler_circle

theorem Surface.euler : HasEuler Surface (-2) :=
  euler_bridge _ _ euler_theta euler_theta euler_cuffs

theorem Core.euler (b : Bool) : HasEuler (Core b) (-1) :=
  euler_bridge _ _ euler_theta euler_cuffs euler_cuffs

theorem Double.euler : HasEuler Double 0 :=
  euler_bridge _ _ Surface.euler (euler_two (Core.euler _) (Core.euler _))
    (euler_two (Z := fun _ ↦ Surface) Surface.euler Surface.euler)

theorem Book.euler : HasEuler Book 2 :=
  euler_bridge _ _ Surface.euler
    (euler_four (Z := fun i ↦ Core i.1) (Core.euler _) (Core.euler _) (Core.euler _)
    (Core.euler _))
    (euler_four (Z := fun _ ↦ Surface) Surface.euler Surface.euler Surface.euler Surface.euler)

theorem euler_outer (i : Side) : HasEuler (Core i.1 × Double) 0 := by
  have := Spine.cw (mult i.1)
  exact (Core.euler i.1).prod Double.euler

theorem Octagon.euler : HasEuler Octagon (-4) := by
  have := Surface.cw
  have hi := Surface.euler.prod Double.euler
  exact euler_bridge (collect inner) (family outer) (Surface.euler.prod Book.euler)
    (euler_four (euler_outer _) (euler_outer _) (euler_outer _) (euler_outer _))
    (euler_four hi hi hi hi)

theorem Octagon.not_eulerCharacteristicZero : ¬ EulerCharacteristicZeroSpace Octagon :=
  fun h ↦ (by decide : (-4 : ℤ) ≠ 0) (Octagon.euler.zero_iff.mp h)

end TopologyByExample.CWOctagon
