/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RudinDiagonal.FibreRealcompact
public import TopologyByExample.Spaces.RudinDiagonal.Normal
import all TopologyByExample.Spaces.LeafBundle002
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Realcompactness of both Rudin surfaces

The full set over any abscissa is covered by two charts. As a closed
subspace of their union it is Lindelöf, hence realcompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold TopologicalSpace

/-- A useful special case of the fibre criterion. -/
theorem realcompact_from_charts {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [NormalSpace X] [T2Space X] [SecondCountableTopology Y] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f)
    (h : ∀ y, ∃ L : Set X, IsLindelof L ∧ (f ⁻¹' {y}) ⊆ L) : RealcompactSpace X := by
  have : RealcompactSpace Y := realcompactSpace_of_lindelofSpace
  refine (realcompact_iff_fibres hf (fun _ ↦ isClosed_singleton.isGδ)).mpr fun y ↦ ?_
  obtain ⟨L, hl, hs⟩ := h y
  have hh := hl.inter_right (isClosed_singleton.preimage hf : IsClosed (f ⁻¹' {y}))
  rw [inter_eq_self_of_subset_right hs] at hh
  have := isLindelof_iff_lindelofSpace.mp hh
  exact realcompactSpace_of_lindelofSpace

/-- The translated surface is realcompact. -/
theorem realcompact : RealcompactSpace Surface := by
  refine realcompact_from_charts continuous_projection.fst fun x ↦
    ⟨_, (lindelof_chart none).union (lindelof_chart (some x)), ?_⟩
  rintro ⟨_ | _, a, b⟩ h
  · exact Or.inl ⟨(a, b), rfl⟩
  change a = x at h
  subst a
  exact Or.inr ⟨(x, b), anchor x b⟩

/-- Rudin's original surface is realcompact. -/
theorem Original.realcompact : RealcompactSpace Space := by
  have := RudinManifold.normal_hausdorff.1
  refine realcompact_from_charts continuous_flat.fst fun x ↦
    ⟨_, (chart_lindelof none).union (chart_lindelof (some x)), ?_⟩
  rintro ⟨_ | _, a, b⟩ h
  · exact Or.inl ⟨(a, b), rfl⟩
  change a = x at h
  subst a
  exact Or.inr ⟨(x, b), run_anchor x b⟩

end TopologyByExample.RudinDiagonal
