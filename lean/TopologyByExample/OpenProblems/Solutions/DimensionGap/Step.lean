/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Alphabet
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Coding
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Iteration
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Sections
public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic

/-!
# Building one extension

The alphabet is chosen anew at each step so that it can handle families
indexed by the product of the current space with a fixed parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

open scoped PiCountable in
/-- The labeled space gives a lift for any one sequence of supports. -/
theorem exists_step (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] : LiftStep Z := by
  intro X t m U ho hd
  obtain ⟨s, rfl⟩ := Supports.of_open U ho hd
  obtain ⟨C, _, B, hm, hz, hc, ha⟩ := exists_alphabet_embedding (X × Z)
  let := metrizableSpaceMetric C
  have : MetrizableSpace (Supports.Ambient X C) := by infer_instance
  refine ⟨s.model B, inferInstance, inferInstance, s.base B, s.continuous_base B,
    s.relative B, s.cut B, fun _ h ↦ ?_, s.codedCover B hc⟩
  let e := (Homeomorph.Set.prod (s.model B) (univ : Set Z)).trans
    ((Homeomorph.refl _).prodCongr (Homeomorph.Set.univ Z))
  exact coveringDimLe_of_sections (p := fun u : Supports.Ambient X C × Z ↦ (u.1.1, u.2))
    (continuous_fst.fst.prodMk continuous_snd) (s.sections B ha)
    (Solutions.TbeOp1242.coveringDimLe_of_homeomorph e.symm h)

end TopologyByExample.OpenProblems.DimensionGap
