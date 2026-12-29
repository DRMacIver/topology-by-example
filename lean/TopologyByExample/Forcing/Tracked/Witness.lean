/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable

/-!
# A clopen basis for a countably compact noncompact space

We use the traces of a clopen basis on a subspace `X`. A point omitted from `X`
has every basic neighbourhood meeting it. Countably many basic sets cover the
complement of each closure in `X` without meeting that closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- A basis of clopen sets on `K`, written in terms of incidence alone. -/
def ClopenBasis (K B : ZFSet.{u}) : Prop :=
  (∀ x ∈ K, ∃ b ∈ B, x ∈ b) ∧
  (∀ b ∈ B, ∀ c ∈ B, ∀ x ∈ b, x ∈ c → ∃ d ∈ B, x ∈ d ∧ d ⊆ b ∩ c) ∧
  ∀ b ∈ B, ∀ x ∈ K, x ∉ b → ∃ c ∈ B, x ∈ c ∧ ∀ y ∈ c, y ∉ b

/-- The point `p` is in the closure of `X` and has a neighbourhood avoiding each point in `X`. -/
def OmittedPoint (X B p : ZFSet.{u}) : Prop :=
  (∀ b ∈ B, p ∈ b → ∃ x ∈ X, x ∈ b) ∧ ∀ x ∈ X, ∃ b ∈ B, p ∈ b ∧ x ∉ b

/-- Every sequence of points in `X` has a cluster point in `X`. -/
def Clusters (V : Set ZFSet.{u}) (X B : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega X f → ∃ x ∈ X,
    ∀ b ∈ B, x ∈ b → ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b

/-- The complement of each closure in `X` is a countable union of basic sets, relative to `X`. -/
def CountableComplements (V : Set ZFSet.{u}) (X B : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ X → ∃ C ∈ V, C ⊆ B ∧ IsCountableIn V C ∧
    ∀ x ∈ X, ¬ (∀ b ∈ B, x ∈ b → ∃ y ∈ D, y ∈ b) ↔ ∃ b ∈ C, x ∈ b

/-- There is a countably compact subspace with the stated closure property and an omitted point. -/
def NoncompactIn (V : Set ZFSet.{u}) : Prop :=
  ∃ K ∈ V, ∃ X ∈ V, ∃ B ∈ V, X ⊆ K ∧ ClopenBasis K B ∧
    (∃ p ∈ K, OmittedPoint X B p) ∧ Clusters V X B ∧ CountableComplements V X B

end TopologyByExample.Forcing.Tracked
