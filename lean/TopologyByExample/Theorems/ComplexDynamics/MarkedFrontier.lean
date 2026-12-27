/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedSections
public import TopologyByExample.Theorems.ComplexDynamics.MarkedRepulsion
import TopologyByExample.Theorems.ComplexDynamics.JuliaSelectionObstruction
import TopologyByExample.Theorems.PlaneTopology.EntireCoincidences
import TopologyByExample.Theorems.FiniteOrbits
import TauCetiPlane.Analysis.Complex.Conformal.NormalFamilies

/-!
# Repelling returns are boundary events for entire markings

No continuous marking can be bounded everywhere. A single escaping
parameter guarantees that every finite return relation for an entire
marking has a countable zero set. Normality then rules out repelling
returns on the interior of the boundedness locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TauCeti

namespace TopologyByExample

variable {g : ℂ → ℂ} {c : ℂ} {m p : ℕ}

/-- An entire marking has infinite orbit at all but countably many parameters. -/
theorem countable_finite_orbits_quadraticSection (hg : Differentiable ℂ g) :
    {b | (range fun n : ℕ ↦ (quadraticMap b)^[n] (g b)).Finite}.Countable := by
  obtain ⟨a, -, ha⟩ := exists_escape_on_circle (show (2 : ℝ) < 3 by norm_num)
    hg.continuous.continuousOn
  have hi : Injective (fun n : ℕ ↦ (quadraticMap a)^[n] (g a)) := by
    by_contra h
    exact ha (finite_range_iterate_iff.mpr h).isBounded
  have hd (n : ℕ) : Differentiable ℂ (fun b ↦ (quadraticMap b)^[n] (g b)) :=
    differentiableOn_univ.mp (differentiableOn_iterate_quadraticSection hg.differentiableOn n)
  exact (countable_not_injective_of_entire hd hi).mono fun _ h ↦ finite_range_iterate_iff.mp h

/-- Parameters without any repeated point in the orbit are dense. -/
theorem dense_injective_quadraticSection (hg : Differentiable ℂ g) :
    Dense {b | Injective (fun n : ℕ ↦ (quadraticMap b)^[n] (g b))} := by
  simpa only [compl_ofPred, finite_range_iterate_iff, not_not] using
    (countable_finite_orbits_quadraticSection hg).dense_compl ℝ

/-- Uniform variation of all iterates on the interior of the
boundedness locus of an entire marking. -/
theorem equicontinuousAt_quadraticSection (hg : Differentiable ℂ g)
    (hc : c ∈ interior (quadraticSectionLocus g)) :
    EquicontinuousAt (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b)) c := by
  have hl : IsLocallyBoundedOn (fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] (g b))
      (interior (quadraticSectionLocus g)) := by
    refine isLocallyBoundedOn_def.mpr fun K hs hk ↦ ?_
    obtain ⟨R, hr⟩ := isBounded_iff_forall_norm_le.mp hk.isBounded
    refine ⟨max 2 R, fun n b hb ↦ ?_⟩
    have h : b ∈ quadraticSectionLocus g := interior_subset (hs hb)
    exact (mem_filledJuliaSet_iff.mp (show g b ∈ filledJuliaSet b from h) n).trans
      (max_le_max le_rfl (hr b hb))
  have he := hl.equicontinuousOn isOpen_interior
    (differentiableOn_iterate_quadraticSection hg.differentiableOn) c hc
  rwa [EquicontinuousWithinAt, nhdsWithin_eq_nhds.mpr (isOpen_interior.mem_nhds hc)] at he

/-- Whenever the marked point reaches a repelling cycle, the
parameter lies on the frontier of its boundedness locus. -/
theorem mem_frontier_quadraticSectionLocus_of_repelling (hg : Differentiable ℂ g)
    (hp : 0 < p) (ht : IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[m] (g c)))
    (hd : 1 < ‖deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[m] (g c))‖) :
    c ∈ frontier (quadraticSectionLocus g) := by
  have hc : c ∈ quadraticSectionLocus g := (finite_range_iterate_of_periodic hp ht).isBounded
  exact ⟨subset_closure hc, fun hi ↦
    not_equicontinuousAt_markedOrbit_of_repelling (dense_injective_quadraticSection hg) hp ht hd
      (equicontinuousAt_quadraticSection hg hi)⟩

end TopologyByExample
