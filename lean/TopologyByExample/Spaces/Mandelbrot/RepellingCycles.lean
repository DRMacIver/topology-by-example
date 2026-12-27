/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.ResidualInterior
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticProjections
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticNeutral
import TopologyByExample.Theorems.ComplexDynamics.QuadraticRepulsion

/-!
# Generic repulsion on the Mandelbrot boundary

For each fixed period the absence of nonrepelling cycles is
open. Misiurewicz parameters witness density on the boundary
simultaneously for every period. The Cremer parameters, though
dense there, consequently form a meagre set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

/-- Quadratic parameters at which all finite periodic points repel. -/
def quadraticRepellingSet : Set ℂ :=
  {c | ∀ p : ℕ, 0 < p → ∀ z, IsPeriodicPt (quadraticMap c) p z →
    1 < ‖deriv ((quadraticMap c)^[p]) z‖}

/-- Requiring every finite periodic point to repel gives a Gδ condition. -/
theorem isGδ_quadraticRepellingSet : IsGδ quadraticRepellingSet := by
  unfold quadraticRepellingSet
  rw [ofPred_forall]
  refine IsGδ.iInter fun p ↦ ?_
  rw [ofPred_forall]
  exact IsGδ.iInter_of_isOpen fun hp ↦ isOpen_setOf_forall_periodic_repelling hp

/-- No Cremer parameter belongs to the repelling locus. -/
theorem disjoint_quadraticRepellingSet_quadraticCremerSet :
    Disjoint quadraticRepellingSet quadraticCremerSet := by
  apply disjoint_left.mpr
  rintro c hc ⟨p, hp, z, -, hz, he, -⟩
  exact (hc p hp z hz).ne he.symm

/-- A generic parameter on the whole boundary has only repelling cycles. -/
theorem MandelbrotBoundary.residual_repelling :
    ∀ᶠ c : MandelbrotBoundary in residual _, c.val ∈ quadraticRepellingSet := by
  apply residual_of_dense_Gδ (isGδ_quadraticRepellingSet.preimage
    (continuous_subtypeVal : Continuous (Subtype.val : MandelbrotBoundary → ℂ)))
  exact dense_misiurewicz.mono fun _ h _ hp _ hz ↦ one_lt_norm_deriv_of_misiurewicz h hp hz

/-- A meagreness conclusion in the boundary topology. -/
theorem MandelbrotBoundary.isMeagre_cremer :
    IsMeagre {c : MandelbrotBoundary | c.val ∈ quadraticCremerSet} :=
  residual_repelling.mono fun _ h ↦
    disjoint_left.mp disjoint_quadraticRepellingSet_quadraticCremerSet h

end TopologyByExample
