/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.Subgroup.Defs
public import TopologyByExample.Theorems.BlockData

/-!
# Countable subgroups compatible with a block system

A chain of countable subgroups captures all countable subsets. Its left cosets
either contain a block in full or meet it in at most one point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.Spaces.Incidence

/-- A well-ordered chain of countable subgroups compatible with the distinguished blocks. -/
public structure BlockChain {G : Type} [Group G] (D : BlockData G) (α : Type)
    [LinearOrder α] [WellFoundedLT α] where
  /-- Subgroups at each level. -/
  H : α → Subgroup G
  /-- Higher levels contain lower levels. -/
  mono : Monotone H
  /-- Each level is countable. -/
  count : ∀ a, (H a : Set G).Countable
  /-- Every countable set fits in a level. -/
  cover : ∀ A : Set G, A.Countable → ∃ a, A ⊆ (H a : Set G)
  /-- A coset meeting a block twice contains that entire block. -/
  trace : ∀ a (g : G) B, B ∈ D.blocks →
    (B ∩ {x | g⁻¹ * x ∈ H a}).Subsingleton ∨ B ⊆ {x | g⁻¹ * x ∈ H a}

end TopologyByExample.Spaces.Incidence
