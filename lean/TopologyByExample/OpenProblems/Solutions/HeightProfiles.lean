/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Spaces.HeightTails
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Coherent locally compact Tᴅ spaces without a compact-open basis

Start with the countable space of rational heights. Taking its sum with the
almost disjoint Noetherian space destroys first countability. Adjoining a dense
open point gives the Baire property. Adjoining a bottom point makes the space
compact. All three operations preserve the obstructions below.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HeightProfiles

open DomainProfiles Spaces.HeightTails

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  not_d : ¬DSpace Y
  not_prespectral : ¬PrespectralSpace Y
  not_scott : ¬ScottTopologySpace Y

private theorem base : Obstructions X :=
  ⟨X.not_dSpace, X.not_prespectralSpace, X.not_scottTopologySpace⟩

private abbrev Wide := X ⊕ AlmostDisjointNoetherianNat

private theorem wide : Obstructions Wide :=
  ⟨fun h ↦ base.not_d (dSpace_sum_iff.mp h).1,
   fun h ↦ base.not_prespectral (prespectralSpace_sum_iff.mp h).1,
   fun h ↦ base.not_scott (scottTopologySpace_sum_iff.mp h).1⟩

private theorem wide_not_first : ¬FirstCountableTopology Wide :=
  fun h ↦ AlmostDisjointNoetherianNat.not_firstCountableTopology
    (firstCountableTopology_sum_iff.mp h).2

private theorem wide_not_compact : ¬CompactSpace Wide :=
  fun h ↦ X.not_compactSpace (compactSpace_sum_iff.mp h).1

private theorem wide_not_baire : ¬BaireSpace Wide :=
  fun _ ↦ X.not_baireSpace (IsOpenEmbedding.inl (Y := AlmostDisjointNoetherianNat)).baireSpace

private theorem Obstructions.addTop {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (ClosedExtension Y) :=
  ⟨fun hd ↦ h.not_d (ClosedExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_prespectral (ClosedExtension.prespectralSpace_iff.mp hp),
   fun _ ↦ h.not_scott ClosedExtension.scottTopologySpace_of_closedExtension⟩

private theorem Obstructions.addBottom {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (OpenExtension Y) :=
  ⟨fun hd ↦ h.not_d (OpenExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_prespectral (OpenExtension.prespectralSpace_iff.mp hp),
   fun hs ↦ h.not_scott (OpenExtension.scottTopologySpace_iff.mp hs)⟩

/-- TBE-OP-6140. The sum fails first countability on the right and Baire on the left. -/
public theorem op6140 : DomainProfile10000000000101010001000 :=
  ⟨Wide, inferInstance, inferInstance, inferInstance, wide.not_d, wide_not_compact,
    inferInstance, wide.not_prespectral, inferInstance, inferInstance, wide_not_first,
    wide_not_baire, wide.not_scott, fun _ ↦ wide_not_first inferInstance⟩

/-- TBE-OP-6141. A dense open point makes the sum Baire. -/
public theorem op6141 : DomainProfile10000000000101010001001 := by
  have h := wide.addTop
  have hf : ¬FirstCountableTopology (ClosedExtension Wide) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp he)
  exact ⟨ClosedExtension Wide, inferInstance, inferInstance, inferInstance, h.not_d,
    fun hc ↦ wide_not_compact (ClosedExtension.compactSpace_iff.mp hc),
    inferInstance, h.not_prespectral, inferInstance, inferInstance, hf, inferInstance,
    h.not_scott, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6142. The original height space is second countable and non-Baire. -/
public theorem op6142 : DomainProfile10000000000101010001110 :=
  ⟨X, inferInstance, inferInstance, inferInstance, base.not_d, X.not_compactSpace,
    inferInstance, base.not_prespectral, inferInstance, inferInstance, inferInstance,
    X.not_baireSpace, base.not_scott, inferInstance⟩

/-- TBE-OP-6143. A dense open point makes the height space Baire. -/
public theorem op6143 : DomainProfile10000000000101010001111 := by
  have h := base.addTop
  exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance, h.not_d,
    fun hc ↦ X.not_compactSpace (ClosedExtension.compactSpace_iff.mp hc),
    inferInstance, h.not_prespectral, inferInstance, inferInstance, inferInstance,
    inferInstance, h.not_scott, inferInstance⟩

/-- TBE-OP-6154. Add a bottom point to the non-Baire sum. -/
public theorem op6154 : DomainProfile10000000000111010001000 := by
  have h := wide.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension Wide) :=
    fun he ↦ wide_not_first (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension Wide, inferInstance, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance, hf,
    fun hb ↦ wide_not_baire (OpenExtension.baireSpace_iff.mp hb), h.not_scott,
    fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6155. Add both a top and a bottom point to the sum. -/
public theorem op6155 : DomainProfile10000000000111010001001 := by
  have h := wide.addTop.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension (ClosedExtension Wide)) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp
      (OpenExtension.firstCountableTopology_iff.mp he))
  exact ⟨OpenExtension (ClosedExtension Wide), inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    hf, OpenExtension.baireSpace_iff.mpr inferInstance, h.not_scott, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6156. Add a bottom point to the height space. -/
public theorem op6156 : DomainProfile10000000000111010001110 := by
  have h := base.addBottom
  exact ⟨OpenExtension X, inferInstance, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    inferInstance, fun hb ↦ X.not_baireSpace (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, inferInstance⟩

/-- TBE-OP-6157. Add both a top and a bottom point to the height space. -/
public theorem op6157 : DomainProfile10000000000111010001111 := by
  have h := base.addTop.addBottom
  exact ⟨OpenExtension (ClosedExtension X), inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    inferInstance, OpenExtension.baireSpace_iff.mpr inferInstance, h.not_scott, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.HeightProfiles
