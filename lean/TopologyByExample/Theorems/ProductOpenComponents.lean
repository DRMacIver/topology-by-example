/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Open connected components in a product

With both factors nonempty, openness of connected components can be tested
on a horizontal and a vertical slice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.LocalHomotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of two nonempty spaces has open components if and only if each factor does. -/
theorem openComponents_prod_iff [Nonempty X] [Nonempty Y] :
    OpenComponents (X × Y) ↔ OpenComponents X ∧ OpenComponents Y := by
  simp only [components_iff]
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨y⟩ := ‹Nonempty Y›
    constructor
    · intro a
      have hp := (h (a, y)).preimage (continuous_id.prodMk (continuous_const (y := y)))
      rw [connectedComponent_prod] at hp
      refine isOpen_iff_forall_mem_open.mpr fun t ht ↦
        ⟨_, ?_, hp, ht, mem_connectedComponent⟩
      exact fun _ hz ↦ hz.1
    · intro b
      have hp := (h (x, b)).preimage ((continuous_const (y := x)).prodMk continuous_id)
      rw [connectedComponent_prod] at hp
      refine isOpen_iff_forall_mem_open.mpr fun t ht ↦
        ⟨_, ?_, hp, mem_connectedComponent, ht⟩
      exact fun _ hz ↦ hz.2
  · rintro ⟨hx, hy⟩ ⟨x, y⟩
    rw [connectedComponent_prod]
    exact (hx x).prod (hy y)

end TopologyByExample.LocalHomotopy
