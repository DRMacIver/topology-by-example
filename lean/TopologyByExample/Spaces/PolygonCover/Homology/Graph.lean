/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Ends
public import TopologyByExample.Theorems.SparseTwin029

/-!
# Rational homology of the three-cube graph

Mayer–Vietoris gives vanishing in high degrees and Euler characteristic
minus four, so the first homology has rank five.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Module

namespace TopologyByExample.PolygonCover.Core

open CWComplexes

private theorem graph_euler (X : Type) [TopologicalSpace X] [PathConnectedSpace X]
    (hf : Module.Finite ℚ (SingularHomology ℚ X 1))
    (hv : ∀ n, 2 ≤ n → Subsingleton (SingularHomology ℚ X n)) :
    HasEuler X (1 - finrank ℚ (SingularHomology ℚ X 1)) := by
  let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
  refine ⟨?_, (eventually_ge_atTop 2).mono hv, (eventually_ge_atTop 1).mono ?_⟩
  · rintro (_ | _ | n)
    · exact Module.Finite.equiv e.symm
    · exact hf
    · have := hv _ (show 2 ≤ n + 2 by omega)
      exact module_finite_of_subsingleton
  · intro n hn
    induction n with
    | zero => omega
    | succ n ih =>
      cases n with
      | zero =>
        rw [partialEuler, Finset.sum_range_succ, Finset.sum_range_succ, e.finrank_eq,
          Module.finrank_self]
        norm_num [sub_eq_add_neg]
      | succ k =>
        have := hv (k + 2) (by omega)
        specialize ih (by omega)
        rw [partialEuler, Finset.sum_range_succ, finrank_zero_of_subsingleton, Nat.cast_zero,
          mul_zero, add_zero]
        exact ih

theorem graph_high (n : ℕ) (hn : 2 ≤ n) : Subsingleton (SingularHomology ℚ Y n) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have := middle_finite
  have m := totallyDisconnected_singularHomology_subsingleton (X := Middle) ℚ
    (show 1 ≤ k + 1 by omega)
  have mi := (homotopyEquivSingularHomologyEquiv ℚ middleEquiv (k + 1)).toEquiv.subsingleton
  have z (b : Bool) : Subsingleton (SingularHomology ℚ (slab b) (k + 2)) := by
    have := (singularHomologyCircleEquiv ℚ).2.2 _ (show 2 ≤ k + 2 by omega)
    exact (homotopyEquivSingularHomologyEquiv ℚ (slab_circle b).some _).toEquiv.subsingleton
  have := z false
  have := z true
  have hs : Function.Surjective (mayerVietorisOut ℚ (slab false) (slab true) (k + 2)) :=
    fun y ↦ (mayerVietoris_exact_right ℚ (slab_open _) (slab_open _) cover (k + 1) y).mp
      (Subsingleton.elim _ _)
  exact hs.subsingleton

theorem graph_count : HasEuler Y (-4) := by
  let c := (singularHomologyCircleEquiv ℚ).2.1
  have circle : HasEuler Circle 0 := by
    have h := graph_euler Circle (Module.Finite.equiv c.symm)
      (singularHomologyCircleEquiv ℚ).2.2
    simpa [c.finrank_eq, Module.finrank_self] using h
  have side (b : Bool) : HasEuler (slab b) 0 :=
    HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ (slab_circle b).some) circle
  have := middle_finite
  have center : HasEuler (slab false ∩ slab true : Set Y) 4 := by
    apply HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ middleEquiv)
    have hm := HasEulerOver.of_discrete (K := ℚ) (Z := Middle)
    rw [middle_count] at hm
    exact hm
  exact HasEulerOver.union (slab_open _) (slab_open _) cover (side _) (side _) center

theorem graph_one : finrank ℚ (SingularHomology ℚ Y 1) = 5 := by
  have : PathConnectedSpace Y := CubeManifold.pathConnected
  have h := (graph_euler Y (graph_count.finite 1) graph_high).unique graph_count
  omega

end TopologyByExample.PolygonCover.Core
