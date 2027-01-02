/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn

/-!
# Nonmeagre families of subsets of the integers in a transitive model

A family of subsets of the natural numbers is nonmeagre in Cantor space
if it meets every intersection of a sequence of dense open sets. The
quantifiers over sets and sequences are relative to the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel

/-- Agreement of characteristic functions on the first `m` entries. -/
def Agrees (m X Y : ZFSet.{u}) : Prop := ∀ i ∈ m, (i ∈ X ↔ i ∈ Y)

/-- The section of a table at `n` is dense open among the reals `R`. -/
def DenseOpen (R D n : ZFSet.{u}) : Prop :=
  (∀ X ∈ R, ∀ m ∈ ZFSet.omega, ∃ Y ∈ R, Agrees m X Y ∧ ZFSet.pair n Y ∈ D) ∧
    ∀ X ∈ R, ZFSet.pair n X ∈ D →
      ∃ m ∈ ZFSet.omega, ∀ Y ∈ R, Agrees m X Y → ZFSet.pair n Y ∈ D

/-- The family `I` meets every countable intersection of dense open sets. -/
def NonmeagreIn (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, (∀ n ∈ ZFSet.omega, DenseOpen (powersetIn V ZFSet.omega) D n) →
    ∃ X ∈ I, ∀ n ∈ ZFSet.omega, ZFSet.pair n X ∈ D

/-- Every nonmeagre family of reals has a hitting subfamily of size at most `ℵ₁`. -/
def SmallIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ I ∈ V, I ⊆ powersetIn V ZFSet.omega → NonmeagreIn V I →
    ∃ K ∈ V, K ⊆ I ∧ HasInjectionIn V K (aleph1In V) ∧ HittingIn V K

end TopologyByExample.Forcing.Nonmeagre
