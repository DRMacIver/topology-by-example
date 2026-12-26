/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeSplit
public import TopologyByExample.Theorems.Banach.Homeomorphisms.SquareIsotopy
public import TopologyByExample.Theorems.Banach.Homeomorphisms.Vertical

/-!
# A commutator moving a Hilbert cube factor

Rotate the first two and the last two factors of a triple of Hilbert
cubes using simultaneous quarter-turns of squares. Both maps lie in
the identity path component. Their commutator carries one factor onto
another, which allows any prescribed homeomorphism to be implemented
on a whole factor inside a normal subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Topology
open scoped unitInterval commutatorElement
open TopologyByExample.Banach.SquareRotation

namespace TopologyByExample.Banach.HomeomorphismGroup

attribute [local instance] homeomorphTopology

/-- Pair the coordinates of two cubes. -/
def pair : Cube × Cube ≃ₜ (ℕ → I × I) where
  toFun x n := (x.1 n, x.2 n)
  invFun y := (fun n ↦ (y n).1, fun n ↦ (y n).2)
  left_inv _ := rfl
  right_inv _ := rfl

/-- Turn each paired square simultaneously. -/
def turnPair (t : I) : (Cube × Cube) ≃ₜ (Cube × Cube) :=
  pair.trans ((Homeomorph.piCongrRight (fun _ ↦ quarterTurn t)).trans pair.symm)

private theorem continuous_pi_action (R : I → (I × I) ≃ₜ (I × I))
    (hR : Continuous (fun p : I × I × I ↦ R p.1 p.2)) :
    Continuous (fun p : I × Cube × Cube ↦
      pair.symm (fun i : ℕ ↦ R p.1 (p.2.1 i, p.2.2 i))) := by
  refine pair.symm.continuous.comp' (continuous_pi fun i ↦ ?_)
  have hh : Continuous (fun p : I × Cube × Cube ↦ (p.1, p.2.1 i, p.2.2 i)) := by fun_prop
  exact hR.comp' hh

/-- The action on paired cubes is jointly continuous. -/
theorem continuous_turnPair : Continuous (fun p : I × Cube × Cube ↦ turnPair p.1 p.2) :=
  continuous_pi_action quarterTurn continuous_quarterTurn

/-- The simultaneous rotation starts at the identity. -/
theorem turnPair_zero (x : Cube × Cube) : turnPair 0 x = x :=
  pair.injective <| by
    change pair (pair.symm _) = _
    rw [pair.apply_symm_apply]
    exact funext fun i ↦ quarterTurn_zero (pair x i)

/-- The simultaneous quarter-turn swaps the factors and reflects one. -/
theorem turnPair_one (x : Cube × Cube) : turnPair 1 x = (fun i ↦ σ (x.2 i), x.1) := by
  apply pair.injective
  change pair (pair.symm _) = _
  rw [pair.apply_symm_apply]
  exact funext fun i ↦ quarterTurn_one (pair x i)

/-- The path acting on the first two factors. -/
def turnFirst : C(I, Triple ≃ₜ Triple) where
  toFun t := (Homeomorph.prodAssoc Cube Cube Cube).symm.trans
    (((turnPair t).prodCongr (Homeomorph.refl Cube)).trans (Homeomorph.prodAssoc Cube Cube Cube))
  continuous_toFun := by
    rw [isEmbedding_toContinuousMap.continuous_iff]
    apply ContinuousMap.continuous_of_continuous_uncurry
    have h : Continuous (fun p : I × Triple ↦ (p.1, p.2.1, p.2.2.1)) := by fun_prop
    have h' : Continuous (fun p : I × Triple ↦ p.2.2.2) := by fun_prop
    have hh := (continuous_turnPair.comp h).prodMk h'
    exact (Homeomorph.prodAssoc Cube Cube Cube).continuous.comp hh

/-- The action of any path on the last two factors is jointly continuous. -/
theorem continuous_last_action (R : I → (Cube × Cube) ≃ₜ (Cube × Cube))
    (hR : Continuous (fun p : I × Cube × Cube ↦ R p.1 p.2)) :
    Continuous (fun t ↦ (Homeomorph.refl Cube).prodCongr (R t)) := by
  rw [isEmbedding_toContinuousMap.continuous_iff]
  apply ContinuousMap.continuous_of_continuous_uncurry
  have h : Continuous (fun p : I × Triple ↦ (p.1, p.2.2)) := by fun_prop
  have h' : Continuous (fun p : I × Triple ↦ p.2.1) := by fun_prop
  exact h'.prodMk (hR.comp' h)

/-- The path acting on the last two factors. -/
def turnLast : C(I, Triple ≃ₜ Triple) :=
  ⟨_, continuous_last_action turnPair continuous_turnPair⟩

private theorem turnFirst_zero : turnFirst 0 = 1 := by
  refine Homeomorph.ext fun p ↦ ?_
  change (Homeomorph.prodAssoc Cube Cube Cube) (turnPair 0 (p.1, p.2.1), p.2.2) = p
  rw [turnPair_zero]
  rfl

private theorem turnLast_zero : turnLast 0 = 1 := by
  refine Homeomorph.ext fun p ↦ ?_
  change (p.1, turnPair 0 p.2) = p
  rw [turnPair_zero]

private theorem turnFirst_one (p : Triple) :
    turnFirst 1 p = (fun i ↦ σ (p.2.1 i), p.1, p.2.2) := by
  change (Homeomorph.prodAssoc Cube Cube Cube) (turnPair 1 (p.1, p.2.1), p.2.2) = _
  rw [turnPair_one]
  rfl

private theorem turnLast_one (p : Triple) :
    turnLast 1 p = (p.1, fun i ↦ σ (p.2.2 i), p.2.1) :=
  congrArg (Prod.mk p.1) (turnPair_one p.2)

/-- The commutator moves the second input factor onto the first output factor. -/
theorem turn_commutator (p : Triple) :
    (⁅turnFirst 1, turnLast 1⁆ p).1 = fun i ↦ σ (p.2.1 i) := by
  obtain ⟨z, rfl⟩ := (turnLast 1 * turnFirst 1).surjective p
  rw [commutatorElement_def, mul_assoc, ← mul_inv_rev, Homeomorph.mul_apply,
    Homeomorph.inv_apply, Homeomorph.symm_apply_apply]
  simp only [Homeomorph.mul_apply, turnFirst_one, turnLast_one]

/-- After displacing a cylinder, a normal subgroup realizes any given
homeomorphism on the first factor of the triple. -/
theorem exists_mem_with_factor
    (hh : ∀ x y : Cube, ∃ g : Cube ≃ₜ Cube, g x = y)
    {N : Subgroup (Cube × Triple ≃ₜ Cube × Triple)} [N.Normal]
    {U : Set Cube} (ho : IsOpen U) (hu : U.Nonempty)
    {h : Cube × Triple ≃ₜ Cube × Triple} (hm : h ∈ N)
    (hd : Disjoint (Prod.fst ⁻¹' U) (h '' (Prod.fst ⁻¹' U))) (g : Cube ≃ₜ Cube) :
    ∃ k ∈ N, ∀ p, (k p).2.1 = g p.2.1 := by
  let c := (Homeomorph.refl Cube).prodCongr ⁅turnFirst 1, turnLast 1⁆
  have hc : c ∈ N := vertical_commutator_mem hh ho hu hm hd turnFirst turnLast
    turnFirst_zero turnLast_zero
  let a := (Homeomorph.refl Cube).prodCongr (g.prodCongr (Homeomorph.refl (Cube × Cube)))
  refine ⟨⁅a, c⁆, commutator_mem_of_right hc _, fun p ↦ ?_⟩
  obtain ⟨z, rfl⟩ := c.surjective p
  rw [commutatorElement_def, Homeomorph.mul_apply, Homeomorph.inv_apply,
    Homeomorph.symm_apply_apply]
  change g (⁅turnFirst 1, turnLast 1⁆ (a⁻¹ z).2).1 = g (⁅turnFirst 1, turnLast 1⁆ z.2).1
  rw [turn_commutator, turn_commutator]
  rfl

end TopologyByExample.Banach.HomeomorphismGroup
