/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Sequences

/-!
# Elementary operations for internal topology

Input and output are arguments of a relation. Where the operation is
total and single valued, its evaluation rule eliminates the output.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

/-- Evaluate a predicate at a function value. -/
def At (f i : M.Domain) (P : M.Domain → Prop) : Prop := ∃ y, M.Edge f i y ∧ P y

/-- A map to subsets of X. -/
def Subsets (I X f : M.Domain) : Prop := ∃ B, Power M X B ∧ M.Maps I B f

derive_membership Subsets

/-- D is the relative complement of Y in X. -/
def Difference (X Y D : M.Domain) : Prop := ∀ x, x ∈ D ↔ x ∈ X ∧ x ∉ Y

derive_membership Difference

/-- D consists of the common elements of X and Y. -/
def Intersection (X Y D : M.Domain) : Prop := ∀ x, x ∈ D ↔ x ∈ X ∧ x ∈ Y

derive_membership Intersection

/-- Only finitely many elements of X are outside Y. -/
def FiniteDifference (w X Y : M.Domain) : Prop := ∃ D, Difference M X Y D ∧ Finite M w D

derive_membership FiniteDifference

/-- Only finitely many elements belong to both sets. -/
def FiniteIntersection (w X Y : M.Domain) : Prop := ∃ D, Intersection M X Y D ∧ Finite M w D

derive_membership FiniteIntersection

/-- D is a finite subset of X. -/
def FinitePart (w X D : M.Domain) : Prop := D ⊆ X ∧ Finite M w D

derive_membership FinitePart

end TopologyByExample.Forcing.MembershipModel.Topology
