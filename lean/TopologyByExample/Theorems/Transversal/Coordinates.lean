/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AlphaProductsCountable
import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergence of sets labelled injectively in each coordinate

A single exceptional coordinate value costs at most one point.
This lets us pass from convergence of the images back to convergence
in the product without any first countability assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

variable {W X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {x : X} {y : Y} {p : W → X} {q : W → Y}

/-- A pairing of two injections preserves exactly the common convergence. -/
theorem converges_paired (hp : Injective p) (hq : Injective q) (A : Set W) :
    Converges (x, y) ((fun z ↦ (p z, q z)) '' A) ↔
      Converges x (p '' A) ∧ Converges y (q '' A) := by
  constructor
  · intro h
    exact ⟨by simpa only [image_image] using h.map continuous_fst,
      by simpa only [image_image] using h.map continuous_snd⟩
  rintro ⟨ha, hb⟩ W hw
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hw
  have he := ((ha U hu).preimage hp.injOn).union ((hb V hv).preimage hq.injOn)
  refine (he.image (fun z ↦ (p z, q z))).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
  refine ⟨z, ?_, rfl⟩
  by_cases h : p z ∈ U
  · exact .inr ⟨mem_image_of_mem q hz, fun ht ↦ hn (hsub ⟨h, ht⟩)⟩
  exact .inl ⟨mem_image_of_mem p hz, h⟩

theorem converges_coordinates {I : Type*} {Z : I → Type*} [∀ i, TopologicalSpace (Z i)]
    (z : ∀ i, Z i) {e : ∀ i, W → Z i} (he : ∀ i, Injective (e i)) (A : Set W) :
    Converges z ((fun w i ↦ e i w) '' A) ↔ ∀ i, Converges (z i) (e i '' A) := by
  constructor
  · intro h i
    simpa only [image_image] using h.map (continuous_apply i)
  intro h
  apply converges_pi
  intro i U hu
  refine ((((h i) U hu).preimage (he i).injOn).image (fun w j ↦ e j w)).subset ?_
  rintro _ ⟨⟨w, hw, rfl⟩, hn⟩
  exact ⟨w, ⟨mem_image_of_mem _ hw, hn⟩, rfl⟩

end TopologyByExample.Alpha.Transversal
