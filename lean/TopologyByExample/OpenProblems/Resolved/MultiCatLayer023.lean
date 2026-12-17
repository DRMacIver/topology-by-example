/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer019
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer022
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer023`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928.lean
section _Consolidated_001

/-!
# A fixed-point-free self-map on the subcontinua of a tree-like continuum

We adapt Alejandro Illanes, *A tree-like continuum whose hyperspace
of subcontinua admits a fixed-point-free map*, Topology Proceedings 32
(2008), 55–74, especially the construction on pp. 57–58 and Theorems
3.1–3.2. The space is a ray accumulating on a triod. We give a direct
retraction onto a copy of the cone over a spiral, using the deficits at
the three tips to prescribe a radius and direction. The fixed-point-free
map on the cone comes from the KnasterHyperspace development.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open Knaster54.Winding hiding L

/-- The cylinder parameter determines a unique subcontinuum. -/
theorem matches_unique (p : S × unitInterval) (w v : Code × A)
    (hw : Matches p w) (hv : Matches p v) : w.2 = v.2 := by
  by_cases hp : p.2 = 0
  · exact vertex_unique hp hp hw hv
  exact fits_unique hw.1 hv.1 ((way_eq ..).mp ((hw.2.2 hp).trans (hv.2.2 hp).symm))

/-- The radius and direction recover the parameters of the shifted
family, transferring failure of the fixed-point property to the hyperspace. -/
theorem not_fixed_point : ¬ HasFixedPointProperty A := by
  obtain ⟨j, cj, hj⟩ := factor_closed Matches matches_closed matches_exists
    Prod.snd continuous_snd matches_unique
  obtain ⟨g, cg, hg⟩ := direction_exists
  apply not_fpp rad rad_c g cg j cj
  · intro p
    obtain ⟨w, hw⟩ := matches_exists p
    rw [hj p w hw]
    exact (fits_recovers hw.1).1
  · intro p hp
    obtain ⟨w, hw⟩ := matches_exists p
    have eq : fits p.2 w.1 (j p) := by rw [hj p w hw]; exact hw.1
    obtain ⟨hr, he⟩ := fits_recovers eq
    exact (hg _ w.1 (he hp)).trans (hw.2.2 (fun h => hp (hr.trans h)))
  · intro x
    obtain ⟨w, hw⟩ := matches_exists (x, 0)
    obtain ⟨v, hv⟩ := matches_exists (pole, 0)
    rw [hj _ _ hw, hj _ _ hv]
    exact vertex_unique rfl rfl hw hv

/-- Rogers's question, in the first hyperspace convention. -/
theorem not_rogers :
    ¬ Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP :=
  disproved0928_of_not_fixed_point not_fixed_point

/-- The same negative answer in the second hyperspace convention. -/
theorem not_lewis :
    ¬ PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp :=
  disproved1655_of_not_fixed_point not_fixed_point

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_001
