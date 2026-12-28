/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FilteredCup
public import TopologyByExample.Theorems.CellLike.RelativeProduct

/-!
# Simplicial charts and the filtration

A chart over a nondegenerate base simplex is a trivialization over its
characteristic map. Pulling the filtration back to such a chart, the
previous skeleton cuts out exactly the boundary of the simplex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E X : SSet.{0}} {f : E ⟶ B} {p n : ℕ}

/-- Trivializations of a simplicial map over all nondegenerate base simplices. -/
structure Charts (f : E ⟶ B) (X : SSet.{0}) where
  /-- Local product coordinates. -/
  chart : ∀ {p}, B.nonDegenerate p → (Simplex p ⊗ X ⟶ E)
  over : ∀ {p} (x : B.nonDegenerate p),
    chart x ≫ f = fst _ X ≫ SSet.yonedaEquiv.symm x.val
  fiber : ∀ {p n} (x : B.nonDegenerate p) (u : Simplex p _⦋n⦌) (y : E _⦋n⦌),
    f.app _ y = B.map (SSet.stdSimplex.objEquiv u).op x.val →
    ∃! t : X _⦋n⦌, (chart x).app _ (u, t) = y

namespace Charts

variable (C : Charts f X)

theorem over_apply (x : B.nonDegenerate p) (z : (Simplex p ⊗ X) _⦋n⦌) :
    f.app _ ((C.chart x).app _ z) = B.map (SSet.stdSimplex.objEquiv z.1).op x.val :=
  congr_hom (NatTrans.congr_app (C.over x) (Opposite.op ⦋n⦌)) z

theorem epi_of_interior {u : Simplex p _⦋n⦌}
    (h : u ∉ (SSet.boundary p).obj _) : Epi (SSet.stdSimplex.objEquiv u) :=
  SimplexCategory.epi_iff_surjective.mpr ((Cell.nonboundary_iff _).mp h)

theorem skeleton_iff_boundary (x : B.nonDegenerate p) (z : (Simplex p ⊗ X) _⦋n⦌) :
    f.app _ ((C.chart x).app _ z) ∈ (B.skeleton p).obj _ ↔ z.1 ∈ (SSet.boundary p).obj _ := by
  rw [C.over_apply]
  constructor
  · intro h
    by_contra he
    have := epi_of_interior he
    obtain ⟨⟨s⟩⟩ := isSplitEpi_of_epi (SSet.stdSimplex.objEquiv z.1)
    have hs := (B.skeleton p).map s.section_.op h
    have e := map_twice x.val s.section_ (SSet.stdSimplex.objEquiv z.1)
    rw [s.id, op_id, B.map_id] at e
    rw [Set.mem_preimage, e] at hs
    exact (Nat.lt_irrefl p) ((B.mem_skeleton_obj_iff_of_nonDegenerate x p).mp hs)
  · intro h
    cases p with
    | zero =>
      rw [SSet.boundary_zero] at h
      exact False.elim h
    | succ p =>
      obtain ⟨j, hj⟩ := (SSet.mem_boundary_iff_notMem_range _).mp h
      obtain ⟨u, hu⟩ := (Cell.missing_iff _ _).mp hj
      rw [← hu]
      change B.map (SSet.stdSimplex.objEquiv u ≫ SimplexCategory.δ j).op x.val ∈ _
      rw [← map_twice]
      exact (B.skeleton _).map _ (B.mem_skeleton _ (Nat.lt_succ_self p))

theorem chart_unique (x x' : B.nonDegenerate p) (u v : (Simplex p ⊗ X) _⦋n⦌)
    (h : u.1 ∉ (SSet.boundary p).obj _) (e : (C.chart x).app _ u = (C.chart x').app _ v) :
    x = x' ∧ u = v := by
  have h₁ := C.over_apply x u
  have h₂ := C.over_apply x' v
  rw [← e] at h₂
  have := epi_of_interior h
  have hx := B.unique_nonDegenerate_simplex _ _ x h₁ _ x' h₂
  have hu := SSet.stdSimplex.objEquiv.injective
    (B.unique_nonDegenerate_map _ _ x h₁ _ x' h₂)
  subst x'
  obtain ⟨u, b⟩ := u
  obtain ⟨v, c⟩ := v
  change u = v at hu
  subst v
  have hc := (C.fiber x u _ h₁).unique (show (C.chart x).app _ (u, b) = _ from rfl) e.symm
  exact ⟨rfl, Prod.ext rfl hc⟩

variable {a : Co E}

theorem chart_wall (x : B.nonDegenerate p) (h : W f p a) :
    Rel (Cell.wall p ⊥) (pull (C.chart x) a) := by
  rw [rel_iff]
  intro t ht
  rw [Cell.wall, SSet.Subcomplex.mem_unionProd_iff] at ht
  exact h.eval _ ((C.skeleton_iff_boundary x t.simplex).mpr (ht.elim False.elim id))

theorem chart_zero (x : B.nonDegenerate p) (h : W f (p + 1) a) :
    pull (C.chart x) a = 0 := by
  funext t
  exact h.factor _ (Nat.lt_succ_self _) _ _ (C.over_apply x t.simplex)

theorem successor (h : W f p a)
    (hz : ∀ x : B.nonDegenerate p, pull (C.chart x) a = 0) : W f (p + 1) a := by
  refine W.mk fun n y hy ↦ ?_
  rw [B.skeleton_succ] at hy
  rcases hy with hy | hy
  · exact h.eval _ hy
  · rw [Subfunctor.iSup_obj, Set.mem_iUnion] at hy
    obtain ⟨x, hx⟩ := hy
    obtain ⟨g, hg⟩ := (SSet.Subcomplex.mem_ofSimplex_obj_iff _ _).mp hx
    let u : Simplex p _⦋n⦌ := SSet.stdSimplex.objEquiv.symm g
    have hu : f.app _ y = B.map (SSet.stdSimplex.objEquiv u).op x.val := by
      unfold u
      rw [SSet.stdSimplex.objEquiv.apply_symm_apply]
      exact hg.symm
    obtain ⟨t, ht, _⟩ := C.fiber x u y hu
    have he := congrFun (hz x) (.mk (u, t))
    rw [pull_mk, ht] at he
    exact he

end Charts

end TopologyByExample.CellLike
