/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
import TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Separability of monotonically Lindelöf GO-spaces under MA(ℵ₁)

Both hypotheses give hereditary Lindelöfness. Generalized ordered spaces
with the countable chain condition are first countable, so the separability
theorem of Szentmiklóssy applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.MonotoneLindelofGoMA

open Set Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X]

private theorem lind (h : IsMonotonicallyLindelof X) : LindelofSpace X := by
  obtain ⟨r, hr, _⟩ := h
  constructor
  apply isLindelof_of_countable_subcover
  intro I U ho hc
  obtain ⟨hd, hs, hu⟩ := hr (range U) (by rintro _ ⟨i, rfl⟩; exact ho i)
    (by rw [sUnion_range]; exact eq_univ_of_univ_subset hc)
  have pick (V : r (range U)) : ∃ i, V.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := (hs V V.property).2
    exact ⟨i, hsub⟩
  choose f hf using pick
  have := hd.to_subtype
  refine ⟨range f, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hu.symm ▸ hx : x ∈ ⋃₀ r (range U))
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : r (range U)), hf _ hxv⟩

private theorem go (h : IsGOSpace X) : GeneralizedOrderedSpace X := by
  obtain ⟨_, o, B, hb, hc⟩ := h
  refine ⟨o, fun x U hu ↦ ?_⟩
  obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp hu
  exact ⟨V, (hb.isOpen hv).mem_nhds hx, hc V hv, hs⟩

private theorem sep [GeneralizedOrderedSpace X] [HereditarilyLindelofSpace X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) : SeparableSpace X := by
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  have : FirstCountableTopology X :=
    GeneralizedOrderedSpace.first_of_ccc countableChainCondition_of_hereditarilyLindelofSpace
  exact Szentmiklossy.separableSpace_of_martinsAxiom h

/-- The positive consistency direction for TBE-OP-2658. -/
public theorem op2658 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    GeneralAndOrdered.BennettLutzerPerfectMonotonicallyLindelofGOSeparable := by
  intro Y t hg hp hl
  have := go hg
  have : MonotonicallyNormalSpace Y := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace Y := collectionwise_of_monotoneNormal
  have : PerfectlyNormalSpace Y := ⟨fun {_} ↦ hp _⟩
  have := lind hl
  have : HereditarilyLindelofSpace Y :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact sep h

/-- The positive consistency direction for TBE-OP-2669. -/
public theorem op2669 (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    Opit2Ch01To17.BennettLutzerHereditarilyMonotonicallyLindelofGOSeparable := by
  intro Y t hg hl
  have := go hg
  have : HereditarilyLindelofSpace Y :=
    ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.mpr (lind (hl S))⟩
  exact sep h

end TopologyByExample.OpenProblems.Resolved.MonotoneLindelofGoMA
