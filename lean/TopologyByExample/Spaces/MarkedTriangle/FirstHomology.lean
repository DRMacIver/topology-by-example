/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Abelian
public import TopologyByExample.Theorems.TriangleGroups.Dual.Chains
public import TopologyByExample.Theorems.Consolidated.CWFirstHomology

/-!
# First homology of a space with the marked fundamental group

The first integral homology has an integral character taking the
value one. Applying character lifting to the canonical surjection
from a free abelian group gives torsion freeness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Marked

open TriangleGroups.Dual

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] (x : X)
  (e : Gamma ≃* FundamentalGroup X x)

/-- Each group element gives a one-dimensional class. -/
def period : Gamma →* Multiplicative (SingularHomology ℤ X 1) :=
  (hurewiczH1 x).toMonoidHom.comp (Group.Abelianization.of.comp e.toMonoidHom)

theorem period_onto : Surjective (period x e) :=
  (hurewiczH1 x).surjective.comp
    ((Group.Abelianization.surjective_of _).comp e.surjective)

theorem evaluate {A : Type} [AddCommGroup A] (f : Gamma →* Multiplicative A) :
    ∃ l : SingularHomology ℤ X 1 →+ A, ∀ g, l (period x e g).toAdd = (f g).toAdd := by
  let u := Group.Abelianization.lift (f.comp e.symm.toMonoidHom)
  refine ⟨(u.comp (hurewiczH1 x).symm.toMonoidHom).toAdditive, fun g ↦ ?_⟩
  change (u ((hurewiczH1 x).symm (hurewiczH1 x (Group.Abelianization.of (e g))))).toAdd = _
  rw [MulEquiv.symm_apply_apply]
  exact congrArg (fun z ↦ (f z).toAdd) (e.symm_apply_apply g)

include e

theorem infinite_first : Infinite (SingularHomology ℤ X 1) := by
  obtain ⟨f, g, hg⟩ := gamma_character
  obtain ⟨l, hl⟩ := evaluate x e f
  apply Infinite.of_surjective l
  intro k
  refine ⟨k • (period x e g).toAdd, ?_⟩
  rw [map_zsmul, hl, hg]
  exact (smul_eq_mul k (1 : ℤ)).trans (mul_one _)

theorem first_free (a : SingularHomology ℤ X 1) (m : ℕ) (hm : m ≠ 0) (h : m • a = 0) :
    a = 0 := by
  let p := (lin (id : SingularHomology ℤ X 1 → _)).toAddMonoidHom
  have hp : Surjective p := fun y ↦ ⟨atom y, lin_atom id y⟩
  obtain ⟨f, hf⟩ := lift_gamma (period x e) p.toMultiplicative hp
  obtain ⟨l, hl⟩ := evaluate x e (A := Ch (SingularHomology ℤ X 1)) f
  have he (y : SingularHomology ℤ X 1) : p (l y) = y := by
    obtain ⟨z, hz⟩ := period_onto x e (Multiplicative.ofAdd y)
    have hz' := congrArg Multiplicative.toAdd hz
    change (period x e z).toAdd = y at hz'
    rw [← hz', hl]
    exact congrArg Multiplicative.toAdd (hf z)
  have hz : l a = 0 := by
    have j : m • l a = 0 := by rw [← map_nsmul, h, map_zero]
    ext i
    have k := DFunLike.congr_fun j i
    rw [Finsupp.smul_apply, nsmul_eq_mul, Finsupp.zero_apply] at k
    exact (mul_eq_zero.mp k).resolve_left (Int.ofNat_ne_zero.mpr hm)
  rw [← he a, hz, map_zero]

theorem not_fixed [CWComplexSpace X] [CompactSpace X] : ¬FixedPointProperty X := by
  intro h
  have := infinite_first x e
  have := CWFirstHomology.finite_firstHomology_of_fixedPointProperty (X := X)
  exact not_finite (SingularHomology ℤ X 1)

end TopologyByExample.TriangleGroups.Marked
