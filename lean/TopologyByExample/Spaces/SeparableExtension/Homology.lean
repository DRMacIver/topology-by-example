/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Algebra
import all TopologyByExample.Spaces.SeparableExtension.Algebra
import TopologyByExample.Theorems.SparseTwin031

/-!
# Homology of the strongly connected extension

The change of topology preserves the singular simplicial set. With rational
coefficients it therefore preserves every Betti number, and with integral
coefficients it preserves torsion freeness and reflects finite generation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory

namespace TopologyByExample.SeparableExtension

variable {X : Type} [TopologicalSpace X] (o : X)

private noncomputable def rationalHomology (n : ℕ) :
    SingularHomology ℚ (Point o true) n ≃ₗ[ℚ] SingularHomology ℚ (Point o false) n := by
  let F := (SSet.chainComplexFunctor (ModuleCat.{0} ℚ)).obj (ModuleCat.of ℚ (ULift.{0} ℚ))
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{0} ℚ) (ComplexShape.down ℕ) n
  have := singular o
  let e := asIso (TopCat.toSSet.map (TopCat.ofHom (changeTopology o)))
  exact (H.mapIso (F.mapIso e)).toLinearEquiv

/-- Vanishing Euler characteristic passes to the extension. -/
theorem euler (h : EulerCharacteristicZeroSpace X) :
    EulerCharacteristicZeroSpace (Point o false) := by
  obtain ⟨N, hv, hf, hs⟩ :=
    (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (equiv o)).mp h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (rationalHomology o n).symm.toEquiv.subsingleton
  · have := hf n
    exact Module.Finite.equiv (rationalHomology o n)
  · convert hs using 2 with n _
    rw [(rationalHomology o n).finrank_eq]

/-- Torsion freeness in every integral homology group passes to the extension. -/
theorem torsionFreeHomology (h : TorsionFreeHomologySpace X) :
    TorsionFreeHomologySpace (Point o false) := by
  have ht := (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv (equiv o)).mp h
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply (homology o n).symm.injective
  rw [map_zero]
  exact ht.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Finite generation of total integral homology descends to the original space. -/
theorem reflects_fgHomology (h : FinitelyGeneratedHomologySpace (Point o false)) :
    FinitelyGeneratedHomologySpace X := by
  apply (CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (equiv o)).mpr
  obtain ⟨N, hv⟩ := h.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hv n hn
    exact (homology o n).toEquiv.subsingleton
  · have := h.fg n
    exact Module.Finite.equiv (homology o n).symm

end TopologyByExample.SeparableExtension
