/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.LayerProfile
public import TopologyByExample.Theorems.BoundaryGerms.Punctures
import TopologyByExample.Theorems.BaireIsolated
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# A non-Menger separable metrizable image of the Cantor refinement

The isolated points are dense. Their images in the ordinary
Cantor set have open fibres, so the countable deletion
obstruction applies to the continuous bijection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

theorem not_projectively_menger : ¬ ProjectivelyMenger D.Layer := by
  have : LocallyCompactSpace D.Layer := D.locally_compact
  have : LocallyCountableSpace D.Layer := D.locally_countable
  have : TDSpace D.Layer := tdSpace_of_t1Space
  have : PerfectSpace Bits := perfectSpace_pi_of_infinite
  have : PolishSpace Bits := {}
  apply punctures D.continuous_forget D.forget_bijective.2
  apply (D.forget_bijective.2.denseRange.dense_image D.continuous_forget
    TDSpace.dense_isolated_of_baire_locallyCountable).mono
  rintro _ ⟨x, hx, rfl⟩
  change IsOpen (D.forget ⁻¹' {D.forget x})
  have he : D.forget ⁻¹' {D.forget x} = {x} := by
    ext y
    exact D.forget_bijective.1.eq_iff
  rw [he]
  exact hx

end Assignment

end TopologyByExample.BoundaryGerms
