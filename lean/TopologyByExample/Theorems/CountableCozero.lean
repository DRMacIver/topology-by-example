/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TightnessNetworkBounds
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Cozero sets in locally countable spaces

Continuous real functions are constant on countable connected neighbourhoods
and on path images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LocallyCountableSpace

variable {X : Type*} [TopologicalSpace X]

private theorem constant_on {f : X → ℝ} (hf : Continuous f) {s : Set X}
    (hs : s.Countable) (hc : IsPreconnected s) {x y : X} (hx : x ∈ s) (hy : y ∈ s) :
    f y = f x :=
  (hs.image f).isTotallyDisconnected _ Subset.rfl (hc.image f hf.continuousOn)
    (mem_image_of_mem _ hy) (mem_image_of_mem _ hx)

variable [LocallyCountableSpace X]

/-- A connected neighbourhood inside a countable neighbourhood suffices. -/
theorem basicallyDisconnected_of_locallyConnected [LocallyConnectedSpace X] :
    BasicallyDisconnectedSpace X := by
  refine SatF.basicallyDisconnected_of_locallyConstant fun f hf ↦ ?_
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨V, hv, hp, hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    ‹LocallyConnectedSpace X› x U hu
  exact eventually_of_mem hv fun _ hy ↦ constant_on hf (hc.mono hs) hp (mem_of_mem_nhds hv) hy

/-- Path images are compact, hence countable, so open path components also suffice. -/
theorem basicallyDisconnected_of_openPaths (h : LocalHomotopy.OpenPathComponents X) :
    BasicallyDisconnectedSpace X := by
  refine SatF.basicallyDisconnected_of_locallyConstant fun f hf ↦ ?_
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  filter_upwards [(LocalHomotopy.paths_iff.mp h x).mem_nhds (mem_pathComponent_self x)] with y hy
  obtain ⟨p⟩ := mem_pathComponent_iff.mp hy
  exact constant_on hf (SatN.LocallyCountableSpace.countable_of_isCompact
    (isCompact_range p.continuous)) (isPreconnected_range p.continuous)
    ⟨0, p.source⟩ ⟨1, p.target⟩

end TopologyByExample.LocallyCountableSpace
