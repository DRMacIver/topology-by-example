/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.Defs
public import Mathlib.Data.Set.Countable

/-!
# Translation invariant block systems

We separate recognition of the translation action from the topology used
to make the blocks intrinsic.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- An almost disjoint family of countably infinite sets on which
translations act and which admits no other permutations of the points. -/
public structure BlockData (G : Type) [Group G] where
  /-- The distinguished subsets of the group. -/
  blocks : Set (Set G)
  /-- At least one block is present. -/
  nonempty : blocks.Nonempty
  /-- Each block is infinite. -/
  inf : ∀ B ∈ blocks, B.Infinite
  /-- Each block is countable. -/
  count : ∀ B ∈ blocks, B.Countable
  /-- Two distinct blocks meet only finitely often. -/
  inter : ∀ B ∈ blocks, ∀ C ∈ blocks, B ≠ C → (B ∩ C).Finite
  /-- Left translations preserve the family. -/
  left : ∀ g : G, ∀ B ∈ blocks, (fun x ↦ g * x) '' B ∈ blocks
  /-- Every permutation preserving the family is a translation. -/
  rigid : ∀ e : Equiv.Perm G, (∀ B, B ∈ blocks ↔ e '' B ∈ blocks) → ∃ g, ∀ x, e x = g * x

end TopologyByExample.Spaces.Incidence
