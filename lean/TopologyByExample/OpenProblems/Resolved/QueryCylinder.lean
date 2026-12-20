/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.Resolved.DomainProfiles
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Spaces.QueryCylinder

/-!
# Second countable coherent core-compact profiles

The finite lower query cylinder supplies the countable Tᴅ case. Use a sum with the
real line to lose countability, and a sum with the Scott chain ω + 1 to lose Tᴅ.
The compact and Baire variants follow from the established profile equivalences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.QueryProfiles

open DomainProfiles QueryCylinder

/-- TBE-OP-6138. The countable second countable Tᴅ case. -/
theorem op6138 : DomainProfile10000000000100010001110 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance,
    not_compactSpace, not_locallyCompactSpace, inferInstance, inferInstance, inferInstance,
    not_baireSpace, not_dSpace, not_scottTopologySpace, inferInstance⟩

/-- TBE-OP-6134. Adding the real line gives the uncountable Tᴅ case. -/
theorem op6134 : DomainProfile10000000000100010000110 := by
  have : TDSpace ℝ := tdSpace_of_t1Space
  have : CoreCompactSpace ℝ := coreCompactSpace_of_locallyCompactSpace
  have : CoherentSpace ℝ := ⟨fun _ _ h _ h' _ ↦ h.inter_right h'.isClosed⟩
  exact ⟨Space ⊕ ℝ, inferInstance, inferInstance, inferInstance,
    fun h ↦ not_dSpace (dSpace_sum_iff.mp h).1, inferInstance,
    fun _ ↦ not_compactSpace (IsClosedEmbedding.inl (Y := ℝ)).compactSpace,
    fun h ↦ not_locallyCompactSpace (locallyCompactSpace_sum_iff.mp h).1, inferInstance,
    fun h ↦ not_countable (Function.Injective.countable (@Sum.inr_injective Space ℝ)),
    inferInstance, fun _ ↦ not_baireSpace (IsOpenEmbedding.inl (Y := ℝ)).baireSpace,
    fun h ↦ not_scottTopologySpace (scottTopologySpace_sum_iff.mp h).1, inferInstance⟩

/-- TBE-OP-6088. Adding the Scott chain ω + 1 gives the countable non-Tᴅ case. -/
theorem op6088 : DomainProfile00000000000100010001110 :=
  ⟨Space ⊕ NatTopScottSpace, inferInstance, inferInstance,
    fun h ↦ NatTopScottSpace.not_tdSpace (tdSpace_sum_iff.mp h).2, inferInstance,
    fun _ ↦ not_compactSpace (IsClosedEmbedding.inl (Y := NatTopScottSpace)).compactSpace,
    fun h ↦ not_locallyCompactSpace (locallyCompactSpace_sum_iff.mp h).1, inferInstance,
    inferInstance, inferInstance,
    fun _ ↦ not_baireSpace (IsOpenEmbedding.inl (Y := NatTopScottSpace)).baireSpace,
    fun h ↦ not_dSpace (dSpace_sum_iff.mp h).1,
    fun h ↦ not_scottTopologySpace (scottTopologySpace_sum_iff.mp h).1, inferInstance⟩

/-- TBE-OP-6139. The countable Tᴅ Baire variant. -/
theorem op6139 : DomainProfile10000000000100010001111 :=
  AgyProfilesDomainEquiv.op6139_iff_op6138.mpr op6138

/-- TBE-OP-6152. The countable compact Tᴅ variant. -/
theorem op6152 : DomainProfile10000000000110010001110 :=
  AgyProfilesDomainEquiv.op6152_iff_op6138.mpr op6138

/-- TBE-OP-6153. The countable compact Tᴅ Baire variant. -/
theorem op6153 : DomainProfile10000000000110010001111 :=
  AgyProfilesDomainEquiv.op6153_iff_op6138.mpr op6138

/-- TBE-OP-6135. The uncountable Tᴅ Baire variant. -/
theorem op6135 : DomainProfile10000000000100010000111 :=
  AgyProfilesDomainEquiv.op6135_iff_op6134.mpr op6134

/-- TBE-OP-6148. The uncountable compact Tᴅ variant. -/
theorem op6148 : DomainProfile10000000000110010000110 :=
  AgyProfilesDomainEquiv.op6148_iff_op6134.mpr op6134

/-- TBE-OP-6149. The uncountable compact Tᴅ Baire variant. -/
theorem op6149 : DomainProfile10000000000110010000111 :=
  AgyProfilesDomainEquiv.op6149_iff_op6134.mpr op6134

/-- TBE-OP-6089. The countable non-Tᴅ Baire variant. -/
theorem op6089 : DomainProfile00000000000100010001111 :=
  AgyProfilesDomainEquiv.op6089_iff_op6088.mpr op6088

/-- TBE-OP-6092. The countable compact non-Tᴅ variant. -/
theorem op6092 : DomainProfile00000000000110010001110 :=
  AgyProfilesDomainEquiv.op6092_iff_op6088.mpr op6088

/-- TBE-OP-6093. The countable compact non-Tᴅ Baire variant. -/
theorem op6093 : DomainProfile00000000000110010001111 :=
  AgyProfilesDomainEquiv.op6093_iff_op6088.mpr op6088

end TopologyByExample.OpenProblems.Solutions.QueryProfiles
