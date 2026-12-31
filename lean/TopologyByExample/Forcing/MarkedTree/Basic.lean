/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms

/-!
# Ladders marked by injections

An injection from a countable ordinal into the natural numbers marks a position whenever
all smaller values in the range occur earlier. We ask for a club on which the first
ancestors past the marks eventually precede the next club point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

/-- Labels for all countable ordinals up to `κ`. -/
def Labels (κ T : ZFSet.{u}) : Prop :=
  IsFunction T ∧ dom T = κ ∧ ∀ e ∈ κ, IsInjection e ZFSet.omega (apply T e)

/-- Proper extension in the tree of labels. -/
def Below (T a e : ZFSet.{u}) : Prop :=
  a ∈ e ∧ apply T a ⊆ apply T e

/-- A record position for the partial inverse of a label. -/
def Mark (T e i n : ZFSet.{u}) : Prop :=
  ZFSet.pair i n ∈ apply T e ∧ ∀ j ∈ e, ∀ m ∈ n, ZFSet.pair j m ∈ apply T e → j ∈ i

/-- Each sufficiently late mark is followed by an ancestor from `A`
before any intervening club point. -/
def Covers (T A D : ZFSet.{u}) : Prop :=
  ∀ e ∈ A, IsLimitOrdinal e → e ∈ D → ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, n ∉ k →
    ∀ i ∈ e, Mark T e i n → ∃ a ∈ A, IsLimitOrdinal a ∧ Below T a e ∧ i ∈ a ∧
      ∀ d ∈ D, i ∈ d → a ∈ d

end TopologyByExample.Forcing.MarkedTree

namespace TopologyByExample.Forcing

/-- A marked tree of injections with the club covering property for every subset of `ω₁`. -/
def MarkedTreeIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ T ∈ V, MarkedTree.Labels (aleph1In V) T ∧
    ∀ A ∈ V, A ⊆ aleph1In V → ∃ D ∈ V, IsClubIn V D ∧ MarkedTree.Covers T A D

end TopologyByExample.Forcing
