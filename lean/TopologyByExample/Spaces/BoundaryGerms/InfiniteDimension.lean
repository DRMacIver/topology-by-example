/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Push
public import TopologyByExample.Theorems.BoundaryGerms.FibreDimension
import TopologyByExample.Theorems.BaireIsolated
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Infinite covering dimension of the enlarged square

Projection is open with singleton fibres above the complement
of the Cantor set on the lower edge. On the closed subspace of
extra points it is a continuous bijection onto that Cantor set
with isolated points dense in the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

theorem not_finite_dimension : ¬ FiniteDimensionalSpace Square := by
  have : LocallyCompactSpace chosen.Layer := chosen.locally_compact
  have : LocallyCountableSpace chosen.Layer := chosen.locally_countable
  have : TDSpace chosen.Layer := tdSpace_of_t1Space
  have : PerfectSpace Bits := perfectSpace_pi_of_infinite
  apply open_fibres_dimension square.local_homeomorph.isOpenMap
    (dense_complement.mono (fun y hy ↦ square.simple y hy)) square.closed_extra
    chosen.continuous_forget chosen.forget_bijective.2 _ continuous_edge rfl
  apply (chosen.forget_bijective.2.denseRange.dense_image chosen.continuous_forget
    TDSpace.dense_isolated_of_baire_locallyCountable).mono
  rintro _ ⟨x, hx, rfl⟩
  change IsOpen (chosen.forget ⁻¹' {chosen.forget x})
  have he : chosen.forget ⁻¹' {chosen.forget x} = {x} := by
    ext y
    exact chosen.forget_bijective.1.eq_iff
  rw [he]
  exact hx

end TopologyByExample.BoundaryGerms
