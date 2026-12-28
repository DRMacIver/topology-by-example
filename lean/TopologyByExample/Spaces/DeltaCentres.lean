/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QSetCentres
public import TopologyByExample.Theorems.DeltaSetSpaceCover
public import TopologyByExample.Theorems.DeltaSetSpaceFibres
import TopologyByExample.Theorems.SmallQSpaces

/-!
# The Δ property for a Q-set with centres

The projection onto the small set of reals has two-point fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.QSetCentres

open MrowkaQSetConstruction Space

/-- Pull the Δ property of the Q-set back through the projection from the two layers. -/
theorem deltaSetSpace (ma : SetTheory.MartinsAxiomSigmaCentredFull)
    (nch : continuum.{0} ≠ aleph 1) : DeltaSetSpace Space := by
  have hp := SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred ma
  have hq : EverySubsetGDelta Q := EverySubsetGDelta.of_small_of_p_eq_c hp
    (cantorQ_card.trans_lt (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm nch)))
  refine hq.deltaSet.of_finite_fibres (f := proj)
    (continuous_def.mpr fun _ ho ↦ ⟨ho, fun _ h ↦ h⟩) fun i ↦ ?_
  refine ((finite_singleton (base i)).insert (centre i)).subset ?_
  rintro (j | j) h
  · exact .inr (congrArg base (show j = i from h))
  exact .inl (congrArg centre (show j = i from h))

end TopologyByExample.QSetCentres
