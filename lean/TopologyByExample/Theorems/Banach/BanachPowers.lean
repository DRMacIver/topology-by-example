/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Products
public import TopologyByExample.Theorems.Banach.Shrinking.CountableProjection
public import TopologyByExample.Theorems.Banach.BasicPowers
public import TopologyByExample.Theorems.Banach.BasicGroups

/-!
# Powers of arbitrary real Banach spaces

In a countable product, one can absorb successively more coordinates
and pass to a limit in the product topology. This includes nonseparable
spaces. No norm topology is placed on an infinite Cartesian power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace Topology Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open Cardinals

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- One may absorb countably many copies of a Banach space by an
arbitrarily fine approximation to the projection. -/
theorem near_fst_nat_power (hi : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (@Prod.fst X (ℕ → X)) :=
  Shrinking.PrefixMap.near_fst_pi (Y := fun _ ↦ X) (fun _ ↦ near_fst_self hi)

/-- The first coordinate of a countable Cartesian power of an
infinite-dimensional Banach space is a near-homeomorphism. -/
theorem near_eval_zero (hi : ¬ FiniteDimensional ℝ X) :
    IsNearHomeomorphism (fun f : ℕ → X ↦ f 0) := by
  let e : (ℕ → X) ≃ₜ X × (ℕ → X) :=
    { toFun f := (f 0, fun n ↦ f (n + 1))
      invFun p n := Nat.casesOn n p.1 p.2
      left_inv f := funext fun n ↦ by cases n <;> rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_apply _).prodMk
        (continuous_pi fun _ ↦ continuous_apply _)
      continuous_invFun := continuous_pi fun n ↦ by
        cases n with
        | zero => exact continuous_fst
        | succ n => exact (continuous_apply n).comp continuous_snd }
  exact (near_fst_nat_power hi).precomp e

/-- Every nonzero finite or countable power is homeomorphic to the
space itself. This includes squares and cubes. -/
theorem banach_homeomorph_power (hi : ¬ FiniteDimensional ℝ X)
    (ι : Type*) [Countable ι] [Nonempty ι] : Nonempty ((ι → X) ≃ₜ X) := by
  cases finite_or_infinite ι
  · exact nonempty_finite_power_of_square (banach_homeomorph_square hi).some.symm
  obtain ⟨e⟩ : Nonempty (ι ≃ ℕ) := nonempty_equiv_of_countable
  obtain ⟨d, -⟩ := near_eval_zero hi univ isOpen_univ (fun _ ↦ mem_univ _)
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ X) e).trans d⟩

/-- Basic homogeneity of every Cartesian power, without a restriction
on the density of the space or cardinality of the power. -/
theorem basicallyHomogeneous_banach_power (hi : ¬ FiniteDimensional ℝ X) (ι : Type*) :
    BasicallyHomogeneous (ι → X) :=
  (BasicallyHomogeneous.of_seminormed ℝ X).power (banach_homeomorph_square hi).some.symm ι

end TopologyByExample.Banach
