/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3876

/-!
# TBE-OP-4143: Locally finite spaces containing the Sierpiński space and consonance

We prove `Opit2Ch01To17.GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance`
(Georgiou–Iliadis–Mynard, *Open Problems in Topology II*, Ch. 3, Problem 8, locally finite case,
p. 16): if `Z` is a locally finite space containing a copy of the Sierpiński space and `Y` is
`Z`-consonant, then `Y` is consonant.

This follows directly from the general theorem
`TopologyByExample.OpenProblems.Solutions.TbeOp3876.isConsonantSpace_of_sierpinski_embedding`,
which requires only that `Z` contain a topological copy of the Sierpiński space.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4143

open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp3876

/-- **TBE-OP-4143** holds: if `Z` is a locally finite space containing a copy of the Sierpiński
space, then `Z`-consonance of `Y` implies consonance of `Y`. -/
theorem proved : Opit2Ch01To17.GeorgiouIliadisMynardLocallyFiniteSierpinskiConsonance := by
  intro Y Z _ _ _ ⟨e, he⟩ hZ
  exact isConsonantSpace_of_sierpinski_embedding e he hZ

end TopologyByExample.OpenProblems.Solutions.TbeOp4143
