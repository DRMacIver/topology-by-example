/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Solutions.TbeOp0906.Family

/-!
# TBE-OP-0906: a locally compact space with a weak selection need not be weakly orderable

We disprove `LocallyCompactWeakSelectionWeaklyOrderable`, following M. Hrušák and
I. Martínez-Ruiz, *Selections and weak orderability*, Fund. Math. 203 (2009), Theorem 2.7. The
counterexample is the Ψ-space `PsiSpace family` of an almost disjoint family on `ℕ` built from
the branches of the binary tree (see `TbeOp0906.Family`). It is locally compact and Hausdorff
(as is every Ψ-space of an almost disjoint family); a tournament on `ℕ` built from the random
tournament extends to a continuous weak selection on it (`TbeOp0906.Selection`); and the family
was chosen so that each linear order on the space is defeated by two of its members
(`TbeOp0906.Universal`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems

/-- The counterexample space is Hausdorff. -/
theorem t2Space_counterexample : T2Space (TopologyByExample.PsiSpace family) :=
  TopologyByExample.PsiSpace.t2Space family_pairwise

/-- The counterexample space is locally compact. -/
theorem locallyCompactSpace_counterexample :
    LocallyCompactSpace (TopologyByExample.PsiSpace family) :=
  let _ := t2Space_counterexample
  inferInstance

/-- The counterexample space admits a continuous weak selection. -/
theorem hasWeakSelection_counterexample : HasWeakSelection (TopologyByExample.PsiSpace family) :=
  PsiSpace.hasWeakSelection_of_aligned isTournament_tt family_infinite family_pairwise family_dom
    family_aligned

/-- The counterexample space is not weakly orderable. -/
theorem not_isWeaklyOrderable_counterexample :
    ¬ IsWeaklyOrderable (TopologyByExample.PsiSpace family) :=
  PsiSpace.not_isWeaklyOrderable family_infinite family_defeats

/-- **TBE-OP-0906** fails: there is a locally compact Hausdorff space with a continuous weak
selection that is not weakly orderable. -/
theorem disproved : ¬ ContinuaAndDimension.LocallyCompactWeakSelectionWeaklyOrderable := by
  intro h
  exact not_isWeaklyOrderable_counterexample (@h _ _ locallyCompactSpace_counterexample
    t2Space_counterexample hasWeakSelection_counterexample)

end TopologyByExample.OpenProblems.Solutions.TbeOp0906
