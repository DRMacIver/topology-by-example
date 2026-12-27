/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinMotion
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Coincidences along complex lines

One-variable uniqueness controls all comparison sets we shall use.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- A complex line, allowing both endpoints to agree. -/
noncomputable def line (x y : V) (z : ℂ) : V := x + z • (y - x)

@[simp] theorem line_zero (x y : V) : line x y 0 = x := by simp [line]
@[simp] theorem line_one (x y : V) : line x y 1 = y := by simp [line]

theorem diff_line (x y : V) : Differentiable ℂ (line x y) := by
  unfold line
  fun_prop

theorem countable_eq {f g : ℂ → E} (hf : Differentiable ℂ f) (hg : Differentiable ℂ g)
    {z : ℂ} (h : f z ≠ g z) : {w | f w = g w}.Countable := by
  let S := {w | f w = g w}
  have ha := hf.differentiableOn.analyticOnNhd isOpen_univ
  have hb := hg.differentiableOn.analyticOnNhd isOpen_univ
  rcases ha.eqOn_or_eventually_ne_of_preconnected hb isPreconnected_univ with he | hd
  · exact (h (he (mem_univ z))).elim
  have hm : Sᶜ ∈ codiscreteWithin (univ : Set ℂ) := hd
  have hs := isDiscrete_of_codiscreteWithin hm
  rw [inter_univ] at hs
  have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hs
  exact countable_coe_iff.mp (separableSpace_iff_countable.mp inferInstance)

theorem dense_ne {f g : V → E}
    (hf : ∀ x y, Differentiable ℂ (f ∘ line x y))
    (hg : ∀ x y, Differentiable ℂ (g ∘ line x y)) {y : V}
    (h : f y ≠ g y) : Dense {x | f x ≠ g x} := by
  intro x
  have hc := countable_eq (hf x y) (hg x y) (z := 1) (by simpa using h)
  have hd := (hc.dense_compl ℂ) 0
  have hm : MapsTo (line x y) {w | (f ∘ line x y) w = (g ∘ line x y) w}ᶜ
      {p | f p ≠ g p} := fun _ hw ↦ hw
  simpa using hm.closure (diff_line x y).continuous hd

end TopologyByExample.VerticalBernstein
