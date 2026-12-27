/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.FiniteT0FullAsphericalTorsionTorus

/-!
# The Euler characteristic counts simply connected components

For an aspherical finite T₀ space with abelian fundamental groups, each component
contributes the Euler characteristic of a torus of its lattice rank. The comparison
identifies the rank-zero terms at the level of fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteT0

open Topology

variable {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X]

private theorem rank_zero_iff [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
    {r : ℕ} (x : X) (hr : rationalBetti (pathComponent x) 1 = r) :
    r = 0 ↔ Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  let : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  let : AsphericalSpace (pathComponent x) :=
    asphericalSpace_of_isClopen (IsClopen.pathComponent x) ‹AsphericalSpace X›
  let : AbelianFundamentalGroupSpace (pathComponent x) :=
    abelianFundamentalGroupSpace_pathComponent x
  obtain ⟨m, ⟨e⟩, h⟩ := exists_lattice_singularHomologyEquiv
    (⟨x, mem_pathComponent_self x⟩ : pathComponent x)
  have hm : r = m := hr.symm.trans
    (((h ℚ 1).some.finrank_eq.trans (rationalBetti_productOfCircles m 1)).trans
      (Nat.choose_one_right m))
  rw [hm]
  cases m with
  | zero => exact iff_of_true rfl e.toEquiv.subsingleton
  | succ n =>
    refine iff_of_false (Nat.succ_ne_zero _) fun hsub ↦ ?_
    have := e.toEquiv.symm.subsingleton
    exact not_subsingleton (Multiplicative (Fin (n + 1) → ℤ)) this

/-- In a finite aspherical T₀ space with abelian fundamental groups the rational
Euler characteristic equals the number of simply connected path components. -/
theorem asphericalAbelianEulerFormula (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] :
    AsphericalAbelianEulerFormula X := by
  classical
  intro ha hab N hv _
  let : AsphericalSpace X := ha
  let : AbelianFundamentalGroupSpace X := hab
  let : Finite (ZerothHomotopy X) := Finite.of_surjective _ ZerothHomotopy.mk_surjective
  let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
  obtain ⟨r, hr⟩ := rationalTorusBettiProfiles_of_aspherical_abelian (X := X)
  let P (c : ZerothHomotopy X) := ∃ x : X, ZerothHomotopy.mk x = c ∧
    Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩)
  have hz (x : X) : r (ZerothHomotopy.mk x) = 0 ↔
      Subsingleton (FundamentalGroup (pathComponent x) ⟨x, mem_pathComponent_self x⟩) := by
    apply rank_zero_iff
    have h := (hr (ZerothHomotopy.mk x) 1).2
    rw [pathComponentFiber_mk x, Nat.choose_one_right] at h
    exact h
  have hp (c : ZerothHomotopy X) : r c = 0 ↔ P c := by
    constructor
    · obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective c
      exact fun h ↦ ⟨x, rfl, (hz x).mp h⟩
    · rintro ⟨x, rfl, hx⟩
      exact (hz x).mpr hx
  let M := max N (Finset.univ.sup r + 1)
  have hm (c : ZerothHomotopy X) : r c < M :=
    lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := r) (Finset.mem_univ c)))
      (le_max_right _ _)
  change rationalEulerSum X N = (Nat.card {c // P c} : ℤ)
  rw [← rationalEulerSum_eq_of_vanish (show N ≤ M from le_max_left _ _) hv]
  calc
    rationalEulerSum X M = ∑ c, if P c then (1 : ℤ) else 0 := by
      unfold rationalEulerSum
      simp_rw [rationalBetti_eq_sum_pathComponentFiber _ (fun c ↦ (hr c _).1), Nat.cast_sum,
        Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro c _
      simp_rw [(hr c _).2]
      simpa only [rationalEulerSum, rationalBetti_productOfCircles, hp] using
        rationalEulerSum_productOfCircles (r c) M (hm c)
    _ = _ := by rw [Finset.sum_boole, Nat.card_eq_fintype_card, Fintype.card_subtype]

end TopologyByExample.FiniteT0
