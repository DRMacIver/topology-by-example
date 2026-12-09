/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable

/-!
# TBE-OP-2801: first-countable Hausdorff paratopological groups have nonconstant real functions

We disprove `ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals`
(Arhangel'skiĭ–Tkachenko, Open Problem 8.2.4), the existence of a nontrivial first-countable
Hausdorff paratopological group on which every continuous real function is constant. Such a group
is submetrizable (see `TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable`),
hence functionally Hausdorff, so two distinct points are separated by a continuous real function.
This is a result of T. Banakh and A. Ravsky (Proc. Amer. Math. Soc. 145 (2017), Corollary 6),
who show that every Hausdorff paratopological group is functionally Hausdorff; the
first-countable case suffices here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2801

open TopologyByExample.OpenProblems

open TopologyByExample.OpenProblems

/-- **TBE-OP-2801** fails: on a nontrivial first-countable Hausdorff paratopological group some
continuous real function is not constant. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals := by
  rintro ⟨G, _, _, _, hG, _, _, hconst⟩
  have := ParatopologicalSubmetrizable.submetrizableSpace hG
  obtain ⟨x, y, hxy⟩ := exists_pair_ne G
  obtain ⟨f, hf⟩ := (functionallyHausdorffSpace_iff_real (X := G)).1 inferInstance x y hxy
  exact hf (hconst f x y)

end TopologyByExample.OpenProblems.Solutions.TbeOp2801
