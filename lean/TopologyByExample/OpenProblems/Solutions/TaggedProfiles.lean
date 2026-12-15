/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Spaces.TaggedHeights
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Coherent core-compact Tᴅ spaces without local compactness

Start with tagged heights over the Hofmann–Lawson space. Taking its sum with the
almost disjoint Noetherian space destroys first countability. Adjoining a dense
open point gives the Baire property. Adjoining a bottom point makes the space
compact. All three operations preserve the obstructions below.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TaggedProfiles

open DomainProfiles TaggedHeights

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  not_d : ¬DSpace Y
  not_lc : ¬LocallyCompactSpace Y
  not_scott : ¬ScottTopologySpace Y
  uncountable : ¬Countable Y
  not_second : ¬SecondCountableTopology Y

private theorem base : Obstructions Point :=
  ⟨Point.not_d, Point.not_locallyCompact, Point.not_scott,
   Point.not_countable, Point.not_second⟩

private abbrev Wide := Point ⊕ AlmostDisjointNoetherianNat

private theorem wide : Obstructions Wide :=
  ⟨fun h ↦ base.not_d (dSpace_sum_iff.mp h).1,
   fun h ↦ base.not_lc (locallyCompactSpace_sum_iff.mp h).1,
   fun h ↦ base.not_scott (scottTopologySpace_sum_iff.mp h).1,
   fun _ ↦ base.uncountable (Function.Injective.countable (f := (Sum.inl : Point → Wide))
     Sum.inl_injective),
   fun h ↦ base.not_second (secondCountableTopology_sum_iff.mp h).1⟩

private theorem wide_not_first : ¬FirstCountableTopology Wide :=
  fun h ↦ AlmostDisjointNoetherianNat.not_firstCountableTopology
    (firstCountableTopology_sum_iff.mp h).2

private theorem wide_not_compact : ¬CompactSpace Wide :=
  fun h ↦ Point.not_compact (compactSpace_sum_iff.mp h).1

private theorem wide_not_baire : ¬BaireSpace Wide :=
  fun _ ↦ Point.not_baire (IsOpenEmbedding.inl (Y := AlmostDisjointNoetherianNat)).baireSpace

private theorem Obstructions.addTop {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (ClosedExtension Y) :=
  ⟨fun hd ↦ h.not_d (ClosedExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_lc (ClosedExtension.locallyCompactSpace_iff.mp hp),
   fun _ ↦ h.not_scott ClosedExtension.scottTopologySpace_of_closedExtension,
   fun hc ↦ h.uncountable (ClosedExtension.countable_iff.mp hc),
   fun hs ↦ h.not_second (ClosedExtension.secondCountableTopology_iff.mp hs)⟩

private theorem Obstructions.addBottom {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (OpenExtension Y) :=
  ⟨fun hd ↦ h.not_d (OpenExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_lc (OpenExtension.locallyCompactSpace_iff.mp hp),
   fun hs ↦ h.not_scott (OpenExtension.scottTopologySpace_iff.mp hs),
   fun hc ↦ h.uncountable (OpenExtension.countable_iff.mp hc),
   fun hs ↦ h.not_second (OpenExtension.secondCountableTopology_iff.mp hs)⟩

/-- TBE-OP-6130. Noncompact, non-Baire, failure of first countability. -/
public theorem op6130 : DomainProfile10000000000100010000000 := by
  have h := wide
  exact ⟨Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    wide_not_compact, h.not_lc, inferInstance,
    h.uncountable, wide_not_first, wide_not_baire,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6131. Noncompact, Baire, failure of first countability. -/
public theorem op6131 : DomainProfile10000000000100010000001 := by
  have h := wide.addTop
  have hf : ¬FirstCountableTopology (ClosedExtension Wide) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp he)
  exact ⟨ClosedExtension Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    fun hc ↦ wide_not_compact (ClosedExtension.compactSpace_iff.mp hc),
    h.not_lc, inferInstance,
    h.uncountable, hf, inferInstance,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6132. Noncompact, non-Baire, first countable. -/
public theorem op6132 : DomainProfile10000000000100010000100 := by
  have h := base
  exact ⟨Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    Point.not_compact, h.not_lc, inferInstance,
    inferInstance, h.not_second, Point.not_baire,
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6133. Noncompact, Baire, first countable. -/
public theorem op6133 : DomainProfile10000000000100010000101 := by
  have h := base.addTop
  exact ⟨ClosedExtension Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    fun hc ↦ Point.not_compact (ClosedExtension.compactSpace_iff.mp hc),
    h.not_lc, inferInstance,
    inferInstance, h.not_second, inferInstance,
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6144. Compact, non-Baire, failure of first countability. -/
public theorem op6144 : DomainProfile10000000000110010000000 := by
  have h := wide.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension Wide) :=
    fun he ↦ wide_not_first (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    h.uncountable, hf,
    fun hb ↦ wide_not_baire (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, h.not_second⟩

/-- TBE-OP-6145. Compact, Baire, failure of first countability. -/
public theorem op6145 : DomainProfile10000000000110010000001 := by
  have h := wide.addTop.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension (ClosedExtension Wide)) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp
      (OpenExtension.firstCountableTopology_iff.mp he))
  exact ⟨OpenExtension (ClosedExtension Wide), inferInstance, inferInstance,
    inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    h.uncountable, hf, OpenExtension.baireSpace_iff.mpr inferInstance,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6146. Compact, non-Baire, first countable. -/
public theorem op6146 : DomainProfile10000000000110010000100 := by
  have h := base.addBottom
  exact ⟨OpenExtension Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    inferInstance, h.not_second,
    fun hb ↦ Point.not_baire (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6147. Compact, Baire, first countable. -/
public theorem op6147 : DomainProfile10000000000110010000101 := by
  have h := base.addTop.addBottom
  exact ⟨OpenExtension (ClosedExtension Point), inferInstance, inferInstance,
    inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    inferInstance, h.not_second, OpenExtension.baireSpace_iff.mpr inferInstance,
    h.not_scott, h.uncountable⟩

end TopologyByExample.OpenProblems.Solutions.TaggedProfiles
