/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PathlessHomology
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Dimension.Constructions

/-!
# Degree-zero homology of totally path disconnected spaces

The free module on the path components becomes the free module on the points.
In particular, finite generation of degree-zero homology over a nontrivial
coefficient ring is equivalent to finiteness of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory

universe u

namespace TopologyByExample

/-- Zeroth singular homology is the free module on the path components. -/
def singularHomologyZeroEquivFinsupp (R : Type) [CommRing R] (X : Type u)
    [TopologicalSpace X] :
    SingularHomology R X 0 ≃ₗ[R] (ZerothHomotopy X →₀ R) :=
  ((TopCat.of X).singularHomology₀Iso (ModuleCat.of R (ULift.{u} R)) ≪≫
    sigmaULiftIsoFinsupp R (ZerothHomotopy X)).toLinearEquiv

namespace TotallyPathDisconnectedSpace

variable {X : Type u} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- When each path component is a singleton, the points themselves index a basis of
degree-zero singular homology. -/
def singularHomologyZeroEquiv (R : Type) [CommRing R] :
    SingularHomology R X 0 ≃ₗ[R] (X →₀ R) := by
  let e : X ≃ ZerothHomotopy X := Equiv.ofBijective ZerothHomotopy.mk
    ⟨fun x y h ↦ eq_of_joined x y (Quotient.exact h), ZerothHomotopy.mk_surjective⟩
  exact (singularHomologyZeroEquivFinsupp R X).trans (Finsupp.domLCongr e.symm)

/-- Over a nontrivial ring, finite generation in degree zero detects finite spaces
among totally path disconnected spaces. -/
theorem finite_zero_iff (R : Type) [CommRing R] [Nontrivial R] :
    Module.Finite R (SingularHomology R X 0) ↔ Finite X := by
  let e := singularHomologyZeroEquiv (X := X) R
  constructor
  · intro _
    exact (Module.finite_finsupp_self_iff.mp (Module.Finite.equiv e)).resolve_left
      (not_subsingleton R)
  · intro _
    exact Module.Finite.equiv e.symm

/-- A totally path disconnected space with finitely generated total homology is finite. -/
theorem finite_of_finitelyGeneratedHomology [h : FinitelyGeneratedHomologySpace X] :
    Finite X :=
  (finite_zero_iff ℤ).mp (h.fg 0)

/-- The zeroth rational Betti number of a finite totally path disconnected space is
its number of points. -/
theorem betti_zero [Finite X] : Module.finrank ℚ (SingularHomology ℚ X 0) = Nat.card X := by
  let := Fintype.ofFinite X
  rw [(singularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_finsupp_self,
    Nat.card_eq_fintype_card]

/-- Integral singular homology of a totally path disconnected space is torsion-free. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquiv (X := X) ℤ
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : X →₀ ℤ ↦ v i) h
  | succ n =>
    have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    exact Subsingleton.elim x 0

/-- A finite totally path disconnected space has finitely generated total homology. -/
theorem finitelyGeneratedHomologySpace [Finite X] : FinitelyGeneratedHomologySpace X := by
  refine ⟨⟨1, fun _ hn ↦ singularHomology_subsingleton ℤ (Nat.ne_of_gt hn)⟩, ?_⟩
  rintro (_ | n)
  · exact (finite_zero_iff ℤ).mpr inferInstance
  · have := singularHomology_subsingleton (X := X) ℤ (Nat.succ_ne_zero n)
    infer_instance

/-- For totally path disconnected spaces, finite generation of total homology is
equivalent to finiteness of the space. -/
theorem finitelyGeneratedHomologySpace_iff_finite : FinitelyGeneratedHomologySpace X ↔ Finite X :=
  ⟨fun _ ↦ finite_of_finitelyGeneratedHomology, fun _ ↦ finitelyGeneratedHomologySpace⟩

/-- A nonempty totally path disconnected space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite X := (finite_zero_iff ℚ).mp (hf 0)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    rw [betti_zero]
    exact Nat.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := singularHomology_subsingleton (X := X) ℚ hn
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TotallyPathDisconnectedSpace

end TopologyByExample
