/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
public import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Compact-open inversion on the CDH scale space

The space is closed under finite changes of the coordinates of a sequence of natural numbers.
A neighbourhood fixes only an initial segment, whereas a compact set bounds each coordinate.
Changing one later coordinate gives the required escape from any compact test.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5975

open HomeoGroups TbeOp1778

/-- TBE-OP-5975. Compact-open inversion fails on this non-Polish CDH metric space. -/
public theorem disproved :
    ¬ CompactOpenQuestions.CompactOpenGroupFitzpatrickZhouCdhNonPolishMetric := by
  have := uncountable_carrier
  let a := Classical.arbitrary Carrier
  have : ZeroDimensionalSpace Carrier := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit a
  intro z _ K V hK hV hz
  obtain ⟨n, hn⟩ := exists_window hV hz
  have hc : Continuous (fun b : Carrier ↦ b.val n) :=
    (continuous_apply n).comp continuous_subtypeVal
  obtain ⟨m, hm⟩ := (hK.image hc).finite_of_discrete.bddAbove
  let f (i : ℕ) := if i = n then m + 1 else z.val i
  have he : f =ᶠ[atTop] z.val := by
    filter_upwards [eventually_gt_atTop n] with i hi
    simp [f, hi.ne']
  let b : Carrier := ⟨f, mem_carrier_of_eventuallyEq z.property he⟩
  refine ⟨b, hn (fun i hi ↦ by simp [b, f, hi.ne]), ?_, move a b, move_self a b⟩
  intro hb
  have hle : b.val n ≤ m := hm (mem_image_of_mem _ hb)
  simp [b, f] at hle

end TopologyByExample.OpenProblems.Solutions.TbeOp5975
