/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Axioms.Independence.SigmaCentred
import all TopologyByExample.OpenProblems.Resolved.MoorePlaneAtAlephTwo
import TopologyByExample.Spaces.NiemytzkiOver
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
import TopologyByExample.Theorems.CompleteProperties

/-!
# A Čech-complete locally connected normal Moore space

Restricting the boundary of the Niemytzki plane to a Q-set preserves local
connectedness and Čech completeness. This gives a consistent counterexample
to TBE-OP-2121.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CechMoore

open SuslinLine SetTheory

private theorem open_plane (A : Set ℝ) : IsOpen (Niemytzki.overSet A) := by
  have : DiscreteTopology Niemytzki.axis := Niemytzki.discreteTopology_axis
  have hs : (Niemytzki.overSet A)ᶜ ⊆ Niemytzki.axis := fun _ h ↦
    by_contra fun hn ↦ h (Niemytzki.compl_axis_subset_overSet A hn)
  apply isClosed_compl_iff.mp
  have hc := Niemytzki.isClosed_axis.isClosedMap_subtypeVal _
    (isClosed_discrete ((Subtype.val : Niemytzki.axis → Niemytzki) ⁻¹' (Niemytzki.overSet A)ᶜ))
  rwa [image_preimage_eq_inter_range, Subtype.range_val, inter_eq_self_of_subset_left hs] at hc

private theorem complete_plane (A : Set ℝ) : CechCompleteSpace (NiemytzkiOver A) := by
  have hc : CechCompleteSpace Niemytzki := Niemytzki.cechComplete
  have := hc.t35
  have he : IsDenseEmbedding (stoneCechUnit : Niemytzki → StoneCech Niemytzki) :=
    isDenseEmbedding_stoneCechUnit
  apply CechCompleteSpace.of_isGδ_range
    (he.isEmbedding.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ Niemytzki.overSet A)))
  obtain ⟨U, hU, hu⟩ := he.isEmbedding.isInducing.isOpen_iff.mp (open_plane A)
  rw [range_comp, Subtype.range_val, ← hu, image_preimage_eq_inter_range]
  exact hU.isGδ.inter (CechCompleteSpace.isGδ_range he)

/-- In Model 7a the Niemytzki plane over a Q-set refutes the proposed
Čech-complete version of the metrizability theorem. -/
public theorem op2121 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = ℵ₁) ∧ continuum.{0} = aleph 2) :
    ¬ Opit1SetTheoretic.WatsonCechCompleteLocallyConnectedNormalMooreMetrizable := by
  intro H
  obtain ⟨A, ha⟩ := le_mk_iff_exists_set.mp
    (show ℵ₁ ≤ #ℝ by rw [mk_real]; exact aleph_one_le_continuum)
  have hQ : IsRealQSet A := fun _ hs ↦
    GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch h.2.1 h.2.2.1 ha.le hs
  have hc := complete_plane A
  have := hc.t35
  exact MoorePlaneAtAlephTwo.nonmetrizable ha
    (H _ (MoorePlaneAtAlephTwo.moore A) (NiemytzkiOver.normalSpace hQ)
      (open_plane A).isOpenEmbedding_subtypeVal.locallyConnectedSpace
      (CechCompleteSpace.isGδ_range isDenseEmbedding_stoneCechUnit))

end TopologyByExample.OpenProblems.Resolved.CechMoore
