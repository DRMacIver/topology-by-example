/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Theorems.ScottBoolBridge
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.FrontierMined.Domains

/-!
# A locally compact non-sober Scott dcpo for TBE-OP-1414 and TBE-OP-5124

Both results use a variant of Zhengmao He's construction in
*A locally compact dcpo is not Scott sober*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HeSolutions

open FrontierMined SpmAndArxivSurveys

/-- TBE-OP-1414: local compactness does not imply sobriety for a Scott dcpo. -/
theorem op1414 : ¬ XuZhaoLocallyCompactScottSober := by
  intro h
  apply HeDcpo.not_soberSpace
  apply ScottBool.isSoberSpace_iff_soberSpace.mp
  refine h HeDcpo inferInstance ?_ ?_ inferInstance
  · intro D hn hd
    obtain ⟨z,hz,_⟩ := HeDcpo.complete D hn hd
    exact ⟨z,hz⟩
  · intro U
    exact ⟨fun hu ↦ ⟨fun _ hx _ hxy ↦ hu.1 hxy hx,hu.2⟩,
      fun hu ↦ ⟨fun _ _ hxy hx ↦ hu.1 _ hx _ hxy,hu.2⟩⟩

/-- TBE-OP-5124: the same counterexample in the intrinsic specialization order. -/
theorem op5124 :
    NonHausdorffDomainTheoryRowMUA4x005DSpaceAndNotSoberAndScottAndLocallyCompact :=
  ⟨HeDcpo, inferInstance, inferInstance, inferInstance, inferInstance, HeDcpo.not_soberSpace,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.HeSolutions
