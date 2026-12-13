/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Comparison
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Step
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Strata

/-!
# Metrizable spaces with ind = 0 and dim = Ind = n

Start from the unit cube. Each coordinate supplies two sequences of open
sets with relatively clopen cuts separating points. Lift one sequence at
a time, making these cuts locally clopen. The resulting space has a clopen
basis. The lift preserves both the covering dimension lower bound and a
cover by `n + 1` subspaces embeddable in powers of discrete spaces. The
latter gives the matching upper bound for large inductive dimension.

The use of labels with two topologies and of sections in neighborhoods
was inspired by John Kulesza, *On metrizable spaces in dimension theory*,
RIMS Kôkyûroku 1188 (2001), 62–68, §1. Here later supports avoid earlier
frontiers within each sequence. This permits a recursive choice of labels
from a large sequence space by diagonalization, without assuming S(c).

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- For each positive integer `n` a single metrizable space with a clopen
basis has both covering and large inductive dimension exactly `n`. -/
theorem exists_gap (n : ℕ) (hn : 0 < n) :
    ∃ (X : Type) (_ : TopologicalSpace X), MetrizableSpace X ∧
      SmallInductiveDimLe 0 X ∧ CoveringDimLe n X ∧ ¬ CoveringDimLe (n - 1) X ∧
      LargeInductiveDimLe n X ∧ ¬ LargeInductiveDimLe (n - 1) X := by
  obtain ⟨X, _, hm, h0, hcov, hl⟩ := exists_cube_lift (exists_step Unit) n
  have hi : LargeInductiveDimLe n X := hcov.ind_le
  have hd : ¬ CoveringDimLe (n - 1) X := by
    intro h
    apply cube_not_le (n - 1)
    rw [Nat.sub_add_cancel hn]
    exact Solutions.TbeOp1242.coveringDimLe_of_homeomorph (Homeomorph.prodUnique _ Unit)
      (hl _ (Solutions.TbeOp1242.coveringDimLe_of_homeomorph
        (Homeomorph.prodUnique X Unit).symm h))
  exact ⟨X, _, hm, h0, coveringDimLe_of_largeInductiveDimLe hi, hd, hi,
    fun h ↦ hd (coveringDimLe_of_largeInductiveDimLe h)⟩

/-- TBE-OP-0030. Take the lift of the square. -/
theorem proved_0030 : ContinuaAndDimension.MetricSpaceDimMinusIndGtOne := by
  obtain ⟨X, t, hm, h0, -, hd, -⟩ := exists_gap 2 (by decide)
  exact ⟨X, t, hm, 0, h0, hd⟩

/-- TBE-OP-0084. The same construction gives every prescribed finite gap. -/
theorem proved_0084 : ContinuaAndDimension.MetricSpaceIndZeroLargeIndN := by
  intro n hn
  obtain ⟨X, t, hm, h0, -, -, hi, hl⟩ := exists_gap n (by omega)
  exact ⟨X, t, hm, h0, hi, hl⟩

end TopologyByExample.OpenProblems.DimensionGap
