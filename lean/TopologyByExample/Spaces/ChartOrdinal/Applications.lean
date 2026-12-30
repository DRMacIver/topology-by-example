/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Common
public import TopologyByExample.Spaces.ChartOrdinal.Example
public import TopologyByExample.Theorems.ChartOrdinal.Lindelof
public import TopologyByExample.Spaces.GoodOrdinalLevels
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Good's ordinal example and its self-injections

Countably many continuous self-injections have common fixed points on
a stationary set. Passing to the coarser ordinary ordinal topology allows
an embedding in a W-group, while the finer topology itself admits none.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

open GoodDowker

variable (h : ClubGuessingStar)

/-- A countable family of continuous self-injections admits a stationary
set of common fixed points. -/
theorem fixed_points {ι : Type*} [Countable ι] (f : ι → OrdinalDowker h → OrdinalDowker h)
    (hf : ∀ i, Continuous (f i)) (hi : ∀ i, Injective (f i)) :
    IsStationary {c : Index | ∀ i, f i c = c} :=
  common_fixed (enum (Classical.choice h) stationaryLevels)
    (initial_clopen (Classical.choice h) stationaryLevels)
    (intersects (Classical.choice h) stationaryLevels).extent f hf hi

/-- Every self-homeomorphism has a fixed point. -/
theorem fixed_property : HomeomorphismFixedPointProperty (OrdinalDowker h) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨c,hc⟩ := (fixed_points h (fun _ : Unit ↦ e)
    (fun _ ↦ e.continuous) (fun _ ↦ e.injective)).nonempty
  exact ⟨c,hc ()⟩

/-- Good's ordinal space cannot embed in any W-group. -/
theorem not_wgroup : ¬ EmbedsInWGroup (OrdinalDowker h) := by
  have := uncountable (Classical.choice h) stationaryLevels
  have := ordinal_locallyCountable h
  have := ordinal_sigmaDiscrete h
  exact (intersects (Classical.choice h) stationaryLevels).not_embeds

/-- The continuous bijection to the usual countable ordinals targets
a W-group subspace, although its domain is not a W-group subspace. -/
theorem wgroup_contrast :
    (∃ f : OrdinalDowker h → TopologyByExample.OmegaOne, Continuous f ∧ Bijective f) ∧
    EmbedsInWGroup TopologyByExample.OmegaOne ∧ ¬ EmbedsInWGroup (OrdinalDowker h) := by
  let a := enum (Classical.choice h) stationaryLevels
  exact ⟨⟨indexEquiv ∘ a.symm,continuous_enum_inverse _ _,
    indexEquiv.bijective.comp a.symm.bijective⟩,PointGames.omegaOne.2,not_wgroup h⟩

end TopologyByExample.ChartOrdinal
