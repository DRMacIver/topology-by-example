/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.CpLinear

/-!
# Linear homeomorphisms of function spaces: the catalogue forms

The mathematics is in `TopologyByExample.Theorems.CpLinear`. This file restates two of its results
with the catalogue's notions.

* `areUEquivalent_of_areLEquivalent`: `l`-equivalent spaces are `u`-equivalent.
* `pseudocompactSpace_of_areLEquivalent`: if `X` is pseudocompact and `l`-equivalent to `Y`, then
  `Y` is pseudocompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems TopologyByExample.CpLinear
open TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- `IsLinearCp` is the catalogue's `IsLinearCpMap`, written with `linAdd` and `linSmul`. -/
theorem isLinearCp_iff_isLinearCpMap {φ : CpSpace X → CpSpace Y} :
    IsLinearCp φ ↔ IsLinearCpMap φ :=
  Iff.rfl

/-- Linear homeomorphisms of function spaces are uniform homeomorphisms: `l`-equivalent spaces
are `u`-equivalent. -/
theorem areUEquivalent_of_areLEquivalent {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : AreLEquivalent X Y) : AreUEquivalent X Y := by
  obtain ⟨h, hl⟩ := h
  have hlin : IsLinearCp h.toEquiv := hl
  exact ⟨h.toEquiv, hlin.isPointwiseUniformContinuous h.continuous,
    hlin.symm.isPointwiseUniformContinuous h.symm.continuous⟩

/-- Pseudocompactness is preserved by linear homeomorphisms of function spaces: if `X` is
pseudocompact and `l`-equivalent to `Y`, then `Y` is pseudocompact. -/
theorem pseudocompactSpace_of_areLEquivalent {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] [PseudocompactSpace X] (h : AreLEquivalent X Y) :
    PseudocompactSpace Y :=
  pseudocompactSpace_of_lEquivalent h

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
