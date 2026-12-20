/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Equivalent formulations of four Pearl questions

These identifications were noted in issue 46. For the questions on Jones's set
function and on shift orbits the definitions coincide. For Young's question
the continuum assumption belongs to the definition of an arc continuum in
one version and to each approximation predicate in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.PearlEquivalentStatements

open PearlTopologyProceedings1 PearlTopologyProceedings2

/-- TBE-OP-3364 and TBE-OP-1633 permute the dimension and homogeneity assumptions. -/
theorem curve_iff :
    Lewis156BellamyHomogeneousCurveTContinuous ↔
      Opit2Ch18To37.NadlerBellamyHomogeneousCurveJonesFunctionContinuous :=
  ⟨fun h X _ hc hh h₁ h₀ ↦ h X hc h₁ h₀ hh, fun h X _ hc h₁ h₀ hh ↦ h X hc hh h₁ h₀⟩

/-- TBE-OP-4037 and TBE-OP-2039 use the same hyperspaces and set function. -/
theorem hyperspace_iff :
    Lewis159BellamyTContinuousOnSubcontinuaImpliesTContinuous ↔
      Opit2Ch18To37.BellamyJonesSetFunctionContinuousOnSubcontinuaImpliesVietoris :=
  Iff.rfl

/-- TBE-OP-3735 and TBE-OP-2114 both use nonprincipal ultrafilters on the integers. -/
theorem shift_iff :
    PearlS03ShiftOrbitClosuresBetaIntAscending ↔
      Opit1SetTheoretic.HartVanMillStrictlyIncreasingShiftOrbitClosures :=
  Iff.rfl

/-- TBE-OP-4227 and TBE-OP-3324 ask for the same four-od-like continuum. -/
theorem young_iff :
    Lewis115YoungFourOdLikeNotTriodLikeArcContinuum ↔
      Opit1GeneralContinuaAlgCp.YoungProperSubcontinuaArcsSimpleFourOdNotTriodLike := by
  constructor
  · rintro ⟨X, m, ⟨hc, ha⟩, hf, ht⟩
    exact ⟨X, m, ⟨hc, hf⟩, fun h ↦ ht h.2, ha⟩
  · rintro ⟨X, m, ⟨hc, hf⟩, ht, ha⟩
    exact ⟨X, m, ⟨hc, ha⟩, hf, fun h ↦ ht ⟨hc, h⟩⟩

end TopologyByExample.OpenProblems.Resolved.PearlEquivalentStatements
