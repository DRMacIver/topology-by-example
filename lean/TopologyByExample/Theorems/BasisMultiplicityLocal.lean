/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BasisMultiplicity
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Tactic.TypeStar

/-!
# Locally countable bases and second countable neighbourhoods

A locally countable basis is equivalent to a point-countable basis together
with local separability. Global counting lemmas on subspaces then give local
criteria.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

variable {X : Type*} [TopologicalSpace X]

/-- Restrict a locally countable basis to a small neighbourhood and delete empty traces. -/
theorem HasLocallyCountableBase.locallySecondCountable (h : HasLocallyCountableBase X) :
    LocallySecondCountableSpace X := by
  obtain ⟨B, hb, h⟩ := h
  constructor
  intro x
  obtain ⟨V, hv, hc⟩ := h x
  refine ⟨V, hv, (IsInducing.subtypeVal.isTopologicalBasis hb).sdiff_empty.secondCountableTopology
    ((hc.image (Set.preimage (Subtype.val : V → X))).mono ?_)⟩
  rintro _ ⟨⟨U, hu, rfl⟩, hn⟩
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hn
  exact ⟨U, ⟨hu, y.val, hy, y.property⟩, rfl⟩

/-- Every point-countable basis on a locally separable space is locally countable. -/
theorem HasPointCountableBase.locallyCountable [hl : LocallySeparableSpace X]
    (h : HasPointCountableBase X) : HasLocallyCountableBase X := by
  obtain ⟨B, hb, h⟩ := h
  refine ⟨B, hb, fun x ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := hl.out x
  obtain ⟨D, hd, _, hm⟩ := exists_countable_dense_subset V
  have := hd.to_subtype
  refine ⟨V, hv, (countable_iUnion fun y : D ↦ h y.val).mono ?_⟩
  rintro U ⟨hu, y, hy, hyV⟩
  obtain ⟨z, hzU, hz⟩ := mem_closure_iff.mp (hm hyV) _ (hb.isOpen hu) hy
  exact mem_iUnion.mpr ⟨⟨z, hz⟩, hu, hzU⟩

open BasisMultiplicity

/-- Disjoint open families can be counted on each ccc neighbourhood. -/
theorem HasSigmaDisjointBase.locallySecondCountable [hl : LocallyCCCSpace X]
    (h : HasSigmaDisjointBase X) : LocallySecondCountableSpace X :=
  hl.mono fun _ hc ↦
    (sigmaDisjoint.mpr ((sigmaDisjoint.mp h).of_isInducing IsInducing.subtypeVal)).secondCountable
      hc

/-- Locally countable open families can be counted on each ccc neighbourhood. -/
theorem HasSigmaLocallyCountableBase.locallySecondCountable [hl : LocallyCCCSpace X]
    (h : HasSigmaLocallyCountableBase X) : LocallySecondCountableSpace X := by
  refine hl.mono fun S hc ↦ ?_
  have : WeaklyLindelofSpace S := weakLindelofDegree_eq_aleph0_iff.mp
    (le_antisymm ((weakLindelofDegree_le_cellularity S).trans_eq
      (cellularity_eq_aleph0_iff.mpr hc)) (aleph0_le_weakLindelofDegree S))
  exact (sigmaLocallyCountable.mpr
    ((sigmaLocallyCountable.mp h).of_isInducing IsInducing.subtypeVal)).secondCountable

end TopologyByExample
