/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.Resolved.CofiniteBaireProfiles
import TopologyByExample.OpenProblems.Resolved.DomainProfiles
import TopologyByExample.Spaces.LiftHull.Variants

/-!
# Coherent core-compact d-spaces without local compactness

The lift construction supplies both T₁ cases directly. Adding a Sierpiński
space or the Scott chain ω + 1 separates the two remaining cases.
For the rest of the table we use the cofinite layer and the
equivalences directed by Deklan Webster and Evgenii Pavlov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.LiftHulls

open DomainProfiles LiftHull

/-- TBE-OP-6162. The noncompact T₁ example. -/
theorem op6162 : DomainProfile11001000000100010000000 :=
  ⟨Point, inferInstance, inferInstance, inferInstance, inferInstance, not_compactSpace,
    not_locallyCompactSpace, coherent, not_firstCountable, not_baireSpace,
    tdSpace_of_t1Space, dSpace_of_t1Space, not_scottTopologySpace, not_countable,
    fun _ ↦ not_firstCountable inferInstance, not_wellFilteredSpace⟩

/-- TBE-OP-6164. The compact T₁ example. -/
theorem op6164 : DomainProfile11001000000110010000000 := by
  obtain ⟨X, t, ht, hc, hr, hl, hf, hn, hk, hb⟩ := prescribe True False
  have : TDSpace X := tdSpace_of_t1Space
  refine ⟨X, t, inferInstance, ht, hr, hk.mpr trivial, hl, hc, hf, hb.mp, inferInstance,
    dSpace_of_t1Space, ?_, hn, fun _ ↦ hf inferInstance,
    fun _ ↦ hl locallyCompactSpace_of_wellFiltered_of_coreCompact⟩
  intro hs
  have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
  exact hl inferInstance

/-- TBE-OP-6158. Include a two-element Scott chain. -/
theorem op6158 : DomainProfile10001000000100010000000 := by
  obtain ⟨X, t, ht, h₁, hd, hc, hr, hl, hs, hf, hn, he, hk, hb⟩ :=
    prescribe_non_t1 True False False
  exact ⟨X, t, ht, he.mpr trivial, h₁, hd, hr, hk.mp, hl, hc, hf, hb.mp, hs, hn,
    fun _ ↦ hf inferInstance, fun _ ↦ hl locallyCompactSpace_of_wellFiltered_of_coreCompact⟩

/-- TBE-OP-6106. Include the Scott chain ω + 1. -/
theorem op6106 : DomainProfile00001000000100010000000 := by
  obtain ⟨X, t, ht, _, hd, hc, hr, hl, hs, hf, hn, he, hk, hb⟩ :=
    prescribe_non_t1 False False False
  exact ⟨X, t, ht, he.mp, hd, hs, hr, hk.mp, hl, hc, hf, hb.mp, hn,
    fun _ ↦ hf inferInstance, fun _ ↦ hl locallyCompactSpace_of_wellFiltered_of_coreCompact⟩

/-- TBE-OP-6107. Use the Baire lift and the Scott chain ω + 1. -/
theorem op6107 : DomainProfile00001000000100010000001 := by
  obtain ⟨X, t, ht, _, hd, hc, hr, hl, hs, hf, hn, he, hk, hb⟩ :=
    prescribe_non_t1 False False True
  exact ⟨X, t, ht, he.mp, hd, hs, hr, hk.mp, hl, hc, hf, hb.mpr trivial, hn,
    fun _ ↦ hf inferInstance, fun _ ↦ hl locallyCompactSpace_of_wellFiltered_of_coreCompact⟩

/-- TBE-OP-6159. Use the Baire lift and the Sierpiński space. -/
theorem op6159 : DomainProfile10001000000100010000001 := by
  obtain ⟨X, t, ht, h₁, hd, hc, hr, hl, hs, hf, hn, he, hk, hb⟩ :=
    prescribe_non_t1 True False True
  exact ⟨X, t, ht, he.mpr trivial, h₁, hd, hr, hk.mp, hl, hc, hf, hb.mpr trivial, hs, hn,
    fun _ ↦ hf inferInstance, fun _ ↦ hl locallyCompactSpace_of_wellFiltered_of_coreCompact⟩

/-- TBE-OP-6108. The compact non-Tᴅ case. -/
theorem op6108 : DomainProfile00001000000110010000000 :=
  AgyProfilesDomainEquiv.op6108_iff_op6106.mpr op6106

/-- TBE-OP-6109. The compact Baire non-Tᴅ case. -/
theorem op6109 : DomainProfile00001000000110010000001 :=
  AgyProfilesDomainEquiv.op6109_iff_op6107.mpr op6107

/-- TBE-OP-6160. The compact Tᴅ non-T₁ case. -/
theorem op6160 : DomainProfile10001000000110010000000 :=
  AgyProfilesDomainEquiv.op6160_iff_op6158.mpr op6158

/-- TBE-OP-6161. The compact Baire Tᴅ non-T₁ case. -/
theorem op6161 : DomainProfile10001000000110010000001 :=
  AgyProfilesDomainEquiv.op6161_iff_op6159.mpr op6159

/-- TBE-OP-6163. The Baire noncompact T₁ case. -/
theorem op6163 : DomainProfile11001000000100010000001 :=
  Resolved.CofiniteBaireProfiles.op6163_iff_op6162.mpr op6162

/-- TBE-OP-6165. The Baire compact T₁ case. -/
theorem op6165 : DomainProfile11001000000110010000001 :=
  Resolved.CofiniteBaireProfiles.op6165_iff_op6164.mpr op6164

end TopologyByExample.OpenProblems.Solutions.LiftHulls
