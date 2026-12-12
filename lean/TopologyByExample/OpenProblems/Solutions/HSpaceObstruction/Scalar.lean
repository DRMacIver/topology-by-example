/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Basic
import Mathlib.Algebra.Module.Projective
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.BilinearMap

/-!
# Null homotopies for scalar-valued forms on total singular chains

A bilinear cocycle over a field is a coboundary if it vanishes on all pairs of cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]

/-- Over a field, an endomorphism admits a linear section on its range, extended to the
whole vector space. -/
private theorem exists_range_section {V : Type} [AddCommGroup V] [Module K V]
    (d : V →ₗ[K] V) : ∃ t : V →ₗ[K] V, ∀ x, d (t (d x)) = d x := by
  obtain ⟨s, hs⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
  obtain ⟨p, hp⟩ := d.range.subtype.exists_leftInverse_of_injective d.range.ker_subtype
  refine ⟨s.comp p, fun x ↦ ?_⟩
  have hpx : p (d x) = d.rangeRestrict x := LinearMap.congr_fun hp (d.rangeRestrict x)
  rw [LinearMap.comp_apply, hpx]
  exact congrArg Subtype.val (LinearMap.congr_fun hs (d.rangeRestrict x))

/-- A bilinear cocycle on total singular chains that vanishes on every pair of cycles is
a bilinear coboundary. -/
theorem scalar_homotopy (F : Total K X →ₗ[K] Total K Y →ₗ[K] K)
    (h : ∀ x y, F (bd x) y + F (parity x) (bd y) = 0)
    (hz : ∀ x y, bd x = 0 → bd y = 0 → F x y = 0) :
    ∃ G : Total K X →ₗ[K] Total K Y →ₗ[K] K,
      ∀ x y, F x y = G (bd x) y + G (parity x) (bd y) := by
  obtain ⟨t, ht⟩ := exists_range_section (bd : Total K X →ₗ[K] Total K X)
  obtain ⟨u, hu⟩ := exists_range_section (bd : Total K Y →ₗ[K] Total K Y)
  let T := parity.comp (t.comp parity)
  -- The parity conjugate gives the sign needed to cancel boundaries in the first variable.
  let P : Total K X →ₗ[K] Total K X := LinearMap.id - t.comp bd + bd.comp T
  have hT (x : Total K X) : bd (T (bd x)) = -bd x := by
    have hpar (v : Total K X) : bd (parity v) = -parity (bd v) := by
      rw [parity_bd, neg_neg]
    change bd (parity (t (parity (bd x)))) = -bd x
    rw [parity_bd, map_neg, map_neg, map_neg, hpar, ht, neg_neg, parity_bd, parity_parity]
  have hP (x : Total K X) : bd (P x) = 0 := by
    simp [P, ht]
  have hPbd (x : Total K X) : P (bd x) = 0 := by
    simp [P, hT]
  have hPparbd (x : Total K X) : P (parity (bd x)) = 0 := by
    simp [hPbd]
  let G := F.comp t + (LinearMap.lcomp K K u).comp (F.comp (P.comp parity))
  refine ⟨G, fun x y ↦ ?_⟩
  have hy := hz (P x) (y - u (bd y)) (hP x) (by simp [hu])
  rw [map_sub, sub_eq_zero] at hy
  have hsign : F (bd (T x)) y + F (t (parity x)) (bd y) = 0 := by
    simpa [T] using h (T x) y
  have hx : F (P x) y = F x y - F (t (bd x)) y + F (bd (T x)) y := by
    simp [P]
  simp only [G, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.lcomp_apply, hPparbd,
    parity_parity, map_zero, add_zero]
  linear_combination hy - hx - hsign

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
