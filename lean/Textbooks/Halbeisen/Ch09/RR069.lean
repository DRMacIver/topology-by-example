/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 69: partitions into closed sets

The cardinal `closedPartitionNumber` is the least size of an uncountable partition of the space `ℕ → Fin 2`
into nonempty pairwise disjoint closed sets. The related result records four claims about it: that it does
not depend on which uncountable Polish space is partitioned; that it does not depend on whether the pieces
are required to be closed, compact, or countable unions of closed sets; and that it is at least the dominating
number. The Polish spaces are Mathlib's `PolishSpace`, which is equivalent to the book's description (separable
and completely metrisable, hence homeomorphic to a complete metric space with a countable dense subset). The
countable unions of closed sets are the local predicate `IsFSigmaSet`. Partitions are total: a partition is a
set of subsets of the space, and `Cardinal.mk` counts its members. The statements about forcing models, the
consistency of `d < 𝔞_T`, and the statement that `𝔞_T = ω₁` holds in the random model are not stated: they are
claims about models and consistency, which this formalization does not treat. The independence of the kind of
piece is stated for every uncountable Polish space, which is the stronger of the two readings the book's
sentence admits; the other reads it as concerning only `ℕ → Fin 2`, and is weaker.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

-- LOCAL DEF
/-- A partition of `X` into sets with the property `Good`: every member is nonempty and has `Good`, distinct
members are disjoint, and the members cover `X`. -/
def IsPartitionInto {X : Type u} (P : Set (Set X)) (Good : Set X → Prop) : Prop :=
  (∀ A ∈ P, Good A ∧ A.Nonempty) ∧ (∀ A ∈ P, ∀ B ∈ P, A ≠ B → Disjoint A B) ∧ ⋃₀ P = univ

-- LOCAL DEF
/-- A set that is a countable union of closed sets, in an arbitrary topological space. On the Baire space
`ℕ → ℕ` this is the same notion as Chapter 22's glossary `IsFSigma` (also countable unions of closed sets);
that one is defined only on `ℕ → ℕ`, so the general form stays local here. -/
def IsFSigmaSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ A = ⋃ n, F n

-- LOCAL DEF
/-- The least cardinality of an uncountable partition of `X` into sets with the property `Good`. -/
noncomputable def minPartitionSize {X : Type u} (Good : Set X → Prop) : Cardinal.{u} :=
  sInf {κ | ∃ P : Set (Set X), IsPartitionInto P Good ∧ ¬ P.Countable ∧ Cardinal.mk P = κ}

-- LOCAL DEF
/-- The cardinal `𝔞_T`: the least size of an uncountable partition of `ℕ → Fin 2` into nonempty disjoint
closed sets. -/
noncomputable def closedPartitionNumber : Cardinal.{0} :=
  minPartitionSize (fun A : Set (ℕ → Fin 2) => IsClosed A)

/-- Halbeisen, Related Result 69. For every uncountable Polish space `X`, the least size of an uncountable
partition of `X` into closed sets equals `𝔞_T`, which is defined on `ℕ → Fin 2`; the cardinal on the left
is lifted to the universe of `X`. -/
def RelatedResult.closedPartitionNumber_independent_of_space : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [PolishSpace X], ¬ Countable X →
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsClosed A)

/-- Halbeisen, Related Result 69. For every uncountable Polish space `X`, the least size of an uncountable
partition of `X` into compact sets, and the least size of an uncountable partition of `X` into countable
unions of closed sets, both equal `𝔞_T`. -/
def RelatedResult.closedPartitionNumber_independent_of_kind : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [PolishSpace X], ¬ Countable X →
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsCompact A) ∧
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsFSigmaSet A)

/-- Halbeisen, Related Result 69. The dominating number is at most `𝔞_T`. -/
def RelatedResult.dominatingNumber_le_closedPartitionNumber : Prop :=
  dominatingNumber ≤ closedPartitionNumber

end Halbeisen
