/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ProductBasis
public import TopologyByExample.Theorems.CellLike.WordFamily

/-!
# Splitting a simple family of generators

A disjoint union of two families indexes square-free products by pairs
of finite sets of indices. Its basis condition then agrees with the
ordinary product basis condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {p : E ⟶ X}
  {I J K : Type*}

/-- Finite subsets of a disjoint union. -/
def splitFinset (I J : Type*) : Finset I × Finset J ≃ Finset (I ⊕ J) where
  toFun z := z.1.disjSum z.2
  invFun s := (s.toLeft, s.toRight)
  left_inv _ := Prod.ext toLeft_disjSum toRight_disjSum
  right_inv _ := toLeft_disjSum_toRight

namespace Family

variable (U : Family E I) (V : Family E J)

/-- Disjoint union retaining the two index types as summands. -/
def joint : Family E (I ⊕ J) where
  deg := Sum.elim U.deg V.deg
  val := Sum.elim U.val V.val
  pure
    | .inl i => U.pure i
    | .inr j => V.pure j

theorem split_degree (z : Finset I × Finset J) :
    (U.joint V).simple.deg (splitFinset _ _ z) = (U.simple.times V.simple).deg z :=
  sum_disjSum z.1 z.2 (U.joint V).deg

theorem split_val (z : Finset I × Finset J) :
    (U.joint V).simple.val (splitFinset _ _ z) = (U.simple.times V.simple).val z :=
  prod_disjSum z.1 z.2 (U.joint V).val

theorem joint_simple (h : (U.simple.times V.simple).Basis) : (U.joint V).simple.Basis := by
  refine h.transport (splitFinset _ _).symm ?_ ?_
  · intro s
    simpa using (U.split_degree V ((splitFinset I J).symm s)).symm
  · intro s
    simpa using (U.split_val V ((splitFinset I J).symm s)).symm

theorem simple_pull {X : SSet.{0}} (f : X ⟶ E) : (U.pull f).simple = U.simple.pull f := by
  apply Family.ext
  · intro s
    rfl
  · intro s
    exact (map_prod (actAlg f) U.val s).symm

theorem simple_reindex {J : Type*} (e : J ≃ I) :
    (U.reindex e).simple = U.simple.reindex e.finsetCongr := by
  refine Family.ext (fun s ↦ ?_) (fun s ↦ ?_)
  · exact (sum_map s e.toEmbedding U.deg).symm
  · exact (prod_map s e.toEmbedding U.val).symm

theorem simple_basis_equiv (e : J ≃ I) (hd : ∀ j, U.deg (e j) = V.deg j)
    (hv : ∀ j, U.val (e j) = V.val j) (h : V.simple.Basis) : U.simple.Basis := by
  have he : U.reindex e = V := Family.ext hd hv
  rw [← he, U.simple_reindex] at h
  exact h.transport e.finsetCongr.symm
    (fun s ↦ congrArg U.simple.deg (e.finsetCongr.apply_symm_apply s))
    (fun s ↦ congrArg U.simple.val (e.finsetCongr.apply_symm_apply s))

end Family

theorem Joint.simple_basis (h : Joint f p) {U : Family B I} {V : Family X J}
    (hU : U.simple.Basis) (hV : V.simple.Basis) (hF : V.LocallyFinite) :
    ((U.pull f).joint (V.pull p)).simple.Basis := by
  apply Family.joint_simple
  rw [Family.simple_pull, Family.simple_pull]
  exact h.basis hU hV hF.simple

end TopologyByExample.CellLike
