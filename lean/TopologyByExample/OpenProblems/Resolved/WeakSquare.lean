/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.Banach.Reflexivity.WeakGeneration
import TopologyByExample.Theorems.Paracompactness

/-!
# Lindelöf weak powers and weak submetacompactness

Weakly compactly generated Banach spaces, in particular separable or
reflexive Banach spaces, satisfy the conclusions of TBE-OP-1420 and
TBE-OP-3810. For the latter, the weak Lindelöf property alone suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open TopologyByExample.Banach TopologyByExample.SelectionPrinciples
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.WeakBanachPowers

/-- A paracompact space has a point-finite refinement for each nontrivial
open cover, and hence satisfies the covering requirement of TBE-OP-3810. -/
theorem weaklySubmetacompact_of_paracompact (X : Type*) [TopologicalSpace X]
    [Nonempty X] [ParacompactSpace X] : IsWeaklySubmetacompact X := by
  intro U hU
  obtain ⟨V, ho, hV, hfin, hsub⟩ := paracompactSpace_iff_sets.mp ‹_› U hU.isOpen
    (eq_univ_of_forall fun x ↦ mem_sUnion.mpr (hU.covers x))
  have hc (x : X) : ∃ v ∈ V, x ∈ v := mem_sUnion.mp (hV ▸ mem_univ x)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, hsub⟩, fun x ↦ ⟨0, ?_⟩⟩
  · have hne : V.Nonempty := by
      obtain ⟨v, hv, _⟩ := hc (Classical.arbitrary X)
      exact ⟨v, hv⟩
    refine ⟨⟨hne, hc, fun hv ↦ ?_⟩, ho⟩
    obtain ⟨u, hu, hsu⟩ := hsub univ hv
    exact hU.not_univ ((univ_subset_iff.mp hsu) ▸ hu)
  · refine ((hfin.point_finite x).image Subtype.val).subset ?_
    exact fun v hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The weak Lindelöf hypothesis of TBE-OP-1420 already implies the
covering conclusion in TBE-OP-3810 for the same space. -/
theorem op3810_of_weaklyLindelof (h : @LindelofSpace E (weakTop E)) :
    @IsWeaklySubmetacompact E (weakTop E) := by
  have : LindelofSpace (WeakSpace ℝ E) := h
  have : ParacompactSpace (WeakSpace ℝ E) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact weaklySubmetacompact_of_paracompact (WeakSpace ℝ E)

/-- The conclusion of TBE-OP-1420 for weakly compactly generated spaces. -/
theorem op1420_of_weaklyCompactlyGenerated [CompleteSpace E] (h : IsWeaklyCompactlyGenerated E) :
    @LindelofSpace (E × E) (@instTopologicalSpaceProd E E (weakTop E) (weakTop E)) :=
  h.lindelofSpace_square

/-- The conclusion of TBE-OP-3810 for weakly compactly generated spaces. -/
theorem op3810_of_weaklyCompactlyGenerated [CompleteSpace E] (h : IsWeaklyCompactlyGenerated E) :
    @IsWeaklySubmetacompact E (weakTop E) :=
  op3810_of_weaklyLindelof h.lindelofSpace

/-- Reflexivity alone implies the conclusion of TBE-OP-1420. -/
theorem op1420_of_reflexive (h : IsReflexive E) :
    @LindelofSpace (E × E) (@instTopologicalSpaceProd E E (weakTop E) (weakTop E)) := by
  have := h.completeSpace
  exact op1420_of_weaklyCompactlyGenerated h.weaklyCompactlyGenerated

end TopologyByExample.OpenProblems.Resolved.WeakBanachPowers
