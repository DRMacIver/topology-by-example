/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Flips
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Labelling promises by finite changes of the branch

A positive label codes an old tower condition, a height and a finite change.
The height tells us which elementary submodels are large enough to fix
every name in the condition. We only permute the last component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel

/-- A numbering of the positive labels. The two directions are ground functions. -/
structure Numbers (V : Set ZFSet.{u}) [TransitiveModel V] (e r : ZFSet.{u}) : Prop where
  mem : e ∈ V
  read : r ∈ V
  enc : ∀ a ∈ aleph1In V, ∀ ξ ∈ aleph1In V, ∀ d ∈ finSubsetsIn V (aleph1In V),
    apply e (ZFSet.pair a (ZFSet.pair ξ d)) ∈ aleph1In V ∧
    apply e (ZFSet.pair a (ZFSet.pair ξ d)) ≠ ∅ ∧
    apply r (apply e (ZFSet.pair a (ZFSet.pair ξ d))) = ZFSet.pair a (ZFSet.pair ξ d)
  dec : ∀ i ∈ aleph1In V, i ≠ ∅ →
    ∃ a ∈ aleph1In V, ∃ ξ ∈ aleph1In V, ∃ d ∈ finSubsetsIn V (aleph1In V),
      apply e (ZFSet.pair a (ZFSet.pair ξ d)) = i

/-- The action on conditions is specified before we choose their order. -/
structure Shifts (V : Set ZFSet.{u}) [TransitiveModel V] (A C : ZFSet.{u})
    (u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop where
  mem : A ∈ V
  sets : C ∈ V
  sub : ∀ β ∈ aleph2In V, apply C β ⊆ aleph1In V
  point : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ p ∈ fsDomain V (aleph2In V),
    apply (apply A g) p ∈ fsDomain V (aleph2In V)
  support : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ p ∈ fsDomain V (aleph2In V),
    dom (apply (apply A g) p) = dom p
  value : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ p ∈ fsDomain V (aleph2In V), ∀ β ∈ dom p,
    apply (apply (apply A g) p) β = apply (u g β) (apply p β)
  func : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ β, ZFSet.IsFunc (aleph1In V) (aleph1In V) (u g β)
  top : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ β, apply (u g β) ∅ = ∅
  id : ∀ p ∈ fsDomain V (aleph2In V), apply (apply A ∅) p = p
  mul : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ h ∈ finSubsetsIn V (aleph1In V),
    ∀ p ∈ fsDomain V (aleph2In V),
    apply (apply A g) (apply (apply A h) p) = apply (apply A (Orbit.add g h)) p
  fixed : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ p ∈ fsDomain V (aleph2In V),
    (∀ δ ∈ g, apply (apply A {δ}) p = p) → apply (apply A g) p = p
  «prefix» : ∀ α ∈ aleph2In V, ∀ E ∈ V, E ⊆ fsDomain V α → IsCountableIn V E →
    ∃ ξ ∈ aleph1In V, ∀ δ ∈ apply C α, ξ ∈ δ → ∀ p ∈ E, apply (apply A {δ}) p = p

/-- At tower stages only changes outside the prescribed set, or below
the bound on the label, act on its last component. -/
@[expose] def Rotates (V : Set ZFSet.{u}) [TransitiveModel V] (T e C : ZFSet.{u})
    (u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ β ∈ T, ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ a ∈ aleph1In V,
    ∀ ξ ∈ aleph1In V, ∀ d ∈ finSubsetsIn V (aleph1In V),
      apply (u g β) (apply e (ZFSet.pair a (ZFSet.pair ξ d))) =
        apply e (ZFSet.pair a (ZFSet.pair ξ (Orbit.add d (g \ (apply C β \ insert ξ ξ)))))

end TopologyByExample.Forcing.OrbitTower
