/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Filter bases on finite sets of vertices

A block consists of a countable ordinal and a filter base on sets of vertices of a fixed finite
size below it. The relation test asks for an initial segment of a family of blocks in which
some block avoids any given finite set of rows. Compact spaces of countable tightness supply
the test by taking limits first along the individual filter bases and then along the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

/-- No directed edge from an earlier vertex in `s` to a later vertex in `t`. -/
def Misses (R s t : ZFSet.{u}) : Prop :=
  ∀ i ∈ s, ∀ j ∈ t, i ∈ j → ZFSet.pair i j ∉ R

/-- A filter base on the sets of `k` vertices between `α` (inclusive) and `β` (exclusive). -/
def Block (V : Set ZFSet.{u}) (k α β D : ZFSet.{u}) : Prop :=
  (∃ A ∈ D, True) ∧
  (∀ A ∈ D, ∃ s ∈ A, True) ∧
  (∀ A ∈ D, ∀ B ∈ D, ∃ C ∈ D, C ⊆ A ∧ C ⊆ B) ∧
  ∀ A ∈ D, ∀ s ∈ A, s ⊆ β ∧ (∀ i ∈ s, i ∉ α) ∧ HasBijectionIn V k s

/-- Every family of blocks reaching arbitrarily high admits a uniform bound for avoiding
finite sets. The bound is on the ordinal attached to the block. -/
def Blocks (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ C ∈ V,
    (∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, ∃ D ∈ V, ZFSet.pair β D ∈ C ∧ Block V k α β D) →
    ∃ ξ ∈ aleph1In V, ∀ F ∈ finSubsetsIn V (aleph1In V),
      ∃ β ∈ ξ, ∃ D ∈ V, ZFSet.pair β D ∈ C ∧ ∀ A ∈ D, ∃ s ∈ A, Misses R s F

end TopologyByExample.Forcing.LabelCovers
