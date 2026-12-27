/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.IdealTukey
public import TopologyByExample.Forcing.Cichon.Category.Read
public import TopologyByExample.Forcing.Cichon.Diagram.RealMix
public import TopologyByExample.Forcing.Cichon.Diagram.Separation
public import TopologyByExample.Forcing.Cichon.Localization.Equivalence
public import TopologyByExample.Forcing.Cichon.Localization.NullBasis
public import TopologyByExample.Forcing.Cichon.Localization.Singleton

/-!
# The full Boolean-valued null ideal

We use membership in a limsup of small clopens as the basis of the
ideal. Membership of arbitrary extensional subsets can depend on the
generic. We compare both membership and inclusion on all such subsets
with the two corresponding relations used by the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open BooleanRelation Point Filter

/-- Changing a code on a disjoint Boolean region does not affect visits. -/
theorem nullSet_congr (x z y : RealName B) : realEq x z ⊓ nullSet x y ≤ nullSet z y := by
  have hx : Rep (nullSet x y) (fun w => Visits (real w x) (bits (real w y))) :=
    eventually_visits x y
  refine ((realEq_rep x z).inf hx).le (eventually_visits z y) ?_
  exact Eventually.of_forall fun _ h => h.1 ▸ h.2

/-- The null ideal on Cantor space has the limsup codes as a basis. -/
theorem nullBasis : IdealBasis (@bitsEq B _) (dual (@rel B _ 1)) where
  refl := bitsEq_refl
  symm := bitsEq_symm
  trans := bitsEq_trans
  extensional c x y := by rw [inf_comm]; exact nullSet_ext c x y
  mix b hd := by
    obtain ⟨y, hy⟩ := mixReal hd id
    exact ⟨y, fun i x => (inf_le_inf_right _ (hy i)).trans (nullSet_congr i y x)⟩
  singleton := nullSet_singleton
  countable := nullSet_countable
  proper := nullSet_proper

/-- A name for an arbitrary null subset of Cantor space. -/
abbrev NullSet (B : Type u) [CompleteBooleanAlgebra B] :=
  IdealMember (@bitsEq B _) (dual (@rel B _ 1))

/-- Membership in an arbitrary null set. -/
def inNull (x : RealName B) (s : NullSet B) : B := member x s

/-- Inclusion between arbitrary null sets. -/
def nullSubset (s t : NullSet B) : B := inclusion s t

variable {p : Targets.{u} 4}

/-- Additivity of the null ideal. -/
theorem Forces.add_null (h : Forces B p) : Minimum (dual (@nullSubset B _)) (p.b 0) := by
  have h' : Minimum (dual (@subNull B _)) (p.b 0) :=
    (h.left 0).transfer subNull_tukey_localization.dual localization_tukey_subNull.dual
  exact nullBasis.add h'

/-- Covering number of the null ideal. -/
theorem Forces.cov_null (h : Forces B p) : Minimum (@inNull B _) (p.b 1) :=
  nullBasis.cov (h.left 1)

/-- Uniformity of the null ideal. -/
theorem Forces.non_null (h : Forces B p) : Minimum (dual (@inNull B _)) (p.d 1) := by
  apply nullBasis.non
  rw [dual_dual]
  exact h.right 1

/-- Cofinality of the null ideal. -/
theorem Forces.cof_null (h : Forces B p) : Minimum (@nullSubset B _) (p.d 0) := by
  have h' : Minimum (@subNull B _) (p.d 0) :=
    (h.right 0).transfer localization_tukey_subNull subNull_tukey_localization
  exact nullBasis.cof h'

end Cichon

end TopologyByExample.Forcing
