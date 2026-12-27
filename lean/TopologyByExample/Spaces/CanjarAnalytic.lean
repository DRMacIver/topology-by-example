/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarCategory
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Nonanalyticity and noncoanalyticity of ultrafilter powers

In a single factor complementation interchanges the ultrafilter and its
complement, so Suslin's theorem applies if either is analytic. Constant
arrays reduce the general result to one factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open MeasureTheory ReznichenkoUltrafilter

variable {p : Ultrafilter ℕ} {J : Type}

/-- Neither an ultrafilter nor its complement is analytic. -/
theorem nonanalytic (hp : p.toFilter ≤ cofinite) :
    ¬ AnalyticSet (members p) ∧ ¬ AnalyticSet (members p)ᶜ := by
  have : PolishSpace Bits := {}
  have he : opposite ⁻¹' (members p) = (members p)ᶜ := Set.ext (opposite_mem p)
  have hn : ¬ AnalyticSet (members p) := by
    intro h
    have hc : AnalyticSet (members p)ᶜ := he ▸ h.preimage continuous_opposite
    borelize Bits
    exact not_baire_measurable hp (h.measurableSet_of_compl hc).baireMeasurableSet
  refine ⟨hn, fun h ↦ hn ?_⟩
  have hc := h.preimage continuous_opposite
  rwa [preimage_compl, he, compl_compl] at hc

/-- Analyticity of either the power or its complement would pull back along
the diagonal to the corresponding statement about a single ultrafilter. -/
theorem nonanalytic_power [Nonempty J] (hp : p.toFilter ≤ cofinite) :
    ¬ AnalyticSet (range (ambient (p := p) (J := J))) ∧
      ¬ AnalyticSet (range (ambient (p := p) (J := J)))ᶜ := by
  have : PolishSpace Bits := {}
  let f (x : Bits) (_ : J) := x
  have hc : Continuous f := continuous_pi fun _ ↦ continuous_id
  have he : f ⁻¹' (range (ambient (p := p) (J := J))) = members p := by
    ext x
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨j⟩ := ‹Nonempty J›
      have hx : (y j).val = x := congrFun hy j
      exact hx ▸ (show (y j).val ∈ members p from (y j).property)
    · exact fun hx ↦ ⟨fun _ ↦ ⟨x, hx⟩, rfl⟩
  refine ⟨fun h ↦ (nonanalytic hp).1 ?_, fun h ↦ (nonanalytic hp).2 ?_⟩
  · exact he ▸ h.preimage hc
  · rw [← he, ← preimage_compl]
    exact h.preimage hc

end TopologyByExample.Canjar
