/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerNSV
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV

/-!
# Initial parts from σ-centred NSV towers

The chain of the σ-centred compactification is realisable under
Martin's axiom for σ-centred orders and the failure of CH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal CardinalCharacteristics GammaNSpace OrdinalCombinatorics

theorem sigma_choices (ma : SetTheory.MartinsAxiomSigmaCentredFull) (hc : continuum.{0} ≠ ℵ₁)
    (hs : ExistsSigmaCentredNSVTower) :
    SomeInitial ∧ sparse.Realisable ∧ ¬CompletelyNormalSpace sparse.Space := by
  have ht : 𝔱 ≠ ℵ₁ := by
    intro he
    have hp := SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred ma
    exact hc (hp.symm.trans (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mpr he))
  obtain ⟨A, ha, hA⟩ := hs
  let C := asChain A ha
  refine ⟨⟨C, C.realise_of_ne ht, C.complete_iff.mpr ?_⟩, sparse_realisable.mpr ht,
    sparse_not_completelyNormal⟩
  exact completelyNormalSpace_gammaN_of_maSigmaCentred ma hc ha hA

end TopologyByExample.GammaTowers
