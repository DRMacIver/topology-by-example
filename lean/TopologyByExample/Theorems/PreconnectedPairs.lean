/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Inseparable

/-!
# Preconnected pairs

Two points form a preconnected set precisely when they are comparable in the
specialization preorder. The singleton closures give a closed cover of the pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {x y : X}

/-- The two singleton closures cover the pair, and one contains the whole pair
exactly when the pair is preconnected. -/
theorem isPreconnected_pair_iff_mem_closure :
    IsPreconnected ({x, y} : Set X) ↔ y ∈ closure ({x} : Set X) ∨ x ∈ closure ({y} : Set X) := by
  have hx := subset_closure (mem_singleton x)
  have hy := subset_closure (mem_singleton y)
  constructor
  · intro h
    obtain ⟨z, hz, hzx, hzy⟩ := isPreconnected_closed_iff.mp h (closure {x}) (closure {y})
      isClosed_closure isClosed_closure
      (insert_subset (Or.inl hx) (singleton_subset_iff.mpr (Or.inr hy)))
      ⟨x, mem_insert _ _, hx⟩ ⟨y, mem_insert_of_mem _ rfl, hy⟩
    rcases hz with rfl | rfl
    · exact Or.inr hzy
    · exact Or.inl hzx
  · rintro (h | h)
    · exact isPreconnected_singleton.subset_closure (singleton_subset_iff.mpr (mem_insert _ _))
        (insert_subset hx (singleton_subset_iff.mpr h))
    · exact isPreconnected_singleton.subset_closure
        (singleton_subset_iff.mpr (mem_insert_of_mem _ rfl))
        (insert_subset h (singleton_subset_iff.mpr hy))

/-- Two points form a preconnected set exactly when one specializes to the other. -/
theorem isPreconnected_pair_iff :
    IsPreconnected ({x, y} : Set X) ↔ x ⤳ y ∨ y ⤳ x := by
  rw [isPreconnected_pair_iff_mem_closure, specializes_iff_mem_closure, specializes_iff_mem_closure]

end TopologyByExample
