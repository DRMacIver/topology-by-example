/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.OpenProblems.Resolved.ScheepersWqn
import TopologyByExample.Theorems.LastPositions.ClopenRefinement
import TopologyByExample.Theorems.LastPositions.Covers
import TopologyByExample.Theorems.LastPositions.Tower

/-!
# The negative CH half of Scheepers's conjecture

Yinhe Peng, *Scheepers’ conjecture and the Scheepers diagram*, Transactions
of the American Mathematical Society 376 (2023), 1199–1229,
doi:10.1090/tran/8787, proved this negative result under CH. The abstract
was checked for the result. Here we use a construction with finite patterns
of last true positions and the clopen-cover equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved

open LastPositions

private theorem strong (X : Set LastPositions.C) : StronglyZeroDimensional X := by
  intro n f hf
  obtain ⟨V, hv, hu⟩ := cantor_clopen_refinement
    (fun i ↦ {x | f i x ≠ 0}) (fun i ↦ isOpen_ne_fun (f i).continuous continuous_const) hf
  exact ⟨n, V, fun i ↦ ⟨(hv i).1, i, (hv i).2⟩, hu⟩

/-- Under CH the clopen and open γ-selection principles differ, so the
function-space equivalence of TBE-OP-0577 fails. -/
public theorem not_op0577_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬SelectionAndReals.S1Gamma0Gamma0CpEquivS1GammaGamma := by
  intro h
  obtain ⟨X, hx, hd, hm⟩ := exists_space hCH
  exact not_open_selection hx hd
    (ScheepersWqn.clopen_iff_selection.mpr h X inferInstance (strong X) (clopen_selection hx hm))

end TopologyByExample.OpenProblems.Resolved
