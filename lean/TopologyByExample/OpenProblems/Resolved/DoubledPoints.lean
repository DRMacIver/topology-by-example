/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.SparseTwin024
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# Scattered spaces with the fixed-point property and nonconstant real functions

For a space `Z` let `Doubled Z` consist of an isolated point `(z, false)` and a point `(z, true)`
for every point `z` of `Z`. The neighbourhoods of `(z, true)` contain this point and all isolated
points over a neighbourhood of `z`. This is a scattered space of rank two, and it has the
fixed-point property whenever `Z` is a regular `T₁` space with that property. The unit interval
and the countable metric hedgehog give the two examples.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubledPoints

open FrontierMined

/-- Two copies of the points of `Z`. -/
structure Doubled (Z : Type) where
  /-- The underlying point of `Z`. -/
  pt : Z
  /-- `false` for isolated points. -/
  lim : Bool

variable {Z : Type} [TopologicalSpace Z]

instance : TopologicalSpace (Doubled Z) where
  IsOpen U := ∀ z, ⟨z, true⟩ ∈ U → ∀ᶠ y in 𝓝 z, (⟨y, false⟩ : Doubled Z) ∈ U
  isOpen_univ _ _ := by simp
  isOpen_inter U V hU hV z hz := (hU z hz.1).and (hV z hz.2)
  isOpen_sUnion S hS z := fun ⟨U, hU, hz⟩ ↦ (hS U hU z hz).mono fun y hy ↦ ⟨U, hU, hy⟩

theorem isOpen_iff {U : Set (Doubled Z)} : IsOpen U ↔
    ∀ z, ⟨z, true⟩ ∈ U → ∀ᶠ y in 𝓝 z, (⟨y, false⟩ : Doubled Z) ∈ U := Iff.rfl

theorem continuous_pt : Continuous (Doubled.pt : Doubled Z → Z) :=
  continuous_def.mpr fun _ hO _ hz ↦ hO.mem_nhds hz

theorem isOpen_singleton (z : Z) : IsOpen ({⟨z, false⟩} : Set (Doubled Z)) := by
  intro y hy
  simp at hy

theorem mem_closure (z : Z) : (⟨z, true⟩ : Doubled Z) ∈ closure {⟨z, false⟩} :=
  mem_closure_iff.mpr fun _ hU hz ↦ ⟨_, (hU z hz).self_of_nhds, rfl⟩

theorem scatteredSpace : TopologyByExample.ScatteredSpace (Doubled Z) where
  eq_empty_of_preperfect s hs := by
    have h1 (z : Z) : (⟨z, false⟩ : Doubled Z) ∉ s := fun hz ↦ by
      obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _
        ((isOpen_singleton z).mem_nhds rfl)
      exact hne hy
    refine eq_empty_of_forall_notMem fun ⟨z, b⟩ hz ↦ ?_
    cases b with
    | false => exact h1 z hz
    | true =>
      have h2 : IsOpen {p : Doubled Z | p.lim = true → p.pt = z} :=
        fun y _ ↦ Eventually.of_forall fun x h ↦ Bool.noConfusion h
      obtain ⟨⟨y, b⟩, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _
        (h2.mem_nhds fun _ ↦ rfl)
      cases b with
      | false => exact h1 y hys
      | true => exact hne (congrArg (Doubled.mk · true) (hy rfl))

theorem fixedPointProperty [T3Space Z] [TopologyByExample.FixedPointProperty Z] :
    TopologyByExample.FixedPointProperty (Doubled Z) where
  out f hf := by
    have hg : Continuous fun p ↦ (f p).pt := continuous_pt.comp hf
    have key (z : Z) : (f ⟨z, false⟩).pt = (f ⟨z, true⟩).pt := by
      have h := image_closure_subset_closure_image hg (mem_image_of_mem _ (mem_closure z))
      rw [image_singleton, isClosed_singleton.closure_eq] at h
      exact (mem_singleton_iff.mp h).symm
    let F (z : Z) : Z := (f ⟨z, true⟩).pt
    have hF : Continuous F := by
      refine continuous_iff_continuousAt.mpr fun z ↦ ?_
      refine (closed_nhds_basis (F z)).tendsto_right_iff.mpr fun O hO ↦ ?_
      have h1 : IsOpen ((fun p ↦ (f p).pt) ⁻¹' interior O) := isOpen_interior.preimage hg
      have h2 := h1 z (mem_interior_iff_mem_nhds.mpr hO.1)
      filter_upwards [h2] with y hy
      have h3 : (f ⟨y, false⟩).pt ∈ O := interior_subset hy
      rw [key y] at h3
      exact h3
    obtain ⟨z, hz⟩ := FixedPointProperty.out F hF
    by_cases h1 : f ⟨z, true⟩ = ⟨z, true⟩
    · exact ⟨_, h1⟩
    have h2 : f ⟨z, true⟩ = ⟨z, false⟩ := by
      have hz' : (f ⟨z, true⟩).pt = z := hz
      generalize f ⟨z, true⟩ = p at h1 hz'
      obtain ⟨y, b⟩ := p
      obtain rfl : y = z := hz'
      cases b with
      | false => rfl
      | true => exact absurd rfl h1
    refine ⟨⟨z, false⟩, ?_⟩
    have h3 : (⟨z, false⟩ : Doubled Z) ∈ f ⁻¹' {⟨z, false⟩} :=
      ((isOpen_singleton z).preimage hf z h2).self_of_nhds
    exact h3

/-- There is a scattered space with the fixed-point property which is not strongly connected. -/
public theorem op10316 : Curated100Frontier10316 := by
  have : TopologyByExample.FixedPointProperty unitInterval := fixedPoint_of_order
  refine ⟨Doubled unitInterval, _, fixedPointProperty, scatteredSpace, fun h ↦ ?_⟩
  have h1 := h.apply_eq_apply ⟨fun p ↦ (p.pt : ℝ), continuous_subtypeVal.comp continuous_pt⟩
    ⟨0, true⟩ ⟨1, true⟩
  simp at h1

/-- There is a scattered space with the fixed-point property which is not pseudocompact. -/
public theorem op10222 : Curated100Frontier10222 := by
  have := Spaces.CountableMetricHedgehog.fpp
  refine ⟨Doubled Spaces.CountableMetricHedgehog.Hedgehog, _, fixedPointProperty, scatteredSpace,
    fun h ↦ Spaces.CountableMetricHedgehog.not_compact ?_⟩
  have : TopologyByExample.PseudocompactSpace Spaces.CountableMetricHedgehog.Hedgehog := by
    refine ⟨fun f ↦ ?_⟩
    have h1 := h.bddAbove_and_bddBelow_range (f.comp ⟨_, continuous_pt⟩)
    have h2 : range (f.comp ⟨_, continuous_pt⟩ : C(Doubled _, ℝ)) = range f := by
      ext x
      exact ⟨fun ⟨p, hp⟩ ↦ ⟨p.pt, hp⟩, fun ⟨z, hz⟩ ↦ ⟨⟨z, true⟩, hz⟩⟩
    rwa [h2] at h1
  exact compactSpace_of_pseudocompact_metacompact

end TopologyByExample.OpenProblems.Resolved.DoubledPoints
