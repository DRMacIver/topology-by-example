/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleCylinder
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Singular homology of the open double

When the target has vanishing positive homology, the Mayer–Vietoris boundary for
the two sides identifies the homology in degrees at least two with the positive
homology of the source shifted up one degree. If the source is path connected,
first homology vanishes as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenDouble

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(Y, X))

section Coefficients

variable (R : Type) [CommRing R]

private theorem side_vanish (n : ℕ) (h : Subsingleton (SingularHomology R X n)) (i : Bool) :
    Subsingleton (SingularHomology R (side f i) n) :=
  (homotopyEquivSingularHomologyEquiv R (sideEquiv f i) n).toEquiv.subsingleton

/-- If the target has no positive homology, Mayer–Vietoris shifts the source's
positive homology up one degree. -/
noncomputable def homologyShift (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R X n))
    (n : ℕ) (hn : 1 ≤ n) :
    SingularHomology R (Space f) (n + 1) ≃ₗ[R] SingularHomology R Y n := by
  haveI := side_vanish f R n (h n hn)
  haveI := side_vanish f R (n + 1) (h _ (Nat.succ_pos n))
  let hu := open_side f false
  let hv := open_side f true
  refine (LinearEquiv.ofBijective (mayerVietorisBoundary R hu hv (union f) n) ?_).trans
    (homotopyEquivSingularHomologyEquiv R (interEquiv f) n)
  exact ⟨(LinearMap.injective_iff_eq_zero_of_exact
    (mayerVietoris_exact_right R hu hv (union f) n)).mpr (Subsingleton.elim _ _),
    (LinearMap.surjective_iff_eq_zero_of_exact
      (mayerVietoris_exact_left R hu hv (union f) n)).mpr (Subsingleton.elim _ _)⟩

/-- A path-connected overlap and vanishing first homology on both sides give
vanishing first homology on the double. -/
theorem first_subsingleton [PathConnectedSpace Y] (h : Subsingleton (SingularHomology R X 1)) :
    Subsingleton (SingularHomology R (Space f) 1) := by
  have := side_vanish f R 1 h
  have := (interHomeomorph f).symm.surjective.pathConnectedSpace (interHomeomorph f).symm.continuous
  exact (CWManifolds.mayerVietorisOut_one_surjective_of_pathConnected_inter R
    (open_side f false) (open_side f true) (union f)).subsingleton

end Coefficients

variable [hx : AcyclicSpace X] [PathConnectedSpace Y]

/-- The double over an acyclic target with path-connected source has trivial first homology. -/
theorem trivialFirst : TrivialFirstHomologySpace (Space f) :=
  ⟨first_subsingleton f ℤ (hx.vanish 1 le_rfl)⟩

/-- Torsion-free integral homology passes from the source to the double. -/
theorem torsionFreeHomology [hy : TorsionFreeHomologySpace Y] :
    TorsionFreeHomologySpace (Space f) := by
  refine ⟨fun n x k hk h ↦ ?_⟩
  match n with
  | 0 =>
    let e := singularHomologyZeroEquivFinsupp ℤ (Space f)
    have he : k • e x = 0 := by rw [← map_nsmul, h, map_zero]
    apply e.injective
    rw [map_zero]
    ext j
    simpa [hk] using congrArg (fun z : ZerothHomotopy (Space f) →₀ ℤ ↦ z j) he
  | 1 => exact (trivialFirst f).out.elim _ _
  | n + 2 =>
    let e := homologyShift f ℤ hx.vanish (n + 1) (Nat.succ_pos n)
    apply e.injective
    rw [map_zero]
    exact hy.out _ _ k hk (by rw [← map_nsmul, h, map_zero])

/-- Failure of finite generation of total integral homology passes to the double. -/
theorem not_fgHomology (h : ¬ FinitelyGeneratedHomologySpace Y) :
    ¬ FinitelyGeneratedHomologySpace (Space f) := by
  intro hd
  obtain ⟨N, hN⟩ := hd.bounded
  refine h ⟨⟨N + 1, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN (n + 1) (by omega)
    exact (homologyShift f ℤ hx.vanish n (by omega)).toEquiv.symm.subsingleton
  · cases n with
    | zero => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := Y) ℤ).symm
    | succ n =>
      have := hd.fg (n + 2)
      exact Module.Finite.equiv (homologyShift f ℤ hx.vanish (n + 1) (Nat.succ_pos n))

end TopologyByExample.OpenDouble
