/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerThin
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Separation and weight in compact CDH spaces

Use the cube and square of a split Cantor compactum. Each product is
compact Hausdorff, separable and countable dense homogeneous in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitPowers

open Opit1GeneralContinuaAlgCp RecentProgress3Part1 SplitPower

theorem op3048 : ¬ChCompactSquareCdhSecondCountable := by
  intro h
  have := Solutions.TbeOp0149.separableSpace minimal.oscillates
  have hc : CountableDenseHomogeneousSpace (minimal.Point × minimal.Point) :=
    (Homeomorph.countableDenseHomogeneousSpace_iff
      (Homeomorph.finTwoArrow (X := minimal.Point))).mp (minimal.power_cdh _)
  have := h minimal.Point inferInstance inferInstance ⟨inferInstance, hc.out⟩
  exact Solutions.TbeOp0149.not_metrizableSpace minimal.uncountable inferInstance

theorem op4097 : ¬FitzpatrickZhouNormalCdhIsHereditarilyNormal := by
  intro h
  exact minimal.fails_complete _ three_fin
    (h (Fin 3 → minimal.Point) inferInstance inferInstance
      ⟨minimal.separable _, (minimal.power_cdh _).out⟩)

theorem op4098 : ¬FitzpatrickZhouNormalCdhIsPerfectlyNormal := by
  intro h
  exact minimal.fails_perfect _ two_fin
    (h (Fin 2 → minimal.Point) inferInstance inferInstance
      ⟨minimal.separable _, (minimal.power_cdh _).out⟩)

end TopologyByExample.OpenProblems.Resolved.SplitPowers
