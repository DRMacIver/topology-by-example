/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetition
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Basic.Denumerable
import Mathlib.Logic.Equiv.Sum

/-!
# Matching the coordinates orbit by orbit

A permutation aligns the orbit labels, and coordinatewise homeomorphisms
then align the actual points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- The infinitely many positions of each orbit can be matched independently. -/
theorem matching (x y : Space X) :
    ∃ σ : Equiv.Perm ℕ, ∀ n, orbit (x.val (σ n)) = orbit (y.val n) := by
  let fiber (u : Space X) (q : Orbit X) := {i // orbit (u.val i) = q}
  have hinf (u : Space X) (q : Orbit X) : Infinite (fiber u q) :=
    infinite_coe_iff.mpr (u.property q)
  let e (q : Orbit X) : fiber y q ≃ fiber x q := Classical.choice nonempty_equiv_of_countable
  let σ := (Equiv.sigmaFiberEquiv (orbit ∘ y.val)).symm.trans
    ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv (orbit ∘ x.val)))
  exact ⟨σ, fun n ↦ (e (orbit (y.val n)) ⟨n, rfl⟩).property⟩

/-- Permute coordinates, then change each entry within its orbit. -/
def move (σ : Equiv.Perm ℕ) (e : ℕ → X ≃ₜ X) (x : Space X) : Space X :=
  ⟨fun n ↦ e n (x.val (σ n)), by
    intro q
    simp only [orbit_apply]
    exact (x.property q).preimage (f := σ) fun n _ ↦ σ.surjective n⟩

theorem continuous_move (σ : Equiv.Perm ℕ) (e : ℕ → X ≃ₜ X) :
    Continuous (move σ e) :=
  (continuous_pi fun n ↦ (e n).continuous.comp
    ((continuous_apply (σ n)).comp continuous_subtypeVal)).subtype_mk _

/-- The inverse uses the inverse coordinate permutation and inverse homeomorphisms. -/
def action (σ : Equiv.Perm ℕ) (e : ℕ → X ≃ₜ X) : Space X ≃ₜ Space X where
  toFun := move σ e
  invFun := move σ.symm fun n ↦ (e (σ.symm n)).symm
  left_inv x := Subtype.ext (funext fun n ↦ by simp [move])
  right_inv x := Subtype.ext (funext fun n ↦ by simp [move])
  continuous_toFun := continuous_move _ _
  continuous_invFun := continuous_move _ _

/-- The full action is transitive without any assumptions on the original action. -/
theorem homogeneous (X : Type*) [TopologicalSpace X] : HomogeneousSpace (Space X) := by
  constructor
  intro x y
  obtain ⟨σ, hσ⟩ := matching x y
  choose e he using fun n ↦ orbit_eq_iff.mp (hσ n)
  exact ⟨action σ e, Subtype.ext (funext he)⟩

/-- There is just one orbit whenever the space is nonempty. -/
theorem openOrbits (X : Type*) [TopologicalSpace X] : OpenOrbitsSpace (Space X) := by
  constructor
  intro x
  rw [show {y | ∃ e : Space X ≃ₜ Space X, e x = y} = univ from
    eq_univ_of_forall fun y ↦ (homogeneous X).out x y]
  exact isOpen_univ

end TopologyByExample.OrbitRepetition
