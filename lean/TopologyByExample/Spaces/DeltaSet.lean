/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaReal
public import TopologyByExample.Theorems.DeltaPytkeev
import TopologyByExample.Theorems.GammaPairCardinal

/-!
# A pointwise function space separating the Pytkeev and Fréchet–Urysohn properties

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DeltaExample

open SelectionPrinciples

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- A δ-set of reals without the γ property, with the subspace topology. -/
abbrev DeltaSet (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :=
  ↥(exists_real hCH).choose

/-- The chosen space has the δ property. -/
theorem deltaSet_delta : GerlitsNagyDelta (DeltaSet hCH) :=
  (exists_real hCH).choose_spec.1

/-- The chosen space is not a γ-set. -/
theorem deltaSet_not_gamma : ¬GerlitsNagy (DeltaSet hCH) :=
  (exists_real hCH).choose_spec.2

/-- A countable space would have the γ property. -/
theorem deltaSet_not_countable : ¬Countable (DeltaSet hCH) :=
  fun _ ↦ deltaSet_not_gamma hCH (GammaPair.gerlitsNagy_of_countable _)

/-- The Pytkeev property follows from δ. -/
theorem deltaSet_cp_pytkeev : PytkeevSpace (PointwiseFunctionSpace (DeltaSet hCH) ℝ) :=
  PointwiseFunctionSpace.pytkeev_of_delta (deltaSet_delta hCH)

/-- The Fréchet–Urysohn property would imply γ. -/
theorem deltaSet_cp_not_frechet :
    ¬FrechetUrysohnSpace (PointwiseFunctionSpace (DeltaSet hCH) ℝ) :=
  fun h ↦ deltaSet_not_gamma hCH (PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mp h)

end TopologyByExample.DeltaExample
