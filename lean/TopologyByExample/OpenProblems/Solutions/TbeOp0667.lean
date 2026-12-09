/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.Wallace.FullTopologyMain
public import TopologyByExample.OpenProblems.Solutions.TbeOp0667.NoOmegaBounded

/-!
# A countably compact abelian group with no `ω`-bounded group topology, in ZFC

Problem TBE-OP-0667 (Comfort's chapter of *Open Problems in Topology II*, Question 2.4) asks for
an abelian group that admits a Hausdorff countably compact group topology but no Hausdorff
`ω`-bounded group topology (one in which every countable set has compact closure), in ZFC.

The witness is the free abelian group of rank continuum. That it admits a Hausdorff countably
compact group topology is the main theorem of J. T. Fraga and V. de O. Rodrigues (arXiv:2608.17317,
an unrefereed preprint), whose Lean companion is ported in
`TopologyByExample.OpenProblems.Solutions.Wallace.*`; their paper does not mention Comfort's
question. That it admits no `ω`-bounded Hausdorff group topology is
`finsupp_int_not_isOmegaBounded`, from
`TopologyByExample.OpenProblems.Solutions.TbeOp0667.NoOmegaBounded`: an elementary argument
written by the agents that may well be known and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0667

/-- A group topology on `Multiplicative B` is an additive group topology on `B`. -/
lemma isTopologicalAddGroup_of_multiplicative {B : Type*} [AddGroup B]
    (t : TopologicalSpace (Multiplicative B)) (h : @IsTopologicalGroup (Multiplicative B) t _) :
    @IsTopologicalAddGroup B t _ :=
  letI : TopologicalSpace B := t
  { continuous_add := h.continuous_mul
    continuous_neg := h.continuous_inv }

/-- An additive group topology on `B` is a group topology on `Multiplicative B`. -/
lemma isTopologicalGroup_multiplicative {B : Type*} [AddGroup B] (t : TopologicalSpace B)
    (h : @IsTopologicalAddGroup B t _) : @IsTopologicalGroup (Multiplicative B) t _ :=
  letI : TopologicalSpace (Multiplicative B) := t
  { continuous_mul := h.continuous_add
    continuous_inv := h.continuous_neg }

open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess in
/-- **TBE-OP-0667.** The free abelian group of rank continuum, written multiplicatively, admits
a Hausdorff countably compact group topology (Fraga–Rodrigues) but no Hausdorff `ω`-bounded
group topology. -/
theorem proved : Opit2Ch38To55.ComfortCountablyCompactNotOmegaBoundedAbelianZFC := by
  obtain ⟨t, -, -, -, htg, ht2, hcc, -, -⟩ := continuumFreeAbelianGroup_mainTheorem_explicit
  refine ⟨Multiplicative ContinuumFreeGroup, inferInstance,
    ⟨t, isTopologicalGroup_multiplicative t htg, ht2, hcc⟩, ?_⟩
  rintro ⟨t', htg', ht2', hω⟩
  exact @finsupp_int_not_isOmegaBounded ContinuumIndex continuumIndex_infinite.nonempty.some t'
    (isTopologicalAddGroup_of_multiplicative t' htg') ht2' hω

end TopologyByExample.OpenProblems.Solutions.TbeOp0667
