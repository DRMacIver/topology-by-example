/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.JuliaPlaneMotion
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticJordanLocus
public import TopologyByExample.Theorems.PlaneTopology.QuasicircleGeometry
import TopologyByExample.Theorems.ComplexDynamics.QuarterCusp
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples

/-!
# The quasicircles in the quadratic Julia family

The open main cardioid is one stable component. Motion from
zero therefore gives the quasicircles there. The only other
Jordan curve in the family is the parabolic example at one
quarter, where the cusp obstructs bounded turning.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- The Julia dynamics on the open main cardioid are ambiently
quasiconformally conjugate to squaring on the circle. -/
theorem quasiconformallyConjugateJulia_zero_of_mem_mainCardioid
    (hc : c ∈ mainCardioidMap '' ball 0 1) : QuasiconformallyConjugateJulia 0 c := by
  rw [← connectedComponentIn_interior_mandelbrotSet_zero] at hc
  exact quasiconformallyConjugateJulia_of_mem_component zero_mem_interior_mandelbrotSet hc

/-- A Julia set is a quasicircle precisely on the open main cardioid. -/
theorem isQuasicircle_juliaSet_iff :
    IsQuasicircle (juliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 := by
  constructor
  · intro h
    exact (isJordanCurve_juliaSet_iff_cardioid_or_cusp.mp h.isJordanCurve).resolve_right
      (fun he ↦ not_isBoundedTurning_juliaSet_quarter (he ▸ h.isBoundedTurning))
  · intro hc
    obtain ⟨K, e, hk, he⟩ := quasiconformallyConjugateJulia_zero_of_mem_mainCardioid hc
    exact ⟨K, e, hk, by rw [← juliaSet_zero, he.image]⟩

/-- The closed quasidiscs in the filled Julia family have exactly
the same parameter locus. -/
theorem isClosedQuasidisc_filledJuliaSet_iff :
    IsClosedQuasidisc (filledJuliaSet c) ↔ c ∈ mainCardioidMap '' ball 0 1 :=
  ⟨fun h ↦ isQuasicircle_juliaSet_iff.mp h.isQuasicircle_frontier,
    fun h ↦ (isQuasicircle_juliaSet_iff.mpr h).isClosedQuasidisc
      (isCompact_filledJuliaSet c) (isConnected_compl_filledJuliaSet c).isPreconnected⟩

/-- For the quadratic family a quasiconformal circle parametrisation
can always be chosen to conjugate squaring to the polynomial. -/
theorem quasiconformallyConjugateJulia_zero_iff :
    QuasiconformallyConjugateJulia 0 c ↔ IsQuasicircle (juliaSet c) := by
  refine ⟨?_, fun h ↦ quasiconformallyConjugateJulia_zero_of_mem_mainCardioid
    (isQuasicircle_juliaSet_iff.mp h)⟩
  rintro ⟨K, e, hk, he⟩
  exact ⟨K, e, hk, by rw [← juliaSet_zero, he.image]⟩

/-- In this family one can test bounded turning of a Jordan curve
on the filled side as well as on its boundary. -/
theorem isQuasicircle_juliaSet_iff_boundedTurning :
    IsQuasicircle (juliaSet c) ↔
      IsJordanCurve (juliaSet c) ∧ IsBoundedTurning (filledJuliaSet c) := by
  rw [isQuasicircle_juliaSet_iff]
  refine ⟨fun hc ↦ ⟨(isQuasicircle_juliaSet_iff.mpr hc).isJordanCurve,
    (isClosedQuasidisc_filledJuliaSet_iff.mpr hc).isBoundedTurning⟩, ?_⟩
  rintro ⟨hj, ht⟩
  exact (isJordanCurve_juliaSet_iff_cardioid_or_cusp.mp hj).resolve_right
    (fun he ↦ not_isBoundedTurning_filledJuliaSet_quarter (he ▸ ht))

/-- The corresponding test using only the Julia set. -/
theorem isQuasicircle_juliaSet_iff_jordan_boundedTurning :
    IsQuasicircle (juliaSet c) ↔ IsJordanCurve (juliaSet c) ∧ IsBoundedTurning (juliaSet c) :=
  ⟨fun h ↦ ⟨h.isJordanCurve, h.isBoundedTurning⟩, fun h ↦
    isQuasicircle_juliaSet_iff_boundedTurning.mpr ⟨h.1, isBoundedTurning_of_frontier
      (isCompact_filledJuliaSet c).isClosed h.2⟩⟩

end TopologyByExample
