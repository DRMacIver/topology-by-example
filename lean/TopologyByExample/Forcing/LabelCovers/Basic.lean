/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Agreement on high sets and countable subcovers

Let `B` be a family of sets and `H` a list of distinguished sets indexed by the countable
ordinals. A tuple lies in the closure of some others if countably many of those tuples suffice
to match it on each finite collection of sufficiently late distinguished sets. The preservation
argument uses both orders of separation for tuples and a finite coverage test for single labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- Coordinatewise agreement on a collection of distinguished sets. -/
def Agree (H n D b a : ZFSet.{u}) : Prop :=
  ∀ d ∈ D, ∀ j ∈ n, apply b j ∩ apply H d = apply a j ∩ apply H d

/-- The tuple `b` can be approximated on each finite set of sufficiently late coordinates
by the tuples of `f` with indices in a bounded part of `I`. -/
def Approx (V : Set ZFSet.{u}) [TransitiveModel V] (H n f I b : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In V, ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
    ∃ i ∈ I, i ∈ ξ ∧ Agree H n D b (apply f i)

/-- The labels whose indices belong to `F` cover `b`. -/
def Covers (f F b : ZFSet.{u}) : Prop :=
  ∀ x ∈ b, ∃ i ∈ F, x ∈ apply f i

/-- A list of labels has a member covered by finitely many earlier labels. -/
def HasCover (V : Set ZFSet.{u}) [TransitiveModel V] (J f : ZFSet.{u}) : Prop :=
  ∃ i ∈ J, ∃ F ∈ finSubsetsIn V (aleph1In V), F ⊆ J ∩ i ∧ Covers f F (apply f i)

/-- The two separation tests on tuples of a fixed length. -/
structure Dense (V : Set ZFSet.{u}) [TransitiveModel V] (B H n : ZFSet.{u}) : Prop where
  /-- Every uncountable list has a member approximated by earlier tuples. -/
  left : ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
    ∀ f ∈ V, ZFSet.IsFunc J (funsIn V n B) f →
    ∃ i ∈ J, Approx V H n f (J ∩ i) (apply f i)
  /-- Every uncountable list has a member approximated by later tuples. -/
  right : ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
    ∀ f ∈ V, ZFSet.IsFunc J (funsIn V n B) f →
    ∃ i ∈ J, Approx V H n f (J \ insert i i) (apply f i)

/-- The properties of labels to be preserved in the iteration. -/
structure Good (V : Set ZFSet.{u}) [TransitiveModel V] (B H : ZFSet.{u}) : Prop where
  /-- The family of labels belongs to the model. -/
  mem : B ∈ V
  /-- The distinguished sets belong to the model as a list. -/
  marks : H ∈ V
  /-- All finite tuple lengths satisfy both separation tests. -/
  dense : ∀ n ∈ ZFSet.omega, Dense V B H n
  /-- The coverage test for lists subordinate to the distinguished sets. -/
  cover : ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
    ∀ f ∈ V, ZFSet.IsFunc J B f → (∀ i ∈ J, apply f i ⊆ apply H i) → HasCover V J f

end TopologyByExample.Forcing.LabelCovers
