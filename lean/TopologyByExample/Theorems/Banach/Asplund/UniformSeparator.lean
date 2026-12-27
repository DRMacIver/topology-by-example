/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.Consolidated.GeneralLayer011

/-!
# Uniform separation by a bounded real function

The distance to a nonempty set in a bounded pseudometric subordinate to an
entourage is a uniformly continuous separator from points outside its
entourage neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter
open scoped Uniformity
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

namespace TopologyByExample.Banach

/-- A bounded uniformly continuous function vanishing on S and taking the value
one outside the E-neighbourhood of S. -/
theorem exists_uniform_separator {X : Type*} [UniformSpace X] {E : Set (X × X)}
    (hE : E ∈ 𝓤 X) {S : Set X} (hS : S.Nonempty) :
    ∃ f : X → ℝ, UniformContinuous f ∧ (∀ x, f x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x ∈ S, f x = 0) ∧ ∀ y, (∀ x ∈ S, (x, y) ∉ E) → f y = 1 := by
  obtain ⟨ρ, h₀, hs, ht, hb, hu, he⟩ := exists_bounded_pseudometric_of_mem_uniformity hE
  have : Nonempty S := hS.to_subtype
  let f (x : X) := ⨅ s : S, ρ s x
  have hle (x : X) (s : S) : f x ≤ ρ s x :=
    ciInf_le (show BddBelow (range fun s : S ↦ ρ s x) from
      ⟨0, forall_mem_range.mpr fun t ↦ (hb t x).1⟩) s
  have hbound (x : X) : f x ∈ Icc (0 : ℝ) 1 := by
    obtain ⟨s⟩ := ‹Nonempty S›
    exact ⟨le_ciInf fun t ↦ (hb t x).1, (hle x s).trans (hb s x).2⟩
  have hsub (x y : X) : f x - f y ≤ ρ x y := by
    rw [sub_le_comm]
    refine le_ciInf fun t ↦ sub_le_iff_le_add.mpr ?_
    rw [hs x y]
    exact (hle x t).trans (ht t y x)
  refine ⟨f, ?_, hbound, fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · intro W hW
    obtain ⟨ε, hε, hεW⟩ := Metric.mem_uniformity_dist.mp hW
    rw [Filter.mem_map]
    refine mem_of_superset (hu ε hε) fun p hp ↦ hεW ?_
    rw [Real.dist_eq, abs_sub_lt_iff]
    exact ⟨(hsub _ _).trans_lt hp, (hsub _ _).trans_lt (by rwa [hs])⟩
  · exact le_antisymm ((hle x ⟨x, hx⟩).trans_eq (h₀ x)) (hbound x).1
  · exact le_antisymm (hbound y).2 (le_ciInf fun s ↦
      le_of_not_gt fun h ↦ hy s s.property (he _ _ h))

end TopologyByExample.Banach
