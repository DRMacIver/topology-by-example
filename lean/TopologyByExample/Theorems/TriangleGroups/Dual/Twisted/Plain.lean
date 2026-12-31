/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Untwisted

/-!
# Orbit chains for the trivial action

With the trivial action on the integers the twisted projection
is exactly the coefficient function of the ordinary orbit chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz

variable (G : Type) [Group G] {S : Type} [MulAction G S] [IsCancelSMul G S]

/-- The coefficient function of an untwisted chain. -/
def plain : Ch S →ₗ[ℤ] Orb G S ℤ := (put (1 : Rep G ℤ)).flip 1

theorem plain_apply (x : Ch S) (i : Orbits G S) : plain G x i = descend G x i := by
  rw [← read_out (1 : Rep G ℤ) i (plain G x), plain, LinearMap.flip_apply, read_put]
  change aug _ (sample G i.out x) = _
  rw [← coeff_sample, coeff, orbit_out]

theorem plain_equal (x y : Ch S) : plain G x = plain G y ↔ descend G x = descend G y := by
  rw [funext_iff, Finsupp.ext_iff]
  simp only [plain_apply]

theorem plain_onto [Finite (Orbits G S)] : Function.Surjective (plain G (S := S)) := by
  intro x
  obtain ⟨z, hz⟩ := descend_surjective G (Finsupp.equivFunOnFinite.symm x)
  refine ⟨z, funext fun i ↦ ?_⟩
  rw [plain_apply, hz]
  rfl

variable {G} (R : Resolution G)

theorem plain_boundary (n) [Finite (Orbits G (R.B (n + 1)))] (z) :
    differential R (1 : Rep G ℤ) n (plain G z) = plain G (R.d n z) :=
  (compatible R _).transfer_put _ z 1

theorem plain_saturated (n) [Finite (Orbits G (R.B n))] [Finite (Orbits G (R.B (n + 1)))]
    (h : Down R n) : Saturated (differential R (1 : Rep G ℤ) n) := by
  intro m hm x y he
  obtain ⟨x, rfl⟩ := plain_onto G x
  obtain ⟨y, rfl⟩ := plain_onto G y
  rw [plain_boundary, ← map_smul, plain_equal, map_smul] at he
  obtain ⟨w, hw⟩ := h m hm x y he
  exact ⟨plain G w, (plain_boundary R n w).trans ((plain_equal G _ _).mpr hw)⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
