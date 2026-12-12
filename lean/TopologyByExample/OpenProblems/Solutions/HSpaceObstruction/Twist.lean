/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Basic

/-!
# Signs and degree projections on total singular chains

The parity twist accounts for the sign of a degree-`k` differential relation. A linear map
raising homogeneous chains by `k` intertwines the corresponding degree projections.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

/-- Multiply the component of degree `n` by the sign `(-1)^(k*n)`. -/
@[expose] def twist (k : ℕ) : Total K X →ₗ[K] Total K X :=
  if Even k then LinearMap.id else parity

/-- The twist interchanges with the boundary up to the sign of its degree. -/
theorem twist_bd (k : ℕ) (x : Total K X) :
    twist k (bd x) = (-1 : K) ^ k • bd (twist k x) := by
  by_cases he : Even k
  · simp [twist, he, he.neg_one_pow]
  · simp [twist, he, (Nat.not_even_iff_odd.mp he).neg_one_pow]

/-- Parity commutes with every twist. -/
theorem parity_twist (k : ℕ) (x : Total K X) : parity (twist k x) = twist k (parity x) := by
  by_cases he : Even k <;> simp [twist, he]

/-- The twist commutes with pushforward. -/
theorem twist_push (k : ℕ) (f : C(X, Y)) (x : Total K X) :
    twist k (push f x) = push f (twist k x) := by
  by_cases he : Even k <;> simp [twist, he]

/-- The twist preserves the augmentation. -/
theorem aug_twist (k : ℕ) (x : Total K X) : aug (twist k x) = aug x := by
  by_cases he : Even k <;> simp [twist, he, aug_parity]

/-- In degree `k`, twisting by `k` multiplies by the sign of `k`. -/
theorem twist_part (k : ℕ) (x : Total K X) (h : part k x = x) :
    twist k x = (-1 : K) ^ k • x := by
  by_cases he : Even k
  · simp [twist, he, he.neg_one_pow]
  · rw [twist, ite_eq_right he]
    calc
      parity x = parity (inc k (proj k x)) := congrArg parity h.symm
      _ = (-1 : K) ^ k • inc k (proj k x) := parity_inc k _
      _ = (-1 : K) ^ k • x := congrArg ((-1 : K) ^ k • ·) h

/-- A degree-raising linear map intertwines projections and vanishes below its target
degree shift. -/
theorem raise_parts (k : ℕ) (L : Total K X →ₗ[K] Total K X)
    (h : ∀ n x, part n x = x → part (k + n) (L x) = L x) :
    (∀ n x, part (k + n) (L x) = L (part n x)) ∧ (∀ i, i < k → ∀ x, part i (L x) = 0) := by
  have hproj (x : Total K X) {i j : ℕ} (hij : i ≠ j) (hx : part i x = x) :
      part j x = 0 := by
    rw [← hx]
    simp [part, proj_inc_of_ne hij]
  refine ⟨fun n x ↦ ?_, fun i hi x ↦ ?_⟩
  · induction x using total_induction with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | single m f =>
      have hm := h m (gen f) (part_gen m f)
      by_cases hmn : m = n
      · subst m
        simpa only [part_gen] using hm
      · rw [hproj _ (by omega : k + m ≠ k + n) hm, part_gen_of_ne hmn, map_zero]
  · induction x using total_induction with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | single m f =>
      exact hproj _ (by omega : k + m ≠ i) (h m (gen f) (part_gen m f))

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
