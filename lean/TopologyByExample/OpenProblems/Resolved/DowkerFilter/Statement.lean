/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# A family of asymmetric relations in a model

Each label defines directed edges by reading two bits in opposite
orders. For a block of at most ℵ₁ many records, we require that all
tests achievable by partial functions on arbitrarily fresh coordinates
can be achieved by the given matrix. The target vertex can either be
specified exactly or chosen above a prescribed bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowkerFilter.Internal

open TransitiveModel

open FarRelationRows

/-- A coordinate is a label and two vertices. -/
def keys (L S : ZFSet.{u}) := ZFSet.prod (ZFSet.prod L S) S

/-- A record is a vertex together with a countable set of labelled sources. -/
def records (V : Set ZFSet.{u}) [TransitiveModel V] (L S : ZFSet.{u}) :=
  ZFSet.prod S (cntSubsetsIn V (ZFSet.prod L S))

/-- The directed relation read from a bit matrix. -/
def Fires (p l x : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair l x) (zfNat 1) ∈ p ∧
  ZFSet.pair (ZFSet.pair (ZFSet.pair (fst l) x) (snd l)) (zfNat 0) ∈ p

/-- Simultaneous positive answers to all edges asked at two vertices. -/
def Ready (p a B y : ZFSet.{u}) : Prop :=
  (∀ l ∈ snd a, Fires p l y) ∧ ∀ l ∈ B, Fires p l (fst a)

/-- Mode zero allows a choice in the final segment starting at `d`. -/
def Allow (t d y : ZFSet.{u}) : Prop := y = d ∨ (t = ∅ ∧ d ∈ y)

/-- The support of `p` is disjoint from both sets of excluded coordinates. -/
def Avoids (p E C : ZFSet.{u}) : Prop := ∀ x ∈ dom p, x ∉ E ∧ x ∉ C

/-- Simultaneously realize all robust requirements on each small block. -/
def Many (V : Set ZFSet.{u}) [TransitiveModel V] (L S F : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ records V L S → SmallIn V D →
    ∃ E ∈ V, E ⊆ keys L S ∧ SmallIn V E ∧
      ∀ B ∈ cntSubsetsIn V (ZFSet.prod L S), ∀ d ∈ S, ∀ t ∈ zfNat 2,
        (∀ C ∈ cntSubsetsIn V (keys L S),
          ∃ a ∈ D, ∃ y ∈ S, Allow t d y ∧
            ∃ p ∈ cntPartialFunsIn V (keys L S) (zfNat 2), Avoids p E C ∧ Ready p a B y) →
        ∃ a ∈ D, ∃ y ∈ S, Allow t d y ∧ Ready F a B y

/-- There are enough labels to index all binary colourings. -/
def MatrixIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ L ∈ V, HasInjectionIn V (powersetIn V (aleph2In V)) L ∧
    ∃ F ∈ V, IsFunction F ∧ Many V L (aleph2In V) F

end TopologyByExample.Forcing.DowkerFilter.Internal
