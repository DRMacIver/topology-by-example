/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairCardinal
public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Operators.CocountableRefinement

/-!
# An uncountable γ-subspace of Cantor space under CH

We also consider the cocountable refinement of the same set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.GammaPair

open CardinalCharacteristics SelectionPrinciples

variable (hCH : continuum.{0} = aleph 1)

/-- The subspace of Cantor space chosen by the γ-pair theorem. -/
abbrev GammaSet (hCH : continuum.{0} = aleph 1) :=
  ↥(exists_gerlitsNagy_cardinal_p hCH).choose

/-- The imposed selection property implies the single-cover property. -/
theorem gammaSet_gamma : OmegaGamma (GammaSet hCH) :=
  omegaGamma_of_selectionS1 (exists_gerlitsNagy_cardinal_p hCH).choose_spec.1

/-- Under CH, the pseudointersection number equals the continuum. -/
theorem gammaSet_cardinality : #(GammaSet hCH) = 𝔠 :=
  (exists_gerlitsNagy_cardinal_p hCH).choose_spec.2.trans
    ((pseudoIntersectionNumber_eq_aleph_one_of_ch hCH).trans hCH.symm)

/-- The chosen set is uncountable. -/
theorem gammaSet_uncountable : Uncountable (GammaSet hCH) :=
  aleph0_lt_mk_iff.mp (by rw [gammaSet_cardinality]; exact aleph0_lt_continuum)

/-- Refinement does not change the underlying set. -/
theorem gammaSet_refined_uncountable : Uncountable (CocountableRefinement (GammaSet hCH)) :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_mk_iff.mpr (gammaSet_uncountable hCH)).trans_le
    (mk_le_of_surjective CocountableRefinement.toOrig_surjective))

end TopologyByExample.GammaPair
