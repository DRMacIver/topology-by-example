/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArcFibres.Levels
public import TopologyByExample.Spaces.ArcFibres.Move
public import TopologyByExample.Theorems.FibreInterpolation.Limit

/-!
# Lifting interval homeomorphisms with prescribed image of a point

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ArcFibres

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open FibreInterpolation

/-- A compatible metric for the interpolation theorem. -/
local instance : MetricSpace Space := metrizableSpaceMetric Space

/-- Reindex the continuous partition by a homeomorphism of the interval. -/
def partition (g : I ≃ₜ I) : Projection Space I where
  q := g.symm ∘ height
  part := part ∘ g
  cont := g.symm.continuous.comp height_continuous
  varies := continuous_part.comp g.continuous
  mem x t := by
    change height x = g t ↔ g.symm (height x) = t
    exact g.symm_apply_eq.symm
  good t := good (g t)
  terminal t _ hk hp := terminal hk hp (t := g t)

/-- Any prescribed pair of points on corresponding levels may be matched. -/
theorem lift (g : I ≃ₜ I) {x y : Space} (h : g (height x) = height y) :
    ∃ u : Space ≃ₜ Space, u x = y ∧ ∀ z, height (u z) = g (height z) := by
  let d := partition (Homeomorph.refl _)
  let e := partition g
  let a := d.q x
  let p : (d.part a : Set Space) := ⟨x, d.own x⟩
  let q : (e.part a : Set Space) := ⟨y, (e.mem y a).mpr (g.symm_apply_eq.mpr h.symm)⟩
  obtain ⟨v, hv⟩ := (d.good a).match_point (e.good a) p q
  have hp : Prescribed d e (traceGraph v) := Or.inr ⟨a, v, rfl⟩
  have ha (b) : Admits (X := Space) (d.part b) (e.part b) univ := by
    obtain ⟨z, hz⟩ := (d.part b).nonempty
    obtain ⟨w, hw⟩ := (e.part b).nonempty
    obtain ⟨f, -⟩ := (d.good b).match_point (e.good b) ⟨z, hz⟩ ⟨w, hw⟩
    exact ⟨f, fun _ ↦ mem_univ _⟩
  obtain ⟨u, hu, -, ht⟩ := d.interpolate e hp (subset_univ _) fine isOpen_univ ha
  refine ⟨u, ht x y ⟨p, ?_⟩, fun z ↦ g.symm_apply_eq.mp (hu z)⟩
  exact Prod.ext rfl (congrArg Subtype.val hv)

end TopologyByExample.ArcFibres
