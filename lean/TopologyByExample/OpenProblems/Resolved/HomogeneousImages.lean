/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Theorems.TinyBundle039
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Separation.Regular

/-!
# Homogeneous compact covers and ordered pairs

For a nonempty compact Hausdorff target Y, first map the Stone–Čech
compactification of the underlying discrete set onto Y. A homogeneous
compact cover of this compactification descends to its quotient by
connected components. That quotient is compact, totally separated and
homogeneous, so its group of homeomorphisms acts transitively on ordered
pairs of distinct points.

Thus asking for homogeneous covers of all compacta gives the same problem
as asking for 2-homogeneous covers of all compacta. We make no assumption
that an individual homogeneous cover already has this stronger property.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Function Topology

namespace TopologyByExample.OpenProblems.Resolved.HomogeneousImages

private theorem components {X : Type} [TopologicalSpace X] (h : IsHomogeneousSpace X) :
    HomogeneousSpace (ConnectedComponents X) := by
  constructor
  intro a b
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
  obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe b
  obtain ⟨e, he⟩ := h x y
  let E : ConnectedComponents X ≃ₜ ConnectedComponents X :=
    { toFun := e.continuous.connectedComponentsMap
      invFun := e.symm.continuous.connectedComponentsMap
      left_inv := fun a ↦ by
        obtain ⟨z, rfl⟩ := ConnectedComponents.surjective_coe a
        exact congrArg ConnectedComponents.mk (e.symm_apply_apply z)
      right_inv := fun b ↦ by
        obtain ⟨z, rfl⟩ := ConnectedComponents.surjective_coe b
        exact congrArg ConnectedComponents.mk (e.apply_symm_apply z)
      continuous_toFun := e.continuous.connectedComponentsMap_continuous
      continuous_invFun := e.symm.continuous.connectedComponentsMap_continuous }
  exact ⟨E, congrArg ConnectedComponents.mk he⟩

/-- Arhangel'skii's compact-image question is unchanged by requiring
a 2-homogeneous domain. -/
public theorem op1015_iff_op0072 :
    PearlTopologyProceedings1.PearlH33EveryCompactImageTwoHomogCompact ↔
      CompactaAndHomogeneity.ArhangelskiiEveryCompactumImageOfHomogeneous := by
  constructor
  · intro h Y _ _ _ _
    obtain ⟨H, t, p, hc, ht, hh, hp, hs⟩ := h Y ‹Nonempty Y› ‹CompactSpace Y› ‹T2Space Y›
    refine ⟨H, t, hc, ht, ?_, p, hp, hs⟩
    intro x y
    by_cases hxy : x = y
    · exact ⟨Homeomorph.refl _, hxy⟩
    obtain ⟨e, h, -⟩ := hh x y y x hxy (Ne.symm hxy)
    exact ⟨e, h⟩
  · intro h Y _ _ _ _
    obtain ⟨X, t, hc, ht, hh, p, hp, hs⟩ :=
      h (Ultrafilter Y) inferInstance inferInstance inferInstance
    have := components hh
    have : TotallySeparatedSpace (ConnectedComponents X) :=
      totallyDisconnectedSpace_iff_totallySeparatedSpace.mp inferInstance
    have : StronglyTwoHomogeneousSpace (ConnectedComponents X) :=
      stronglyTwoHomogeneous_of_totallySeparated
    let f := Ultrafilter.extend (id : Y → Y)
    refine ⟨ConnectedComponents X, inferInstance, f ∘ hp.connectedComponentsLift,
      inferInstance, inferInstance, StronglyTwoHomogeneousSpace.out,
      (continuous_ultrafilter_extend id).comp hp.connectedComponentsLift_continuous, ?_⟩
    intro y
    obtain ⟨x, hx⟩ := hs (pure y)
    refine ⟨ConnectedComponents.mk x, ?_⟩
    change f (p x) = y
    rw [hx]
    exact ultrafilter_extend_pure id y

end TopologyByExample.OpenProblems.Resolved.HomogeneousImages
