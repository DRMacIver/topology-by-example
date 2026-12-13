/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5590: the orbits of `ℕ × Prop` under its homeomorphisms are not all open

We prove that `ℕ × Prop` (countably many disjoint copies of the Sierpiński space) does not have
open homeomorphism orbits. Every open set containing `(0, False)` contains `(0, True)`, so if
the orbit of `(0, False)` were open some homeomorphism `g` would send `(0, False)` to
`(0, True)`. The singleton of `(0, True)` is open, so its preimage under `g` is an open set
containing `(0, False)`, hence also `(0, True)`; then `g` takes the same value at these two
distinct points, which is impossible. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5590

open TopologyByExample TopologyByExample.OpenProblems
open Set


/-- TBE-OP-5590 fails: the homeomorphism orbit of `(0, False)` in `ℕ × Prop` is not open. -/
theorem disproved : ¬ FrontierMined.PartialMatchCountableSumSierpinskiHasOpenOrbits := by
  intro h
  have hspec : ((0 : ℕ), True) ⤳ ((0 : ℕ), False) :=
    Specializes.prod specializes_rfl (by rw [specializes_iff_nhds, nhds_false]; exact le_top)
  obtain ⟨g, hg⟩ := hspec.mem_open (h.out (0, False)) ⟨Homeomorph.refl _, rfl⟩
  have hU : IsOpen (g ⁻¹' {((0 : ℕ), True)}) := by
    have : IsOpen (({0} : Set ℕ) ×ˢ ({True} : Set Prop)) :=
      (isOpen_discrete _).prod isOpen_singleton_true
    rw [singleton_prod_singleton] at this
    exact this.preimage g.continuous
  have hmem : g ((0 : ℕ), True) = ((0 : ℕ), True) := hspec.mem_open hU hg
  have := g.injective (hmem.trans hg.symm)
  simp at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5590
