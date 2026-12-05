/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen, Related Result 144: the square of a Suslin line does not satisfy the chain condition

Related Result 144 makes two claims about a Suslin line `S`, a dense, unbounded, complete linear order
with the chain condition that is not separable. The first claim is that `S` satisfies the chain
condition and is not separable; this is exactly what `IsSuslinLine` asserts, so it is recorded as the
definition `RelatedResult.suslin_line_ccc_and_not_separable`. The second claim is that the product
space `S × S`, with the product of the order topology, carries a collection of open sets, each
non-empty, that are pairwise disjoint yet not countable, and so fails the chain condition. The book derives this from non-separability and
cites Kunen for the construction; the construction is not reproduced here. Both claims are stated as
Related Result definitions (`RelatedResult.suslin_line_square_uncountable_disjoint_family` and
`RelatedResult.suslin_line_square_not_ccc`). No hypothesis is added or dropped.

The chain condition of a topological space is not in the glossary, which only has the linear-order
version. It is defined below as a local notion, and it is used only for the product `S × S`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 144 (local notion). A topological space satisfies the chain condition
when every family of pairwise disjoint non-empty open sets is countable. The glossary's `LinOrderCCC`
is the same condition for linear orders with their intervals, and `CCC` is about forcing posets. -/
def TopologicalCCC (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set (Set X), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) → F.PairwiseDisjoint id → F.Countable

/-- Halbeisen, Related Result 144, first claim. Every Suslin line satisfies the chain condition and is
not separable. -/
def RelatedResult.suslin_line_ccc_and_not_separable : Prop :=
  ∀ (S : Type u) [LinearOrder S], IsSuslinLine S → LinOrderCCC S ∧ ¬ IsSeparableLinOrder S

/-- Halbeisen, Related Result 144, construction. For a Suslin line with its order topology, the
product space carries a collection of open sets, each non-empty, that are pairwise disjoint yet not
countable. -/
def RelatedResult.suslin_line_square_uncountable_disjoint_family : Prop :=
  ∀ (S : Type u) [LinearOrder S] [TopologicalSpace S] [OrderTopology S], IsSuslinLine S →
    ∃ F : Set (Set (S × S)), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) ∧ F.PairwiseDisjoint id ∧
      ¬ F.Countable

/-- Halbeisen, Related Result 144, conclusion. For a Suslin line with its order topology, the product
space does not satisfy the chain condition. -/
def RelatedResult.suslin_line_square_not_ccc : Prop :=
  ∀ (S : Type u) [LinearOrder S] [TopologicalSpace S] [OrderTopology S], IsSuslinLine S →
    ¬ TopologicalCCC (S × S)

end Halbeisen
