/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Hereditary
public import TopologyByExample.Theorems.WeaklyUniformL.Separation

/-!
# An L-space with a weakly uniform base

Functional diamond on the first uncountable ordinal gives a regular
hereditarily Lindelöf space in which every countable set misses a column
and each pair of distinct points belongs to only finitely many columns.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof
open TopologicalSpace

/-- Existence under functional diamond. The space has cardinality ℵ₁. -/
theorem exists_space (h : DiamondOn (Set.univ : Set Stage)) :
    ∃ _ : TopologicalSpace Stage, RegularSpace Stage ∧ T1Space Stage ∧
      HereditarilyLindelofSpace Stage ∧ ¬SeparableSpace Stage ∧
      ∃ B : Set (Set Stage), IsTopologicalBasis B ∧
        ∀ x y : Stage, x ≠ y → {S ∈ B | x ∈ S ∧ y ∈ S}.Finite := by
  obtain ⟨u⟩ := rules h
  exact ⟨u.space, u.regular, u.t1, u.hereditary, u.nonseparable, range u.U, u.basis, u.uniform⟩

end TopologyByExample.WeaklyUniformL
