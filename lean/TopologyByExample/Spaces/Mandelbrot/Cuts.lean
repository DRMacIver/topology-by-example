/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotBoundary
public import TopologyByExample.Spaces.Mandelbrot.Separators
public import TopologyByExample.Theorems.PlaneTopology.PlanarCuts
import TopologyByExample.Theorems.PlaneTopology.RealCuts
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TopologyByExample.Spaces.Mandelbrot.LocalConnectivity

/-!
# Real cut points of the Mandelbrot set

Reflection and the absence of bounded holes force a real boundary
point between the two tips of the real trace to separate the tips.
The same point disconnects the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

attribute [local instance] locallyConnectedSpace_mandelbrotSet

/-- No connected subset of the punctured space containing the left
endpoint can also contain the cusp. -/
theorem mandelbrot_real_separation {t : ℝ} (ht : t ∈ Ioo (-2 : ℝ) (1 / 4))
    (hf : (t : ℂ) ∈ frontier mandelbrotSet) :
    (1 / 4 : ℂ) ∉ connectedComponentIn (mandelbrotSet \ {(t : ℂ)}) (-2) := by
  have := MandelbrotSet.compactSpace
  simpa only [Complex.ofReal_div, Complex.ofReal_one, Complex.ofReal_neg, Complex.ofReal_ofNat]
    using notMem_connectedComponentIn_sdiff_real filledHull_mandelbrotSet.subset
      conj_mem_mandelbrotSet
      (ofReal_mem_mandelbrotSet_iff.mpr (left_mem_Icc.mpr (ht.1.trans ht.2).le)) ht hf

/-- Every real frontier parameter strictly between the endpoints
disconnects the Mandelbrot set. -/
theorem not_isPreconnected_mandelbrotSet_sdiff_real {t : ℝ}
    (ht : t ∈ Ioo (-2 : ℝ) (1 / 4)) (hf : (t : ℂ) ∈ frontier mandelbrotSet) :
    ¬IsPreconnected (mandelbrotSet \ {(t : ℂ)}) := by
  have := MandelbrotSet.compactSpace
  exact not_isPreconnected_sdiff_real filledHull_mandelbrotSet.subset conj_mem_mandelbrotSet
    (ofReal_mem_mandelbrotSet_iff.mpr (left_mem_Icc.mpr (ht.1.trans ht.2).le))
    (ofReal_mem_mandelbrotSet_iff.mpr (right_mem_Icc.mpr (ht.1.trans ht.2).le)) ht hf

/-- Deleting a point disconnects the Mandelbrot set if and only if it
disconnects the boundary. -/
theorem isPreconnected_mandelbrotBoundary_sdiff_iff (p : ℂ) :
    IsPreconnected (frontier mandelbrotSet \ {p}) ↔
      IsPreconnected (mandelbrotSet \ {p}) :=
  isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl
    isCompact_mandelbrotSet isConnected_compl_mandelbrotSet.isPreconnected p

/-- There are real cut points arbitrarily close to the left endpoint. -/
theorem exists_tendsto_mandelbrot_cut_points :
    ∃ t : ℕ → ℝ, Tendsto t atTop (𝓝 (-2)) ∧ ∀ n,
      -2 < t n ∧ (t n : ℂ) ∈ frontier mandelbrotSet ∧
      ¬IsPreconnected (mandelbrotSet \ {(t n : ℂ)}) ∧
      ¬IsPreconnected (frontier mandelbrotSet \ {(t n : ℂ)}) := by
  obtain ⟨t, ht, hf, hl⟩ := exists_tendsto_real_mandelbrot_boundary
  refine ⟨t, hl, fun n ↦ ?_⟩
  have h := not_isPreconnected_mandelbrotSet_sdiff_real
    (t := t n) ⟨(ht n).1, (ht n).2.trans_lt (by norm_num)⟩ (hf n)
  exact ⟨(ht n).1, hf n, h, (isPreconnected_mandelbrotBoundary_sdiff_iff _).not.mpr h⟩

/-- The Mandelbrot set has cut points. -/
theorem MandelbrotSet.hasCutPoint : HasCutPoint MandelbrotSet := by
  obtain ⟨t, -, ht⟩ := exists_tendsto_mandelbrot_cut_points
  exact (hasCutPoint_iff_exists_not_isPreconnected isConnected_mandelbrotSet.isPreconnected).mpr
    ⟨_, (ht 0).2.2.1⟩

/-- The boundary of the Mandelbrot set has cut points. -/
theorem MandelbrotBoundary.hasCutPoint : HasCutPoint MandelbrotBoundary :=
  (hasCutPoint_frontier_iff isCompact_mandelbrotSet isConnected_mandelbrotSet.isPreconnected
    isConnected_compl_mandelbrotSet.isPreconnected).mpr MandelbrotSet.hasCutPoint

end TopologyByExample
