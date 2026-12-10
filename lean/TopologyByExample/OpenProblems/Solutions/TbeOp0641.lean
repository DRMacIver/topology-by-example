/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0015
public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# Covering dimension under ambient t-equivalence

An ambient homeomorphism taking the continuous real functions on one space onto those on
another restricts to a homeomorphism for the pointwise topologies. Apply dimension invariance
for t-equivalent spaces in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0641

/-- Ambient t-equivalence of Tychonoff spaces preserves every cozero covering dimension bound. -/
theorem proved : TkachukCpVol4.ATEquivPreservesCoveringDim := by
  rintro X Y _ _ hX hY ⟨φ, hφ⟩ n
  let e : CpSpace X ≃ₜ CpSpace Y :=
    (φ.image {f : X → ℝ | Continuous f}).trans (Homeomorph.setCongr hφ)
  exact ⟨TbeOp0015.proved X Y n hX hY ⟨e⟩, TbeOp0015.proved Y X n hY hX ⟨e.symm⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0641
