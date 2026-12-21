/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Radial compacta: Fréchet–Urysohn, sequential and countably tight coincide

In a radial space the properties Fréchet–Urysohn, sequential and countably tight are
equivalent: Fréchet–Urysohn spaces are sequential, sequential spaces are countably tight, and a
countably tight radial space is Fréchet–Urysohn. Hence, within each of the ccc and the separable
families of compact Hausdorff radial frontier questions, the three existence statements
(not Fréchet–Urysohn, not sequential, not countably tight) have exactly the same witnesses.

This file was written by Claude Fable (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblems.Resolved.RadialCompactaEquivalences

open FrontierMined

/-- A sequential radial space is Fréchet–Urysohn. -/
private theorem frechetUrysohnSpace_of_sequentialSpace {X : Type} [TopologicalSpace X]
    [RadialSpace X]
    [SequentialSpace X] : FrechetUrysohnSpace X :=
  haveI : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- A Fréchet–Urysohn space is countably tight. -/
private theorem countablyTightSpace_of_frechetUrysohnSpace {X : Type} [TopologicalSpace X]
    [FrechetUrysohnSpace X] : CountablyTightSpace X :=
  CompactHausdorff.sequential_countablyTight

/-- TBE-OP-4821 ↔ TBE-OP-4820 (ccc radial compacta: not sequential ⇔ not Fréchet–Urysohn). -/
public theorem op4821_iff_op4820 :
    ChFrontier32CccAndNotSequentialAndRadial ↔ ChFrontier31CccAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hccc, hnot, hr⟩
    exact ⟨X, _, hc, ht, hccc, fun h ↦ hnot inferInstance, hr⟩
  · rintro ⟨X, _, hc, ht, hccc, hnot, hr⟩
    exact ⟨X, _, hc, ht, hccc, fun h ↦ hnot frechetUrysohnSpace_of_sequentialSpace, hr⟩

/-- TBE-OP-4822 ↔ TBE-OP-4820 (ccc radial compacta: not countably tight ⇔ not
Fréchet–Urysohn). -/
public theorem op4822_iff_op4820 :
    ChFrontier33CccAndNotCountTightAndRadial ↔ ChFrontier31CccAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hccc, hnot, hr⟩
    exact ⟨X, _, hc, ht, hccc, fun h ↦ hnot countablyTightSpace_of_frechetUrysohnSpace, hr⟩
  · rintro ⟨X, _, hc, ht, hccc, hnot, hr⟩
    exact ⟨X, _, hc, ht, hccc,
      fun h ↦ hnot CompactHausdorff.radial_countablyTight_frechetUrysohn, hr⟩

/-- TBE-OP-4842 ↔ TBE-OP-4841 (separable radial compacta: not sequential ⇔ not
Fréchet–Urysohn). -/
public theorem op4842_iff_op4841 :
    ChFrontier41SeparableAndNotSequentialAndRadial ↔ ChFrontier40SeparableAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hs, hnot, hr⟩
    exact ⟨X, _, hc, ht, hs, fun h ↦ hnot inferInstance, hr⟩
  · rintro ⟨X, _, hc, ht, hs, hnot, hr⟩
    exact ⟨X, _, hc, ht, hs, fun h ↦ hnot frechetUrysohnSpace_of_sequentialSpace, hr⟩

/-- TBE-OP-4843 ↔ TBE-OP-4841 (separable radial compacta: not countably tight ⇔ not
Fréchet–Urysohn). -/
public theorem op4843_iff_op4841 :
    ChFrontier42SeparableAndNotCountTightAndRadial ↔ ChFrontier40SeparableAndNotFuAndRadial := by
  constructor
  · rintro ⟨X, _, hc, ht, hs, hnot, hr⟩
    exact ⟨X, _, hc, ht, hs, fun h ↦ hnot countablyTightSpace_of_frechetUrysohnSpace, hr⟩
  · rintro ⟨X, _, hc, ht, hs, hnot, hr⟩
    exact ⟨X, _, hc, ht, hs,
      fun h ↦ hnot CompactHausdorff.radial_countablyTight_frechetUrysohn, hr⟩

end TopologyByExample.OpenProblems.Resolved.RadialCompactaEquivalences
