/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.BallPair
public import TopologyByExample.Theorems.Banach.HalfSpace.Thin
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# The ball and sphere of a countable c₀ sum as a square and a factor

For F the countable c₀ sum of a nonzero Banach space, the pair consisting
of the unit ball and its sphere is homeomorphic to the square of F with
its first factor. First regard the ball as a closed half-space over F.
Then use the path of splittings to turn that half-space into the square.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

local notation "F" => C₀(ℕ, E)

/-- The countable c₀ sum of a nonzero normed space is infinite-dimensional. -/
theorem infiniteDimensional_c0 : ¬ FiniteDimensional ℝ F := by
  intro h
  let a := BanachCK.C0.shiftEquiv (𝕜 := ℝ) (E := E)
  let f := a.toLinearEquiv.toLinearMap.comp (LinearMap.inr ℝ E F)
  have hf : Function.Injective f := fun _ _ he ↦ congrArg Prod.snd (a.injective he)
  obtain ⟨u, hu⟩ := exists_ne (0 : E)
  obtain ⟨x, hx⟩ := LinearMap.injective_iff_surjective.mp hf (a (u, 0))
  exact hu (congrArg Prod.fst (a.injective hx)).symm

variable [CompleteSpace E]

/-- The closed unit ball of a countable c₀ sum is homeomorphic to the square
by a homeomorphism taking the sphere onto the first factor. -/
theorem c0_closedBall_pair :
    ∃ e : ↥(closedBall (0 : F) 1) ≃ₜ F × F, ∀ x, (e x).2 = 0 ↔ ‖x.val‖ = 1 := by
  have hi := infiniteDimensional_c0 E
  obtain ⟨a, ha⟩ := hasBallHalfSpace hi
  obtain ⟨e⟩ := banach_sphere_homeomorph hi 0 zero_lt_one
  obtain ⟨b, hb⟩ := C0Blocks.exists_halfSpace_square e.symm
  exact ⟨a.trans b, fun x ↦ (hb (a x)).trans (ha x)⟩

/-- The corresponding result for arbitrary centres and positive radii. -/
theorem c0_closedBall_pair_of_pos (x : F) {r : ℝ} (hr : 0 < r) :
    ∃ e : ↥(closedBall x r) ≃ₜ F × F, ∀ y, (e y).2 = 0 ↔ y.val ∈ sphere x r := by
  have hi := infiniteDimensional_c0 E
  obtain ⟨a, ha⟩ := banach_closedBall_halfSpace hi x hr
  obtain ⟨e⟩ := banach_sphere_homeomorph hi 0 zero_lt_one
  obtain ⟨b, hb⟩ := C0Blocks.exists_halfSpace_square e.symm
  exact ⟨a.trans b, fun y ↦ (hb (a y)).trans (ha y)⟩

end TopologyByExample.Banach
