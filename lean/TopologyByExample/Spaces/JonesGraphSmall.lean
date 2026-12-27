/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphAnalytic
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Analytic subsets on either side of the graph

A vertical translate is another test with the same first projection.
Thus the complement meets all the closed tests as well. On either
side, analytic subsets are confined to countably many vertical lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open MeasureTheory

namespace Example

variable (A : Example)

theorem complement_hits : Hits A.graphᶜ := by
  intro C hc hu
  let f : Plane ≃ₜ Plane := Homeomorph.addRight ((0, 1) : Plane)
  have he : Prod.fst '' (f '' C) = Prod.fst '' C := by
    rw [image_image]
    have hf : (fun x ↦ (f x).1) = Prod.fst := by
      funext p
      exact add_zero p.1
    rw [hf]
  obtain ⟨_, hg, p, hp, rfl⟩ := A.hits _ ((f.isClosed_image).mpr hc) (he.symm ▸ hu)
  refine ⟨p, fun hx ↦ ?_, hp⟩
  have h := congrArg Prod.snd (A.single hg hx (add_zero p.1))
  exact one_ne_zero (add_left_cancel ((show p.2 + 1 = p.2 from h).trans (add_zero _).symm))

theorem small_projection {C : Set Plane} (hc : AnalyticSet C)
    (h : C ⊆ A.graph ∨ C ⊆ A.graphᶜ) : (Prod.fst '' C).Countable := by
  by_contra hn
  rcases h with hs | hs
  · obtain ⟨x, hx, ht⟩ := A.complement_hits.analytic hc hn
    exact hx (hs ht)
  obtain ⟨x, hx, ht⟩ := A.hits.analytic hc hn
  exact hs ht hx

theorem null_of_analytic {C : Set Plane} (hc : AnalyticSet C)
    (h : C ⊆ A.graph ∨ C ⊆ A.graphᶜ) : volume C = 0 := by
  have hs : C ⊆ (Prod.fst '' C) ×ˢ (univ : Set ℝ) :=
    fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_univ _⟩
  apply measure_mono_null hs
  rw [Measure.volume_eq_prod, Measure.prod_prod, (A.small_projection hc h).measure_zero, zero_mul]

end Example

end TopologyByExample.JonesGraph
