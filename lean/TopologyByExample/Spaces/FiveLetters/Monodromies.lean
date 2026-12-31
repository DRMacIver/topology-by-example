/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Letters
public import TopologyByExample.Spaces.Octagon.Complementary

/-!
# The six core permutations

Their powers prescribed by the winding numbers are all trivial. The
twists across the two sets of annuli agree up to a single change of
labels on the second theta graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv

namespace TopologyByExample.FiveLetters

open CWOctagon

/-- Monodromy once around each core. -/
def corePerm (b : Bool) : Fin 3 → Perm Letter :=
  if b then ![flip, 1, cycle] else ![1, flip, spin]

theorem power_trivial (b : Bool) (i : Fin 3) : corePerm b i ^ mult b i = 1 := by
  apply Equiv.ext
  revert b i
  decide +kernel

/-- Change of sheets across a lifted annulus on page b. -/
def switch (b : Bool) (i : Fin 3) : Perm Letter := corePerm b i ^ twist i

/-- The permutation relating the two labellings on the second graph. -/
def align (b : Bool) : Perm Letter := if b then flip else 1

theorem switch_eq (b : Bool) (i : Fin 3) :
    switch b i = align b * switch false i := by
  apply Equiv.ext
  revert b i
  decide +kernel

end TopologyByExample.FiveLetters
