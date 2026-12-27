/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBranches
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
public import TopologyByExample.Theorems.TotallyDisconnectedInterior
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts
import TauCetiPlane.Analysis.Complex.Conformal.RiemannMapping.Existence

/-!
# The connectedness locus and the escaping case

A quadratic with escaping critical point admits a simply connected
trap. Its two inverse branches identify its Julia set with the space
of binary sequences, carrying the dynamics to the one-sided shift.
Consequently both definitions of the connectedness locus, using Julia
sets or filled Julia sets, agree with the critical orbit definition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti

namespace TopologyByExample

variable {c : ℂ}

/-- The full two-symbol shift models the dynamics of every quadratic
with escaping critical point. -/
theorem exists_conjugacy_filledJuliaSet_of_notMem (hc : c ∉ mandelbrotSet) :
    ∃ e : filledJuliaSet c ≃ₜ (ℕ → Bool), ∀ x n, e (filledJuliaMap c x) n = e x (n + 1) := by
  obtain ⟨U, h⟩ := exists_quadraticTrap hc
  have hsc := isSimplyConnected_of_filledHull_subset h.isOpen h.isConnected h.full
  have hcu : c ∉ U := fun hc ↦ h.avoids (subset_closure hc)
  have hne : U ≠ univ := fun hu ↦ hcu (hu.symm ▸ mem_univ c)
  obtain ⟨p, hp, hd, hi, _⟩ := exists_bijOn_ball_differentiableOn_invFunOn h.isOpen hsc hne
  obtain ⟨s, hs, hi'⟩ := exists_inverse_quadraticMap h.isOpen hsc hcu
  exact h.exists_conjugacy hp hd hi hs fun _ hx ↦ eq_sub_of_add_eq (hi' hx)

/-- The bounded points are totally disconnected if the critical point escapes. -/
theorem isTotallyDisconnected_filledJuliaSet_of_notMem (hc : c ∉ mandelbrotSet) :
    IsTotallyDisconnected (filledJuliaSet c) := by
  obtain ⟨e, _⟩ := exists_conjugacy_filledJuliaSet_of_notMem hc
  exact isTotallyDisconnected_of_embedding e.isEmbedding

/-- Every bounded point of an escaping quadratic belongs to its Julia set. -/
theorem juliaSet_eq_filledJuliaSet_of_notMem (hc : c ∉ mandelbrotSet) :
    juliaSet c = filledJuliaSet c := by
  rw [juliaSet, frontier, (isCompact_filledJuliaSet c).isClosed.closure_eq,
    interior_eq_empty_of_isTotallyDisconnected (isTotallyDisconnected_filledJuliaSet_of_notMem hc),
    sdiff_empty]

/-- Every escaping quadratic has a Cantor Julia set. -/
theorem homeomorph_cantor_of_notMem (hc : c ∉ mandelbrotSet) :
    Nonempty (juliaSet c ≃ₜ (ℕ → Bool)) := by
  rw [juliaSet_eq_filledJuliaSet_of_notMem hc]
  exact ⟨(exists_conjugacy_filledJuliaSet_of_notMem hc).choose⟩

/-- The Mandelbrot set is the connectedness locus of the filled Julia sets. -/
theorem isConnected_filledJuliaSet_iff : IsConnected (filledJuliaSet c) ↔ c ∈ mandelbrotSet := by
  refine ⟨fun h ↦ Classical.byContradiction fun hc ↦ ?_, isConnected_filledJuliaSet_of_mem⟩
  exact (nontrivial_filledJuliaSet c).not_subsingleton
    (isTotallyDisconnected_filledJuliaSet_of_notMem hc _ Subset.rfl h.isPreconnected)

/-- The Mandelbrot set is the connectedness locus of the Julia sets. -/
theorem isConnected_juliaSet_iff : IsConnected (juliaSet c) ↔ c ∈ mandelbrotSet :=
  isConnected_juliaSet_iff_filledJuliaSet.trans isConnected_filledJuliaSet_iff

end TopologyByExample
