/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionConnected
public import TopologyByExample.Spaces.LeftDeletionSequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# All homeomorphisms preserve the usual order

An inverted pair forces the entire right ray after the second
point to go to the left of its image. The incompatible sequential
behaviour on the two sides rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I J : Rule} {x y z : Line I}

/-- Once a pair is reversed, all points after the pair have image
below the lower of the two images. -/
theorem reverse_ray (h : Line I ≃ₜ Line J) (hxy : x.val < y.val) (hyz : y.val < z.val)
    (hr : (h y).val < (h x).val) : (h z).val < (h y).val := by
  by_contra! hn
  let f := val ∘ h
  have hf : Continuous f := continuous_val.comp h.continuous
  have hi : Injective f := (coord J).injective.comp h.injective
  rcases le_total (h x).val (h z).val with hle | hle
  · have hc : IsPreconnected (val ⁻¹' Icc y.val z.val : Set (Line I)) :=
      interval ordConnected_Icc
    obtain ⟨u, hu, he⟩ := hc.intermediate_value (a := y) (b := z)
      (left_mem_Icc.mpr hyz.le) (right_mem_Icc.mpr hyz.le) hf.continuousOn
      (show f x ∈ Icc (f y) (f z) from ⟨hr.le, hle⟩)
    have he' : u = x := hi he
    subst u
    exact hxy.not_ge hu.1
  · have hc : IsPreconnected (val ⁻¹' Icc x.val y.val : Set (Line I)) :=
      interval ordConnected_Icc
    obtain ⟨u, hu, he⟩ := hc.intermediate_value (a := y) (b := x)
      (right_mem_Icc.mpr hxy.le) (left_mem_Icc.mpr hxy.le) hf.continuousOn
      (show f z ∈ Icc (f y) (f x) from ⟨hn, hle⟩)
    have he' : u = z := hi he
    subst u
    exact hyz.not_ge hu.2

/-- Even a homeomorphism between two different refinements preserves
the order of the coordinates. -/
theorem increasing (h : Line I ≃ₜ Line J) (hxy : x.val < y.val) :
    (h x).val < (h y).val := by
  rcases lt_trichotomy (h x).val (h y).val with he | he | he
  · exact he
  · exact (hxy.ne (congrArg val (h.injective (Line.ext he)))).elim
  obtain ⟨u, hu, ht⟩ := from_right y
  exact (not_from_left (u := h ∘ u) (fun n ↦ reverse_ray h hxy (hu n) he)
    ((h.continuous.tendsto y).comp ht)).elim

/-- No two distinct points can be interchanged. -/
theorem not_bihomogeneous (I : Rule) : ¬BihomogeneousSpace (Line I) := by
  intro hb
  obtain ⟨h, h₀, h₁⟩ := hb.out ⟨0⟩ ⟨1⟩
  have e := increasing (x := ⟨0⟩) (y := ⟨1⟩) h zero_lt_one
  rw [h₀, h₁] at e
  exact one_pos.not_gt e

theorem not_two (I : Rule) : ¬StronglyTwoHomogeneousSpace (Line I) := by
  intro hs
  refine not_bihomogeneous I ⟨fun x y ↦ ?_⟩
  by_cases he : x = y
  · exact ⟨Homeomorph.refl _, he, he.symm⟩
  exact hs.out x y y x he (Ne.symm he)

end Line

end TopologyByExample.LeftDeletion
