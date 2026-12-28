/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaPullbacks
import TopologyByExample.Theorems.PlaneTopology.RealCuts
import TopologyByExample.Theorems.PlaneTopology.FrontierPuncture
import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains

/-!
# Real Julia points as cut points

For a real parameter in the connectedness locus, the real trace of
the filled Julia set is an interval. A Julia point strictly between
its endpoints separates them, provided the filled set is locally
connected. The same cut also disconnects the Julia set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti
open scoped ComplexConjugate

namespace TopologyByExample

/-- Complex conjugation maps the filled set to the filled set of the
conjugate parameter. -/
theorem mapsTo_conj_filledJuliaSet (c : ℂ) :
    MapsTo conj (filledJuliaSet c) (filledJuliaSet (conj c)) := by
  have h : Semiconj conj (quadraticMap c) (quadraticMap (conj c)) := by
    intro x
    change conj (x ^ 2 + c) = conj x ^ 2 + conj c
    rw [map_add, map_pow]
  intro z hz
  apply mem_filledJuliaSet_iff.mpr
  intro n
  rw [← h.iterate_right n z, Complex.norm_conj, Complex.norm_conj]
  exact mem_filledJuliaSet_iff.mp hz n

/-- Reflection preserves a real quadratic's filled Julia set. -/
theorem mapsTo_conj_filledJuliaSet_ofReal (c : ℝ) :
    MapsTo conj (filledJuliaSet c) (filledJuliaSet c) := by
  simpa only [Complex.conj_ofReal] using mapsTo_conj_filledJuliaSet c

/-- Every quadratic filled Julia set contains its filled hull. -/
theorem filledHull_filledJuliaSet (c : ℂ) : filledHull (filledJuliaSet c) = filledJuliaSet c :=
  filledHull_eq_of_isPreconnected_compl (isCompact_filledJuliaSet c).isBounded
    (isConnected_compl_filledJuliaSet c).isPreconnected

variable {c x : ℝ} [LocallyConnectedSpace (filledJuliaSet c)]

/-- Real interior points of the trace which lie on the Julia set are
cut points of the filled set and of the Julia set itself. -/
theorem not_isPreconnected_sdiff_realJulia (hc : (c : ℂ) ∈ mandelbrotSet)
    (hx : x ∈ Ioo (-realJuliaRadius c) (realJuliaRadius c)) (hj : (x : ℂ) ∈ juliaSet c) :
    ¬IsPreconnected (filledJuliaSet c \ {(x : ℂ)}) ∧
      ¬IsPreconnected (juliaSet c \ {(x : ℂ)}) := by
  have : CompactSpace (filledJuliaSet c) :=
    isCompact_iff_compactSpace.mp (isCompact_filledJuliaSet c)
  have hsub := (isCompact_filledJuliaSet c).isClosed.frontier_subset
  obtain ⟨hl, hr⟩ := endpoints_mem_juliaSet hc
  rw [← Complex.ofReal_neg] at hl
  have h := not_isPreconnected_sdiff_real (filledHull_filledJuliaSet c).subset
    (mapsTo_conj_filledJuliaSet_ofReal c) (hsub hl) (hsub hr) hx hj
  exact ⟨h, mt (isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl
    (isCompact_filledJuliaSet c) (isConnected_compl_filledJuliaSet c).isPreconnected _).mp h⟩

/-- Preimages of the smaller fixed point form an increasing sequence of
cut points after the first period doubling. -/
theorem realJuliaPreimage_cuts (hm : (c : ℂ) ∈ mandelbrotSet) (hc : c < -3 / 4) (n : ℕ) :
    ¬IsPreconnected (filledJuliaSet c \ {(realJuliaPreimage c n : ℂ)}) ∧
      ¬IsPreconnected (juliaSet c \ {(realJuliaPreimage c n : ℂ)}) :=
  not_isPreconnected_sdiff_realJulia hm (realJuliaPreimage_mem hc n).1
    (realJuliaPreimage_mem hc n).2

end TopologyByExample
