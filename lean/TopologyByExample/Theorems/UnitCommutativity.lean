/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
import Mathlib.Topology.Homotopy.Product
import Mathlib.Tactic.TypeStar

/-!
# The fundamental group at an H-space unit

The two coordinate loops commute in the square. Multiplication carries them
to the original loops up to based homotopy. Homogeneity transports this
commutativity across path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem map_unit {e : X} (f : C(X, X)) (he : e = f e)
    (H : f.HomotopyRel (ContinuousMap.id X) {e}) (p : Path.Homotopic.Quotient e e) :
    (p.map f).cast he he = p := by
  induction p using Path.Homotopic.Quotient.ind with
  | mk p =>
    apply Quotient.sound
    refine ⟨{
      toContinuousMap := ⟨fun q ↦ H (q.1, p q.2), by fun_prop⟩
      map_zero_left := fun t ↦ H.apply_zero (p t)
      map_one_left := fun t ↦ H.apply_one (p t)
      prop' := fun s t ht ↦ H.prop' s (p t) (by
        rcases ht with rfl | rfl
        · exact p.source
        · exact p.target)
    }⟩

private theorem map_concat {Y : Type*} [TopologicalSpace Y] {x : X} {y : Y}
    (f : C(X, Y)) (he : y = f x) (p q : Path.Homotopic.Quotient x x) :
    ((p.trans q).map f).cast he he =
      ((p.map f).cast he he).trans ((q.map f).cast he he) := by
  subst y
  simp only [Path.Homotopic.Quotient.cast_rfl_rfl]
  induction p, q using Path.Homotopic.Quotient.ind₂ with
  | mk p q => exact congrArg Path.Homotopic.Quotient.mk (p.map_trans q f.continuous)

/-- The fundamental group at the unit of an H-space is abelian. -/
theorem exists_abelian_fundamentalGroup_of_hSpace [hH : AdmitsHSpaceStructure X] :
    ∃ e : X, ∀ a b : FundamentalGroup X e, a * b = b * a := by
  obtain ⟨hs⟩ := hH.out
  let e := hs.e
  let c := Path.Homotopic.Quotient.refl e
  let F (p : Path.Homotopic.Quotient (e, e) (e, e)) :=
    (p.map hs.hmul).cast hs.hmul_e_e.symm hs.hmul_e_e.symm
  have hr (p : Path.Homotopic.Quotient e e) : F (Path.Homotopic.prod p c) = p := by
    induction p using Path.Homotopic.Quotient.ind with
    | mk p => exact map_unit _ hs.hmul_e_e.symm hs.hmulE (.mk p)
  have hl (p : Path.Homotopic.Quotient e e) : F (Path.Homotopic.prod c p) = p := by
    induction p using Path.Homotopic.Quotient.ind with
    | mk p => exact map_unit _ hs.hmul_e_e.symm hs.eHmul (.mk p)
  have comm (p q : Path.Homotopic.Quotient e e) : p.trans q = q.trans p := by
    have eq : (Path.Homotopic.prod p c).trans (Path.Homotopic.prod c q) =
        (Path.Homotopic.prod c q).trans (Path.Homotopic.prod p c) := by
      simp only [Path.Homotopic.comp_prod_eq_prod_comp, c, Path.Homotopic.Quotient.trans_refl,
        Path.Homotopic.Quotient.refl_trans]
    have h := congrArg F eq
    have dist (a b : Path.Homotopic.Quotient (e, e) (e, e)) :
        F (a.trans b) = (F a).trans (F b) := map_concat _ _ a b
    rwa [dist, dist, hr, hl] at h
  refine ⟨e, ?_⟩
  rintro ⟨p⟩ ⟨q⟩
  exact congrArg (fun r : FundamentalGroupoid.mk e ⟶ FundamentalGroupoid.mk e ↦ End.of r)
    (comm q p)

/-- Each fundamental group of a homogeneous H-space is abelian. -/
theorem homogeneous_admitsHSpaceStructure_abelianFundamentalGroup [HomogeneousSpace X]
    [AdmitsHSpaceStructure X] : AbelianFundamentalGroupSpace X := by
  obtain ⟨e, hab⟩ := exists_abelian_fundamentalGroup_of_hSpace (X := X)
  refine ⟨fun x a b ↦ ?_⟩
  obtain ⟨f, rfl⟩ := HomogeneousSpace.out x e
  let φ := Homeomorph.fundamentalGroupMulEquiv f x
  apply φ.injective
  rw [map_mul, map_mul]
  exact hab (φ a) (φ b)

end TopologyByExample.CWComplexes
