/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.PartitionTight.Join
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Forcings which preserve that positive trees meet a line

We define the property of a forcing which is preserved by countable support iterations and keeps a
family of closed sets covering: for a countable elementary submodel `N` and a line which is met by
all positive trees in `N`, each condition in `N` has an `N`-generic extension which forces that the
line is met by all positive trees in the generic extension of `N`. Moreover, a single tree given by
a positive table can be made to meet the line above a prescribed node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit

/-- The line is suitable for the submodel `N` of `V`: its indices belong to `Ω`, it is steep, lying
on it is arithmetical in `V`, each bound is less than the next mark, and its marks are increasing
and form the row of `B` whose index is the height of `N`. -/
structure IsLine (V : Set ZFSet.{u}) [TransitiveModel V] (C Ω B N : ZFSet.{u}) (ℓ : Line.{u}) :
    Prop where
  /-- The indices belong to `Ω`. -/
  idx : ∀ j, ℓ.idx j ∈ Ω
  /-- The line is steep. -/
  steep : ℓ.Steep C
  /-- Lying on the line is arithmetical. -/
  arith : Ar (reals V) fun p : ℕ × Node ↦ On C ℓ p.1 p.2
  /-- The marks are increasing. -/
  mono : StrictMono ℓ.num
  /-- Each bound is less than the next mark. -/
  bound : ∀ j, ℓ.bd j < ℓ.num (j + 1)
  /-- The marks form the row of `B` at the height of the submodel. -/
  marks : ∀ k : ℕ, ZFSet.pair (N ∩ aleph1In V) (zfNat k) ∈ B ↔ ∃ j, ℓ.num j = k

/-- The tree of all nodes which are paired in `T` with a condition in the generic set `G`. -/
def genTree (G : Set ZFSet.{u}) (T : ZFSet.{u}) : Set Node := {w | ∃ r ∈ G, ZFSet.pair r (nd w) ∈ T}

/-- The one-step preservation property of a forcing `Q` in the model `V`. The submodels considered
contain the parameter `X`. -/
def PreservesLines (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (C Ω B X : ZFSet.{u}) : Prop :=
  ∀ θ N ℓ, ArithModel V θ N → powersetIn V Q.P ∈ heredCardLtIn V θ → Q.P ∈ N → Q.le ∈ N →
    C ∈ N → Ω ∈ N → B ∈ N → X ∈ N → IsLine V C Ω B N ℓ → Fast C Ω ℓ (reals N) →
    ∀ p ∈ N, p ∈ Q.P → ∀ T ∈ N, ∀ w₀, PosTable C Ω Q.P Q.le T p w₀ →
      Meets C ℓ (treeAt Q.P Q.le T p) w₀ →
      ∃ y, Q.Le y p ∧ IsNGenericIn V Q N y ∧ ∀ G, IsGeneric Q G → y ∈ G →
        Fast C Ω ℓ (reals (genericSubmodel Q N G)) ∧ Meets C ℓ (genTree G T) w₀

end TopologyByExample.Forcing.PartitionTight
