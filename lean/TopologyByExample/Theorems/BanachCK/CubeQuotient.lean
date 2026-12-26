/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.SignSurjection
public import TopologyByExample.Theorems.ScatteredDyadic
import Mathlib.Tactic.Linarith

/-!
# Square-summable quotients of spaces of continuous functions

If a compact space maps onto a cube, the centered coordinate functions
give a quotient onto the real Hilbert space with the same index set.
In particular every nonscattered compact Hausdorff space gives a
quotient onto the separable infinite-dimensional Hilbert space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped lp

namespace TopologyByExample.BanachCK

variable {ι K : Type*} [TopologicalSpace K] [CompactSpace K]

/-- A continuous surjection onto a cube provides a Rademacher system. -/
theorem exists_rademacherSystem_of_cube {p : K → ι → unitInterval} (hp : Continuous p)
    (hs : Surjective p) :
    ∃ R : RademacherSystem ι K, ∀ i x, R.r i x = 2 * (p x i : ℝ) - 1 := by
  let r (i : ι) : C(K, ℝ) :=
    ⟨fun x ↦ 2 * (p x i : ℝ) - 1,
      (continuous_const.mul ((continuous_apply i).comp hp).subtypeVal).sub continuous_const⟩
  have hr (i : ι) (x : K) : |r i x| ≤ 1 := by
    change |2 * (p x i : ℝ) - 1| ≤ 1
    have h := (p x i).property
    exact abs_le.mpr ⟨by linarith [h.1], by linarith [h.2]⟩
  choose e he using fun w : ι → Bool ↦ hs (fun i ↦ if w i then 1 else 0)
  have hs' (w : ι → Bool) (i : ι) : r i (e w) = if w i then 1 else -1 := by
    change 2 * (p (e w) i : ℝ) - 1 = _
    rw [he]
    cases hw : w i <;> norm_num [hw]
  obtain ⟨R, hR⟩ := RademacherSystem.exists_of_corners r e hs' hr
  exact ⟨R, fun i x ↦ by rw [hR]; rfl⟩

/-- Every compactum mapping onto a cube gives a Hilbert space quotient. -/
theorem exists_l2_quotient_of_cube {p : K → ι → unitInterval} (hp : Continuous p)
    (hs : Surjective p) : ∃ q : C(K, ℝ) →L[ℝ] ℓ²(ι, ℝ), Surjective q ∧ q 1 = 0 ∧ ‖q‖ ≤ 1 := by
  obtain ⟨R, -⟩ := exists_rademacherSystem_of_cube hp hs
  refine ⟨R.coefficients, R.surjective_coefficients, lp.ext (funext fun i ↦ ?_),
    R.norm_coefficients_le⟩
  exact R.centered i 1 fun _ _ _ ↦ rfl

/-- A nonscattered compact Hausdorff space gives a quotient onto ℓ². -/
theorem exists_l2_quotient_of_not_scattered [T2Space K] (h : ¬ ScatteredSpace K) :
    ∃ q : C(K, ℝ) →L[ℝ] ℓ²(ℕ, ℝ), Surjective q ∧ q 1 = 0 ∧ ‖q‖ ≤ 1 := by
  obtain ⟨p, hp, hs⟩ := exists_surjective_hilbertCube_of_not_scattered h
  exact exists_l2_quotient_of_cube hp hs

end TopologyByExample.BanachCK
