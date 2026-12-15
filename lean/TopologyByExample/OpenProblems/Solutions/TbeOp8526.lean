/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.IrrationalWinding

/-!
# TBE-OP-8526

The irrational winding line is arc connected and homogeneous
but not locally arc connected.

The witness and lemmas are in `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.IrrationalWinding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8526

open TopologyByExample.IrrationalWinding in
/-- The winding map into the torus is injective, so the winding line is Hausdorff. -/
private instance : T2Space Wind := by
  refine T2Space.of_injective_continuous (f := F ∘ toR) ?_ continuous_F_toR
  intro s t h
  simp only [Function.comp, F, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h1)
  obtain ⟨m, hm⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h2)
  simp only [zsmul_eq_mul, mul_one] at hk hm
  by_contra hne
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hne (show toR s = toR t by simp at hk; linarith)
  exact (irrational_sqrt_two.mul_intCast hk0).ne_int m (by rw [hk]; rw [hm]; ring)

/-- `Curated100Frontier8526` holds: the irrational winding line is arc connected and homogeneous
but not locally arc connected. -/
theorem curated100Frontier8526 : OpenProblems.FrontierMined.Curated100Frontier8526 :=
  ⟨Wind, inferInstance, inferInstance, inferInstance, (fun hh ↦
      (not_locallyInjectivelyPathConnectedSpace)
      (@TopologyByExample.LocallyArcConnectedSpace.locallyInjectivelyPathConnectedSpace _ _ hh))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8526
