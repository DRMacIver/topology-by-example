/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Internal
public import TopologyByExample.Forcing.FarRelationRows.GoodSets

/-!
# A free sequence principle for completely normal compacta

Use sets of countable ordinals, one of which must contain infinitely many
terms of each sequence of countable ordinals. A countable relation attaches
such ordinals as labels to members of a list of points. We require free
sequences only when thinning to the labels in a single set is possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows

variable (V : Set ZFSet.{u}) [TransitiveModel V]

/-- One member of the collection contains infinitely many terms of the sequence. -/
def Captures (B : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) f →
    ∃ b ∈ B, b ⊆ aleph1In V ∧ ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ apply f n ∈ b

/-- Every point of the list paired by `d` with a label in `b` contains `U`. -/
def Covers (k d b U : ZFSet.{u}) : Prop :=
  ∀ x ∈ b, ∀ ξ ∈ aleph1In V, ZFSet.pair x ξ ∈ d → In k ξ U

/-- The thinned set is far from all the points, or its cluster points lie
in the closure of the points with labels in one member of the collection. -/
def Refines (B R k d r : ZFSet.{u}) : Prop :=
  (∃ U ∈ realsIn V, Far R U r ∧ Covers V k d (aleph1In V) U) ∨
  ∃ b ∈ B, b ⊆ aleph1In V ∧ ∀ U ∈ realsIn V, Covers V k d b U →
    ∀ W ∈ realsIn V, Far R U W →
      ¬ ∀ m ∈ ZFSet.omega, ∃ n ∈ r, m ∈ n ∧ n ∈ W

/-- The thinning condition for all countable relations on the list. -/
def Thinnable (B R : ZFSet.{u}) : Prop :=
  ∀ k ∈ V, (∀ ξ ∈ aleph1In V, IsUltraOn ZFSet.omega (realsIn V) (In k ξ)) →
    ∀ d ∈ V, d ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → IsCountableIn V d →
      ∀ q ∈ realsIn V, (∀ m ∈ ZFSet.omega, ∃ n ∈ q, m ∈ n) →
        ∃ r ∈ realsIn V, r ⊆ q ∧ (∀ m ∈ ZFSet.omega, ∃ n ∈ r, m ∈ n) ∧ Refines V B R k d r

/-- Every splitting relation admitting the specified thinning has a free sequence. -/
def Principle : Prop :=
  ∃ B ∈ V, Captures V B ∧ ∀ R ∈ V, R ⊆ ZFSet.prod (realsIn V) (realsIn V) →
    IsFarOn ZFSet.omega (realsIn V) R → IsSplittingFarOn ZFSet.omega (realsIn V) R →
      Thinnable V B R → ¬ NoFree V R

end TopologyByExample.Forcing.Tracked.Selections
