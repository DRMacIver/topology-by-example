/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticAccumulation
public import TopologyByExample.Theorems.ComplexDynamics.TuningShifts
import TopologyByExample.Theorems.DerivedImages
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import MLC.Frontier

/-!
# The location of shrinking copies

Tuning preserves the parameter boundary once it is known to
preserve centres. Thus every copy meets the boundary. Whenever
the diameters along an infinite word tend to zero, the parameter
it specifies must itself belong to the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric MLC

namespace TopologyByExample.Tuning

variable {T : TuningData}

/-- Any composition preserves every subset preserved by its letters. -/
theorem mapsTo_comp {A : Set M} (h : ∀ i, MapsTo (T.τ i) A A) (w : List T.P) :
    MapsTo (T.comp w) A A := by
  induction w with
  | nil => exact mapsTo_id _
  | cons i w ih => exact (h i).comp ih

/-- Preservation of centres implies preservation of the frontier for
every word, since each tuning is a continuous injection. -/
theorem comp_mem_frontier (hS : MLC.Near.Schottky)
    (h : ∀ i, MapsTo (T.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres))
    (w : List T.P) {x : M} (hx : (x : ℂ) ∈ frontier mandelbrotSet) :
    ((T.comp w x : M) : ℂ) ∈ frontier mandelbrotSet := by
  have hs : quadraticCentres ⊆ M := quadraticCentres_subset_interior.trans interior_subset
  have ht := mapsTo_derivedSet_of_subtype (f := Subtype.val ∘ T.comp w) (B := quadraticCentres)
    hs (continuous_subtypeVal.comp (T.continuous_comp w))
    (Subtype.val_injective.comp (T.comp_injective w)) (mapsTo_comp h w)
  rw [← derivedSet_quadraticCentres_of_schottky hS] at hx ⊢
  exact ht (x := x) hx

/-- A shrinking itinerary through copies meeting the boundary lands there. -/
theorem mem_frontier_of_itin {c : M} {l : ℕ → T.P} (hi : T.Itin c l)
    (hd : Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    (hm : ∀ w : List T.P, ∃ y ∈ T.copy w, (y : ℂ) ∈ frontier mandelbrotSet) :
    (c : ℂ) ∈ frontier mandelbrotSet := by
  have hf : IsClosed ((Subtype.val : M → ℂ) ⁻¹' frontier mandelbrotSet) :=
    isClosed_frontier.preimage continuous_subtypeVal
  exact mem_closed_of_tendsto_diam (z := c) (C := levels T l) hf hd
    (Eventually.of_forall fun n ↦ (isCompact_levels T l n).isBounded)
    (Eventually.of_forall hi) (Eventually.of_forall fun n ↦ hm (T.pre l n))

/-- Infinitely renormalisable parameters are boundary points when
tuning preserves centres and all infinite words shrink. -/
theorem mem_frontier_of_infRen (hS : MLC.Near.Schottky)
    (h : ∀ i, MapsTo (T.τ i) (Subtype.val ⁻¹' quadraticCentres)
      (Subtype.val ⁻¹' quadraticCentres))
    (hd : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {c : M} (hc : T.InfRen c) : (c : ℂ) ∈ frontier mandelbrotSet := by
  obtain ⟨l, hl⟩ := hc.exists_itin T
  refine mem_frontier_of_itin hl (hd l) fun w ↦ ?_
  let q : M := ⟨1 / 4, quarter_mem_M⟩
  exact ⟨T.comp w q, mem_range_self q,
    comp_mem_frontier hS h w (x := q) real_endpoints_mem_frontier_mandelbrotSet.2⟩

end TopologyByExample.Tuning
