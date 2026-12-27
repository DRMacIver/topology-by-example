/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.RealAccess
public import TopologyByExample.Theorems.ComplexDynamics.RealTuning
public import TopologyByExample.Theorems.ComplexDynamics.TuningBoundary
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky

/-!
# Real Cantor sets of cut points with two accesses

An invariant pair of tuning letters gives Cantor sets of real cut
points, avoiding any prescribed countable set and the exceptional
parameters where the number of accesses is different from two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function Metric MLC MLC.Crossing

namespace TopologyByExample.Tuning

variable {T : TuningData}

/-- Shrinking, reflection symmetry and preservation of centres
give Cantor sets of real cut points with exactly two
external accesses, even after countably many deletions. -/
theorem exists_real_cantor_two_rays
    (hs : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    (hc : ∀ i, MapsTo (T.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres))
    {i j : T.P} (hij : i ≠ j) (hi : Function.Commute (T.τ i) conjM)
    (hj : Function.Commute (T.τ j) conjM) {D : Set ℝ} (hd : D.Countable) :
    ∃ f : (ℕ → Bool) → ℝ, IsClosedEmbedding f ∧ ∀ x,
      f x ∉ D ∧ (f x : ℂ) ∈ frontier mandelbrotSet ∧
      ¬IsPreconnected (mandelbrotSet \ {(f x : ℂ)}) ∧
      ¬IsPreconnected (frontier mandelbrotSet \ {(f x : ℂ)}) ∧
      (parameterRays (f x)).encard = 2 ∧
      ∃ z : M, T.InfRen z ∧ (z : ℂ) = f x := by
  obtain ⟨f, hf, hm⟩ := exists_real_cantor hs hij hi hj
    (hd.union countable_real_exceptions_parameterRays)
  refine ⟨f, hf, fun x ↦ ?_⟩
  obtain ⟨hx, z, hz, he⟩ := hm x
  have hb : (f x : ℂ) ∈ frontier mandelbrotSet :=
    he ▸ mem_frontier_of_infRen plane_schottky hc hs hz
  have ht : (parameterRays (f x)).encard = 2 := by
    by_contra hn
    exact hx (Or.inr ⟨hb, hn⟩)
  have hcut : ¬IsPreconnected (mandelbrotSet \ {(f x : ℂ)}) := by
    intro h
    have h1 := encard_le_one_iff_subsingleton.mpr
      ((isPreconnected_mandelbrotSet_sdiff_iff hb).mp h)
    rw [ht] at h1
    norm_num at h1
  exact ⟨fun h ↦ hx (Or.inl h), hb, hcut,
    (isPreconnected_mandelbrotBoundary_sdiff_iff _).not.mpr hcut, ht, z, hz, he⟩

end TopologyByExample.Tuning
