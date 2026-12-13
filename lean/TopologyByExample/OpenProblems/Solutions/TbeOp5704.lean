/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-!
# Local homeomorphisms in upper-set topologies

A neighbourhood of a point inside its principal upper set must contain that entire upper
set. A homeomorphism supported there fixes its least point. Strong local homogeneity
therefore forces every comparable pair to coincide, whereas two rational open intervals
can be strictly nested.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5704

/-- In the upper-set topology of a partial order, strong local homogeneity forces
all comparable pairs to coincide. -/
theorem eq_of_le_of_stronglyLocallyHomogeneous {X : Type*} [PartialOrder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] [StronglyLocallyHomogeneousSpace X] {x y : X}
    (hxy : x ≤ y) : x = y := by
  have hopen : IsOpen (Ici x) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
  obtain ⟨U, hU, hx, hsub, move⟩ := StronglyLocallyHomogeneousSpace.out x (Ici x) hopen le_rfl
  have hupp := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU
  obtain ⟨e, he, fix⟩ := move x hx y (hupp hxy hx)
  have hinv : e.symm x ∈ U := by
    by_contra h
    have eqx := fix (e.symm x) h
    rw [e.apply_symm_apply] at eqx
    exact h (eqx ▸ hx)
  have hs : x ≤ e.symm x := hsub hinv
  have hm := (Topology.IsUpperSet.specializes_iff_le.mpr hs).map e.continuous
  exact le_antisymm hxy (by simpa [he] using Topology.IsUpperSet.specializes_iff_le.mp hm)

open Spaces.RationalIntervalsUpperSetSpace in
/-- The upper-set space of rational open intervals is not strongly locally homogeneous. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchRationalIntervalsUpperSetSpaceHasStronglyLocallyHomogeneous := by
  intro h
  let _ : StronglyLocallyHomogeneousSpace Interval := h
  let x : Interval := ⟨0, 1, by norm_num⟩
  let y : Interval := ⟨0, 2, by norm_num⟩
  have eqxy := eq_of_le_of_stronglyLocallyHomogeneous (x := x) (y := y)
    (show (0 : ℚ) ≤ 0 ∧ (1 : ℚ) ≤ 2 by norm_num)
  have hr := congrArg Interval.r eqxy
  norm_num [x, y] at hr

end TopologyByExample.OpenProblems.Solutions.TbeOp5704
