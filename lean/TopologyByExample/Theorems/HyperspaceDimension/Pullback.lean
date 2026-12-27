/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Hyperspace
public import TopologyByExample.Theorems.HyperspaceDimension.Perturb
public import TopologyByExample.Theorems.HyperspaceDimension.Components
public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.TypeStar

/-!
# Light maps from compacta with nested subcontinua

A finite dimension bound on the hyperspace of the target forces the domain of
such a light map to admit extension avoiding zero. Work on one connected component
at a time, using a Whitney level and the closed selection theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] [T2Space X] [RegularSpace X] {n : ℕ}

/-- Disjoint separators for a nondegenerate continuum with nested subcontinua
mapping lightly to a space with finite-dimensional hyperspace. -/
theorem pairSeparation_of_light {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [Nontrivial Y] (hn : HasNestedSubcontinua Y)
    (hd : CoveringDimLe (Hyperspace X) n) (f : C(Y, X))
    (ht : ∀ x, IsTotallyDisconnected (f ⁻¹' {x})) : PairSeparation Y := by
  intro A B C D ha hb hc hd' hab hcd
  obtain ⟨L⟩ := exists_level hn hc hd' hcd
  choose U ho hx hs using safe_near_fibre f ht ha hb hab
  obtain ⟨Z, hz, hmeet, hsmall⟩ := L.select hd f ht U (fun x ↦ (ho x).mem_nhds (hx x))
  have hsafe : Safe A B Z := by
    intro K hk hkc hkn
    obtain ⟨x, h⟩ := hsmall K hk hkn
    exact hs x K (image_subset_iff.mp h) hkc hkn
  obtain ⟨u, hu, hu'⟩ := hsafe.separator ha hb hab hz
  have hsafe' : Safe C D (u ⁻¹' {0}) := by
    intro K hk hkc hkn hl hr
    obtain ⟨y, hy⟩ := L.cross K hkc hkn hl hr
    obtain ⟨z, hz, hz'⟩ := hmeet y
    exact hu' z hz' (hk (hy hz))
  obtain ⟨v, hv, hv'⟩ := hsafe'.separator hc hd' hcd (isClosed_singleton.preimage u.continuous)
  exact ⟨u, v, hu, hv, hv'⟩

/-- The extension property for arbitrary compact metrizable domains with nested
subcontinua mapping lightly to a space with finite-dimensional hyperspace. -/
theorem avoidsZero_of_light {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y]
    [CompactSpace Y] (hn : HasNestedSubcontinua Y) (hd : CoveringDimLe (Hyperspace X) n)
    (f : C(Y, X)) (ht : ∀ x, IsTotallyDisconnected (f ⁻¹' {x})) : AvoidsZero Y := by
  let := metrizableSpaceMetric Y
  apply avoidsZero_of_components
  intro y
  let K := connectedComponent y
  let : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  rcases subsingleton_or_nontrivial K with h | h
  · exact avoidsZero_subsingleton
  let g : C(K, X) := ⟨fun z ↦ f z, f.continuous.comp continuous_subtypeVal⟩
  have hn' : HasNestedSubcontinua K :=
    hn.of_injective continuous_subtypeVal Subtype.val_injective
  apply PairSeparation.avoidsZero
  apply pairSeparation_of_light hn' hd g
  intro x A ha hcon
  have hsub : Subtype.val '' A ⊆ f ⁻¹' {x} := image_subset_iff.mpr ha
  have hs := ht x _ hsub (hcon.image Subtype.val continuous_subtypeVal.continuousOn)
  exact fun _ h₁ _ h₂ ↦ Subtype.ext (hs (mem_image_of_mem _ h₁) (mem_image_of_mem _ h₂))

end TopologyByExample.HyperspaceDimension
