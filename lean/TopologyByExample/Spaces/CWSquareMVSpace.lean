/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSquareMV
public import TopologyByExample.Spaces.CWSquareRealization

/-!
# Homology of the realised complex with identified axes

McCord's comparison carries the integral and rational calculations for the
finite space to the compact CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare

open CWComplexes

/-- Homology of the order complex in terms of the underlying finite space. -/
def toModel (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R Space n ≃ₗ[R] SingularHomology R D n :=
  (comparison.homologyEquiv R n).trans (upper.homologyEquiv R n)

/-- The stable circle has been killed. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  have := first_vanish ℤ
  ⟨(toModel ℤ 1).toEquiv.subsingleton⟩

private theorem no_torsion {n : ℕ} (e : SingularHomology ℤ Space n ≃ₗ[ℤ] ℤ)
    (x : SingularHomology ℤ Space n) (k : ℕ) (hk : k ≠ 0) (h : k • x = 0) : x = 0 := by
  apply e.injective
  have h' := congrArg e h
  rw [map_nsmul, map_zero, nsmul_eq_mul] at h'
  exact ((mul_eq_zero.mp h').resolve_left (by exact_mod_cast hk)).trans (map_zero e).symm

/-- Positive integral homology is free of rank one in degrees two and four
and vanishes in every other degree. -/
theorem homology : TorsionFreeHomologySpace Space := by
  refine ⟨fun n x k hk h ↦ ?_⟩
  by_cases hn : n = 0
  · subst n
    exact singularHomology_zero_torsionFree x k hk h
  by_cases h₂ : n = 2
  · subst n
    exact no_torsion ((toModel ℤ 2).trans (secondD ℤ)) x k hk h
  by_cases h₄ : n = 4
  · subst n
    exact no_torsion ((toModel ℤ 4).trans (fourthD ℤ)) x k hk h
  have := vanishD ℤ n (by omega) h₂ h₄
  exact (toModel ℤ n).toEquiv.subsingleton.elim _ _

/-- The coordinate class in degree two survives over the rationals. -/
theorem notRational : ¬RationallyAcyclicSpace Space := by
  intro h
  have := h.vanish 2 (by decide)
  let e := (toModel ℚ 2).trans (secondD ℚ)
  exact zero_ne_one (e.symm.injective (Subsingleton.elim _ _))

end TopologyByExample.CWSquare
