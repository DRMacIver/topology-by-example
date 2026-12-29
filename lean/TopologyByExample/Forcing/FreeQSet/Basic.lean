/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Mixed
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Free sets and a designated Q-set

A decision table on the first coordinate names an injective sequence of Cantor reals.
Later separation orders may omit only members of this sequence from the reals on which
positive promises are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

/-- The table `T` reads out the bits of the real in row `ξ` from the filter `G`. -/
@[expose] def Reads (T G ξ x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2, ZFSet.pair n b ∈ x ↔
    ∃ p ∈ G, ZFSet.pair p (ZFSet.pair ξ (ZFSet.pair n b)) ∈ T

/-- The first order has the given relation. -/
@[expose] def First {M : CTM.{u}} (B : Book M) (R : ZFSet.{u}) : Prop :=
  ∀ h₀ : ∅ ∈ aleph2In M.carrier, ∀ G, IsGeneric (B.poset (B.index_lt h₀)) G → B.rel h₀ G = R

/-- Requirements on the first order and the table giving the sequence of reals. -/
structure Start (M : CTM.{u}) (R T : ZFSet.{u}) : Prop where
  mem : R ∈ M.carrier
  sub : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  order : StageRule.IsCountablePreorder M.carrier R
  table : T ∈ M.carrier
  domain : ∀ p z, ZFSet.pair p z ∈ T → p ∈ fsDomain M.carrier (insert ∅ ∅)
  rows : ∀ B : Book M, B.Good ∅ → First B R → ∀ h₁ : B.Index (insert ∅ ∅),
    ∀ G, ∀ hG : IsGeneric (B.poset h₁) G, ∃ U ∈ (M.extend _ hG).carrier,
      IsInjection (aleph1In M.carrier) (cantorRealsIn (M.extend _ hG).carrier) U ∧
      ∀ ξ ∈ aleph1In M.carrier, Reads T (genericSet (B.poset h₁) G) ξ (apply U ξ)

/-- A presentation of the separation order, permitting repetition of conditions. -/
structure Copy (V : Set ZFSet.{u}) [TransitiveModel V] (Y R e : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc (aleph1In V) (sepP V Y) e
  top : apply e ∅ = ZFSet.pair ∅ ∅
  onto : ∀ p ∈ sepP V Y, ∃ i ∈ aleph1In V, apply e i = p
  le : ∀ i ∈ aleph1In V, ∀ j ∈ aleph1In V, ZFSet.pair i j ∈ R ↔
    SepLe (sepA V) (sepB V Y) (apply e i) (apply e j)

/-- Every real excluded from positive promises is named by the table. -/
@[expose] def QStage (V : Set ZFSet.{u}) [TransitiveModel V] (T G R : ZFSet.{u}) : Prop :=
  ∃ Y ∈ V, Y ⊆ cantorRealsIn V ∧
    (∀ x ∈ cantorRealsIn V, x ∉ Y → ∃ ξ ∈ aleph1In V, Reads T G ξ x) ∧
    ∃ e ∈ V, Copy V Y R e

/-- All the stages at which the two generic filters will have to be synchronized. -/
structure Stages {M : CTM.{u}} (B : Book M) (R T : ZFSet.{u}) : Prop where
  good : ∀ α ∈ aleph2In M.carrier, B.Good α
  first : First B R
  later : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∅ ∈ α → ∀ G,
    ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      Book.FreeStage (M.extend _ hG).carrier (B.rel hα G) ∨
      (∃ e ∈ (M.extend _ hG).carrier,
        Hechler.IsCopy (M.extend _ hG).carrier (B.rel hα G) (aleph1In M.carrier) e) ∨
      QStage (M.extend _ hG).carrier T (genericSet (B.poset (B.index_lt hα)) G) (B.rel hα G)

end TopologyByExample.Forcing.FreeQSet
