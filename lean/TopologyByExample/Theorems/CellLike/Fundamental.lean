/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellFace
import Mathlib.Order.Preorder.Finite
import Mathlib.Algebra.BigOperators.Fin

/-!
# Fundamental relative cochain of a simplex

Extending the previous fundamental cochain by zero to the simplex,
supported on the opposite face, gives a primitive relative to the horn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Cell

variable {p m : ℕ}

theorem nonboundary_iff (x : Simplex p _⦋m⦌) :
    x ∉ (SSet.boundary p).obj _ ↔ Function.Surjective x := by
  rw [SSet.mem_boundary_iff_notMem_range]
  simp only [not_exists, not_not]
  rfl

theorem nonboundary_top (p : ℕ) : (Op.top p).simplex ∉ (SSet.boundary p).obj _ :=
  SSet.stdSimplex.notMem_boundary p

theorem nonboundary_full (x : Simplex p _⦋p⦌) (hx : x ∉ (SSet.boundary p).obj _) :
    StrictMono x := by
  have hi := Finite.injective_iff_surjective.mpr ((nonboundary_iff x).mp hx)
  have hm : Monotone x := fun _ _ h ↦ SSet.stdSimplex.monotone_apply x h
  exact hm.strictMono_of_injective hi

theorem eq_top (x : Simplex p _⦋p⦌) (hx : x ∉ (SSet.boundary p).obj _) :
    x = (Op.top p).simplex := by
  apply SSet.stdSimplex.ext
  intro i
  exact congrFun (nonboundary_full x hx).eq_id i

/-- Fundamental cochain of a simplex, relative to its boundary. -/
def fund (p : ℕ) : Co (Simplex p) := by
  classical
  exact part p (fun z ↦ if z.simplex ∈ (SSet.boundary p).obj _ then 0 else 1)

theorem pure_fund (p : ℕ) : Pure p (fund p) := pure_part _ _

theorem rel_fund (p : ℕ) : Rel (SSet.boundary p) (fund p) := by
  classical
  apply Rel.on_part
  exact rel_iff.mpr fun t h ↦ ite_eq_left h

theorem fund_top (p : ℕ) : fund p (Op.top p) = 1 := by
  classical
  unfold fund
  rw [part_apply, ite_eq_left (Op.top_dim _), ite_eq_right (nonboundary_top p)]

theorem nrm_fund (p : ℕ) : Nrm (fund p) := by
  rintro @⟨m, x⟩ hx
  by_cases hm : m = p
  · subst m
    apply (rel_fund p).eval
    by_contra he
    exact ((SSet.mem_nonDegenerate_iff_notMem_degenerate _ x).mp
      ((SSet.stdSimplex.mem_nonDegenerate_iff_strictMono _).mpr (nonboundary_full x he))) hx
  · exact pure_fund p _ hm

theorem d_fund (p : ℕ) : d (fund p) = 0 :=
  Simplex.cycle_top (pure_fund p) (nrm_fund p)

theorem fund_zero : fund 0 = unitCo (Simplex 0) := by
  funext z
  obtain ⟨m, x, rfl⟩ := z.mk_surjective
  cases m with
  | zero =>
    have hx : x ∉ (SSet.boundary 0).obj _ := by rw [SSet.boundary_zero]; exact id
    rw [eq_top x hx]
    exact fund_top _
  | succ m =>
    rw [pure_fund _ _ (show m + 1 ≠ 0 from Nat.succ_ne_zero m), unitCo_mk,
      ite_eq_right (Nat.succ_ne_zero _)]

/-- Cochain supported on the opposite face, before applying the connecting map. -/
def facet (p : ℕ) : Co (Simplex (p + 1)) := extZero (SSet.stdSimplex.δ 0) (fund p)

theorem pure_facet (p : ℕ) : Pure p (facet p) := (pure_fund p).ext_zero _

theorem facet_pull (p : ℕ) : pull (SSet.stdSimplex.δ 0) (facet p) = fund p :=
  pull_extZero _ _

theorem rel_facet (p : ℕ) : Rel (SSet.horn (p + 1) 0) (facet p) := by
  apply Rel.ext_zero
  refine rel_iff.mpr fun z h ↦ rel_iff.mp (rel_fund p) _ ?_
  have he := wall_side p (⊥ : (Simplex 0).Subcomplex)
  let x : (Simplex p ⊗ Simplex 0) _⦋z.dim⦌ :=
    (z.simplex, SSet.stdSimplex.const _ 0 _)
  have hx : x ∈ ((side p ⊥).preimage (opposite p (Simplex 0))).obj _ :=
    Or.inr ⟨h, Set.mem_univ _⟩
  rw [he, wall, SSet.Subcomplex.mem_unionProd_iff] at hx
  exact hx.elim False.elim id

theorem d_facet_top (p : ℕ) : d (facet p) (Op.top (p + 1)) = 1 := by
  let x : Simplex (p + 1) _⦋p + 1⦌ := (Op.top _).simplex
  change d (facet p) (.mk x) = _
  rw [d_mk, Fin.sum_univ_succ]
  have h : facet p (.mk ((Simplex _).δ 0 x)) = 1 := by
    have e := congrFun (facet_pull p) (Op.top p)
    exact e.trans (fund_top p)
  rw [h, Finset.sum_eq_zero, add_zero]
  intro j _
  apply (rel_facet p).eval
  rw [SSet.mem_horn_iff_notMem_range]
  refine ⟨j.succ, Fin.succ_ne_zero _, ?_⟩
  rintro ⟨k, hk⟩
  exact Fin.succAbove_ne _ _ hk

theorem d_facet (p : ℕ) : d (facet p) = fund (p + 1) := by
  funext z
  obtain ⟨m, x, rfl⟩ := z.mk_surjective
  by_cases hm : m = p + 1
  · subst m
    by_cases hx : x ∈ (SSet.boundary (p + 1)).obj _
    · rw [(rel_fund _).eval _ hx]
      obtain ⟨j, hj⟩ := (SSet.mem_boundary_iff_notMem_range _).mp hx
      by_cases h0 : j = 0
      · subst j
        obtain ⟨t, rfl⟩ := (missing_iff x 0).mp hj
        rw [← pull_mk (SSet.stdSimplex.δ _) (d (facet p)), ← d_pull, facet_pull,
          d_fund, Pi.zero_apply]
      · exact (rel_facet p).on_d.eval _ ((SSet.mem_horn_iff_notMem_range _ _).mpr ⟨j, h0, hj⟩)
    · rw [eq_top x hx]
      exact (d_facet_top p).trans (fund_top _).symm
  · rw [(pure_facet p).d _ hm, pure_fund _ _ hm]

end Cell

end TopologyByExample.CellLike
