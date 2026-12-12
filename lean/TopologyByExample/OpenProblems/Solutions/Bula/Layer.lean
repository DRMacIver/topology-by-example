/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.LocallyFinite
public import Mathlib.Data.Finset.Basic

/-!
# Finite compatibility of split neighborhoods

Within a single layer, each point of the base indexes a member of a locally finite
open cover and two open subsets of the domain whose closures are disjoint.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set
namespace TopologyByExample.OpenProblems.Solutions.Bula

/-- A locally finite cover equipped with separated open sets over each member. -/
structure Layer (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- A member of the open cover indexed by a point of the base. -/
  base : Y → Set Y
  /-- One of the two open sets associated to a cover member. -/
  side : Y → Bool → Set X
  /-- The base sets are open. -/
  base_open : ∀ t, IsOpen (base t)
  /-- The base sets cover the range space. -/
  cover : ⋃ t, base t = univ
  /-- Each point has a neighborhood meeting only finitely many cover members. -/
  loc : LocallyFinite base
  /-- The sets on either side of the split are open. -/
  side_open : ∀ t c, IsOpen (side t c)
  /-- The closures of the two sides are disjoint. -/
  apart : ∀ t, Disjoint (closure (side t false)) (closure (side t true))

/-- In a fiber meeting finitely many closed cover members on distinct levels below
`n`, the corresponding open sets on each side have a common point of that fiber. -/
def Good {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (L : ℕ → Layer X Y) (n : ℕ) : Prop :=
  ∀ T : Finset (ℕ × Y), (∀ p ∈ T, p.1 < n) → Set.InjOn Prod.fst (↑T : Set (ℕ × Y)) →
    ∀ y : Y, (∀ p ∈ T, y ∈ closure ((L p.1).base p.2)) →
      ∀ c : Bool, ∃ x : X, f x = y ∧ ∀ p ∈ T, x ∈ (L p.1).side p.2 c

end TopologyByExample.OpenProblems.Solutions.Bula
