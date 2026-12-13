/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness
public import TopologyByExample.Spaces.HewittCondensedLongPlank

/-!
# TBE-OP-5622: Hewitt's condensed connected long-plank corkscrew is not countably compact

Choosing one ordinary point per natural-numbered corkscrew index gives an infinite subset of
`HewittCondensedLongPlank.Space` all of whose subsets are closed by
`HewittCondensedLongPlank.isClosed_of_injOn_index`. Hence the space is not countably compact. This
is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5622

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5622: `HewittCondensedLongPlank.Space` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittCondensedLongPlankHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace HewittCondensedLongPlank.Space := h
  let p : ConnectedLongPlankCorkscrew.Plank := ConnectedLongPlankCorkscrew.finitePoint (⊥, 0)
  let f (n : ℕ) : HewittCondensedLongPlank.Space := ⟨⟨(n : ℝ), 0, p⟩⟩
  have hfinj : Function.Injective f := fun m n heq ↦ by
    have h1 := congrArg (fun x : HewittCondensedLongPlank.Space ↦ x.toPoint.index) heq
    dsimp only [f] at h1
    exact_mod_cast h1
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    refine HewittCondensedLongPlank.isClosed_of_injOn_index ?_
    intro x hx y hy hidx
    obtain ⟨m, rfl⟩ := hT hx
    obtain ⟨n, rfl⟩ := hT hy
    dsimp only [f] at hidx
    have hmn : m = n := by exact_mod_cast hidx
    rw [hmn]
  exact Set.infinite_range_of_injective hfinj hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5622
