/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Topology.Separation.Basic

/-!
# A decreasing family of closed sets controlling closures at a point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

/-- The first uncountable ordinal used in the diamond construction. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- A decreasing family of closed sets through `p`, refining every neighbourhood.
Each set still contains another point. If a set accumulates at `p` then its
closure contains a whole member of the family. -/
structure Captures {X : Type*} [TopologicalSpace X] (p : X) (E : Stage → Set X) : Prop where
  /-- Each member is closed. -/
  closed : ∀ i, IsClosed (E i)
  /-- The sets decrease with the index. -/
  decreasing : Antitone E
  /-- The sets pass through the distinguished point. -/
  mem : ∀ i, p ∈ E i
  /-- They do not shrink to a singleton at any stage. -/
  other : ∀ i, ∃ y ∈ E i, y ≠ p
  /-- Every open neighbourhood contains one of the sets. -/
  inside : ∀ U : Set X, IsOpen U → p ∈ U → ∃ i, E i ⊆ U
  /-- Every closure at the distinguished point contains one of the sets. -/
  capture : ∀ A : Set X, p ∈ closure A → p ∉ A → ∃ i, E i ⊆ closure A

end TopologyByExample.Independence
