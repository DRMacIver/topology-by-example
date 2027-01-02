/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Products

/-!
# Axiom-free evaluation rules for graphs

The tests in the first-order axioms can be unfolded directly into
predicates in the membership language. These rules hold even before
a unique object coding each ordered pair has been obtained.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

variable {a b f : M.Domain}

theorem maps_rule : M.Maps a b f ↔ M.RelationOn a b f ∧
    ∀ x ∈ a, ∃ y ∈ b, M.Edge f x y ∧ ∀ z ∈ b, M.Edge f x z → z = y := by
  simp only [Maps, isFunc, eval_and, eval_ball, eval_bex, eval_imp, eval_eq, cons_zero,
    cons_succ, Ordered.eval_formula, Edge, edge, RelationOn, InProduct]
  rfl

theorem bounded_rule :
    M.BoundedBy a b ↔ ∃ g, M.Maps a b g ∧
      ∀ x ∈ a, ∀ y ∈ a, ∀ z ∈ b, M.Edge g x z → M.Edge g y z → x = y := by
  simp only [BoundedBy, embedsIn, eval_ex, eval_and, eval_ball, eval_imp, eval_eq, cons_zero,
    cons_succ, Maps.eval_formula, Edge.eval_formula]
  rfl

end TopologyByExample.Forcing.MembershipModel
