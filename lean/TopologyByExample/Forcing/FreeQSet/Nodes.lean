/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite approximations to a list of promises

The node is a tuple of binary strings, with a fixed list of labels. Each stem to
be blocked must have a potential witness. A witness need only be correct once
the approximation is long enough to test it. A move increases every length and
excludes the reals with codes below the old lengths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I l a D Z e b c : ZFSet.{u}}

/-- The two requirements on a finite tuple of prefixes. -/
def Fits (I l a D b : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc I rndBinSeqs b ∧
  (∀ i ∈ I, ∀ s ∈ rndBinSeqs, ZFSet.pair (apply l i) s ∈ a → ¬ s ⊆ apply b i) ∧
  ∀ d ∈ D, ∃ i ∈ I, ∃ s ∈ rndBinSeqs, ZFSet.pair (apply l i) s ∈ d ∧
    (dom s ⊆ dom (apply b i) → s ⊆ apply b i)

/-- A move in a single row. -/
def Longer (Z e s t : ZFSet.{u}) : Prop :=
  s ⊆ t ∧ dom s ∈ dom t ∧ ∀ z ∈ Z, ZFSet.IsFunc ZFSet.omega (zfNat 2) z →
    apply e z ∈ dom s → ¬ t ⊆ z

/-- A simultaneous move in all rows, staying within the allowed nodes. -/
def Move (I l a D Z e b c : ZFSet.{u}) : Prop :=
  Fits I l a D b ∧ Fits I l a D c ∧ ∀ i ∈ I, Longer Z e (apply b i) (apply c i)

/-- The same move predicate works in any transitive model with the parameters. -/
theorem definable_move (hi : I ∈ V) (hl : l ∈ V) (ha : a ∈ V) (hd : D ∈ V)
    (hz : Z ∈ V) (he : e ∈ V) : Definable2 V (Move I l a D Z e) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hf : Definable1 V (Fits I l a D) := by
    unfold Fits
    zfdef
  have hm : Definable2 V (Longer Z e) := by
    unfold Longer
    zfdef
  unfold Move
  zfdef [hf, hm]

end TopologyByExample.Forcing.FreeQSet
