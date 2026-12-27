/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceSpecial
public import TopologyByExample.Spaces.SplitSequenceFibres
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Separation in the fan

Clopen tails and the clopen cells transfer a clopen basis from the
fibre. With T₁ fibres this also gives complete regularity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space TopologicalSpace Topology

variable {X F : Type} [TopologicalSpace F] {M : Data X F}

theorem closed_special {S : Set M.Space} (hs : S ⊆ M.special) : IsClosed S :=
  isClosed_of_subset_discrete_closed hs M.special_discrete M.special_closed

instance [T1Space F] : T1Space M.Space where
  t1 p := by
    cases p with
    | tip x => exact closed_special (singleton_subset_iff.mpr (M.tip_special x))
    | limit d => exact closed_special (singleton_subset_iff.mpr (M.limit_special d))
    | site u y =>
      rw [← image_singleton]
      exact M.site_closed u _ isClosed_singleton

instance [ZeroDimensionalSpace F] : ZeroDimensionalSpace M.Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ↦ IsClopen.isOpen) ?_
  rintro (x | d | ⟨u, a⟩) V hp hv
  · obtain ⟨k, hk⟩ := row_of_open hv hp
    exact ⟨_, M.row_clopen x k, rfl, hk⟩
  · obtain ⟨k, hk⟩ := ray_of_open hv hp
    exact ⟨_, M.ray_clopen d k, rfl, hk⟩
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    (inferInstance : ZeroDimensionalSpace F)
  obtain ⟨B, hB, ha, hs⟩ := hb.exists_subset_of_mem_open
    (show a ∈ site u ⁻¹' V from hp) (hv.preimage (M.site_continuous u))
  have h : IsClopen B := hB
  exact ⟨site u '' B, ⟨M.site_closed u B h.1, M.site_open u B h.2⟩,
    mem_image_of_mem _ ha, image_subset_iff.mpr hs⟩

theorem hausdorff [T1Space F] [ZeroDimensionalSpace F] (M : Data X F) :
    T2Space M.Space := inferInstance

end TopologyByExample.SplitSequences.Data
