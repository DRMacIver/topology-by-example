/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Atoms
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayNames
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyRead
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Decoding promises from countable tables

A table for one compact set names an enumeration of its points by their
graphs. A ground code for the product is a finite collection of labeled
entries using these tables. A malformed or illegal code denotes the
empty condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

/-- The relation maps one set onto another. -/
def Match (R : ZFSet.{u} → ZFSet.{u} → Prop) (s t : ZFSet.{u}) : Prop :=
  (∀ x ∈ s, ∃ y ∈ t, R x y) ∧ ∀ y ∈ t, ∃ x ∈ s, R x y

/-- A single bit of the n-th graph is present. -/
def Has (g t n z : ZFSet.{u}) : Prop :=
  ∃ p ∈ g, ZFSet.pair p (ZFSet.pair n z) ∈ t

/-- The n-th graph. -/
def Graph (g t n x : ZFSet.{u}) : Prop :=
  x ⊆ ZFSet.prod ZFSet.omega (zfNat 2) ∧
    ∀ z ∈ ZFSet.prod ZFSet.omega (zfNat 2), z ∈ x ↔ Has g t n z

/-- The set of all nonempty graphs of the table. -/
def Names (g t K : ZFSet.{u}) : Prop :=
  ∅ ∉ t ∧ (∀ n ∈ ZFSet.omega, ∀ z ∈ ZFSet.prod ZFSet.omega (zfNat 2),
    Has g t n z → ∃ x ∈ K, Graph g t n x) ∧
  ∀ x ∈ K, x ≠ ∅ ∧ ∃ n ∈ ZFSet.omega, Graph g t n x

/-- A demand to protect one compact set at one position. -/
def Leaf (V : Set ZFSet.{u}) (g u v : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, ∃ t ∈ V, ∃ K ∈ V,
    u = ZFSet.pair i t ∧ v = ZFSet.pair i K ∧ Names g t K

/-- A factor condition, leaving the list of cylinders unchanged. -/
def Slot (V : Set ZFSet.{u}) (g u v : ZFSet.{u}) : Prop :=
  ∃ a ∈ V, ∃ E ∈ V, ∃ F ∈ V, u = ZFSet.pair a E ∧ v = ZFSet.pair a F ∧
    Match (Leaf V g) E F

/-- An entry with its marked label. -/
def Item (V : Set ZFSet.{u}) (d L g u v : ZFSet.{u}) : Prop :=
  ∃ i ∈ L, ∃ x ∈ V, ∃ y ∈ V, u = ZFSet.pair (label d i) x ∧ v = ZFSet.pair i y ∧
    Slot V g x y

/-- The code is realized by a product condition. -/
def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (d L g T w p : ZFSet.{u}) : Prop :=
  Match (Item V d L g) w p ∧ Factor.Legal V L T p

/-- The total interpretation. -/
def Value (V : Set ZFSet.{u}) [TransitiveModel V] (d L g T w p : ZFSet.{u}) : Prop :=
  Valid V d L g T w p ∨ p = ∅ ∧ ¬ ∃ q ∈ V, Valid V d L g T w q

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
