/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Projective
public import TopologyByExample.Theorems.CellLike.ProductBasis

/-!
# Coordinate projections of cocycle spaces

A simplicial space of cocycle arrays splits into a chosen coordinate and
the remaining array. Coordinates of degree greater than n do not affect
n-simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace EM

variable {K J : Type} (g : K → ℕ) {n : ℕ}

/-- Read an array along an index map. -/
def restrict (e : J → K) : EM g ⟶ EM (g ∘ e) where
  app _ := ↾fun x ↦ ⟨fun j ↦ x.val (e j), fun j ↦ x.property (e j)⟩
  naturality _ _ _ := rfl

/-- Projection onto one cocycle. -/
abbrev proj (k : K) : EM g ⟶ Space (g k) := restrict g (fun _ : Unit ↦ k)

theorem proj_generator (k : K) :
    pull (proj g k) (Space.generator (g k)) = Classifier.cocycle g k := rfl

theorem proj_fundamental (k : K) :
    act (proj g k) (Space.fundamental (g k)) = (Classifier.fundamental g).val k := by
  unfold Space.fundamental
  rw [act_cl _ (Space.closed_generator _), proj_generator]
  rfl

theorem restrict_proj (e : J → K) (j : J) :
    restrict g e ≫ proj (g ∘ e) j = proj g (e j) := rfl

theorem split (k : K) :
    Joint (restrict g (fun j : {j // j ≠ k} ↦ j.val)) (proj g k) := by
  classical
  intro m
  constructor
  · intro x y he
    refine Subtype.ext (funext fun j ↦ ?_)
    by_cases hj : j = k
    · subst j
      exact congrArg (fun z : (Space (g k)).obj m ↦ z.val ()) (Prod.mk.inj he).2
    · exact congrArg (fun z : (EM (fun i : {i // i ≠ k} ↦ g i.val)).obj m ↦
        z.val ⟨j, hj⟩) (Prod.mk.inj he).1
  · rintro ⟨x, y⟩
    let t : K → Co (SSet.stdSimplex.obj m.unop) :=
      fun j ↦ if h : j = k then y.val () else x.val ⟨j, h⟩
    have ht : Admissible g True t := by
      intro j
      unfold t
      split
      · rename_i he
        subst j
        exact y.property ()
      · rename_i he
        exact x.property ⟨j, he⟩
    refine ⟨⟨t, ht⟩, Prod.ext (Subtype.ext (funext fun j ↦ ?_)) (Subtype.ext (funext fun i ↦ ?_))⟩
    · exact (dite_eq_right j.property : t j = x.val j)
    · cases i
      exact (dite_eq_left rfl : t k = y.val ())

/-- Extend a restricted array by zero. -/
def extend (p : K → Prop) [DecidablePred p] :
    EM (g ∘ (Subtype.val : Subtype p → K)) ⟶ EM g where
  app _ := ↾fun x ↦ ⟨fun k ↦ if h : p k then x.val ⟨k, h⟩ else 0, by
    intro k
    dsimp only
    split
    · rename_i h
      exact x.property ⟨k, h⟩
    · exact ⟨Normal.zero _, fun _ ↦ map_zero _⟩⟩
  naturality {m n} θ := by
    apply ConcreteCategory.hom_ext
    intro x
    refine Subtype.ext (funext fun k ↦ ?_)
    change (if h : p k then pull (SSet.stdSimplex.map θ.unop) (x.val ⟨k, h⟩) else 0) =
      pull (SSet.stdSimplex.map θ.unop) (if h : p k then x.val ⟨k, h⟩ else 0)
    by_cases hk : p k
    · rw [dite_eq_left hk, dite_eq_left hk]
    · rw [dite_eq_right hk, dite_eq_right hk, map_zero]

theorem extend_restrict (p : K → Prop) [DecidablePred p] :
    extend g p ≫ restrict g (Subtype.val : Subtype p → K) = 𝟙 _ := by
  apply NatTrans.ext
  funext m
  apply ConcreteCategory.hom_ext
  intro x
  refine Subtype.ext (funext fun k ↦ ?_)
  change (if h : p k.val then x.val ⟨k.val, h⟩ else 0) = x.val k
  rw [dite_eq_left k.property]

theorem restrict_extend (p : K → Prop) [DecidablePred p] (h : ∀ k, g k ≤ n → p k)
    (x : EM g _⦋n⦌) :
    (restrict g _ ≫ extend g p).app _ x = x := by
  refine Subtype.ext (funext fun k ↦ ?_)
  change (if h' : p k then x.val k else 0) = x.val k
  by_cases hk : p k
  · rw [dite_eq_left hk]
  · rw [dite_eq_right hk]
    exact (Simplex.high_zero (x.property.normal k).pure (x.property.normal k).nrm
      (lt_of_not_ge fun e ↦ hk (h _ e))).symm

end EM

end TopologyByExample.CellLike
