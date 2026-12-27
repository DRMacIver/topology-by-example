/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MarkedLanding
public import TopologyByExample.Theorems.PlaneTopology.OpenZeroProjections
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters

/-!
# Lower semicontinuity of marked boundaries

The marking may vary continuously in an arbitrary topological space,
provided each marking is entire. Finite repelling return equations
persist in every open set. This suffices for lower semicontinuity
of the whole frontier, by density of short repelling landings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {g : X → ℂ → ℂ} {U : Set ℂ}

/-- The existence of a marked repelling return with specified times
somewhere in an open set of parameters is an open condition on the mark. -/
theorem isOpen_setOf_exists_marked_repelling_return (hc : Continuous (uncurry g))
    (hd : ∀ x, Differentiable ℂ (g x)) {p : ℕ} (hp : 0 < p) (n : ℕ) (hu : IsOpen U) :
    IsOpen {x | ∃ c ∈ U, IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[n] (g x c)) ∧
      1 < ‖deriv ((quadraticMap c)^[p]) ((quadraticMap c)^[n] (g x c))‖} := by
  let F (j : ℕ) (x : X) (c : ℂ) := (quadraticMap c)^[j] (g x c)
  have hF (j : ℕ) : Continuous (uncurry (F j)) :=
    continuous_iterate_quadraticMap continuous_snd hc j
  have hD (j : ℕ) (x : X) : Differentiable ℂ (F j x) :=
    differentiableOn_univ.mp (differentiableOn_iterate_quadraticSection
      (hd x).differentiableOn j)
  let f := fun x c ↦ F (p + n) x c - F n x c
  have hn (x : X) : ∃ c, f x c ≠ 0 := by
    obtain ⟨c, hi⟩ := (dense_injective_quadraticSection (hd x)).nonempty
    exact ⟨c, sub_ne_zero.mpr (fun h ↦ (show p + n ≠ n by omega) (hi h))⟩
  have ho := isOpen_setOf_exists_zero_in (f := f) ((hF _).sub (hF _))
    (fun x ↦ (hD _ x).sub (hD _ x)) hn
    ((hu.preimage continuous_snd).inter (isOpen_lt (continuous_const (y := (1 : ℝ)))
      (continuous_deriv_iterate_quadraticMap continuous_snd (hF n) p).norm))
  have he (x : X) (c : ℂ) :
      f x c = 0 ↔ IsPeriodicPt (quadraticMap c) p ((quadraticMap c)^[n] (g x c)) := by
    simp only [f, F, sub_eq_zero, iterate_add_apply]
    rfl
  convert ho using 1
  ext x
  exact ⟨fun ⟨c, hu, ht, hr⟩ ↦ ⟨c, ⟨hu, hr⟩, (he x c).mpr ht⟩,
    fun ⟨c, ⟨hu, hr⟩, ht⟩ ↦ ⟨c, hu, (he x c).mp ht, hr⟩⟩

/-- Short marked repelling landings persist under perturbations of the mark. -/
theorem isOpen_setOf_quadraticShortLanding_inter_nonempty (hc : Continuous (uncurry g))
    (hd : ∀ x, Differentiable ℂ (g x)) (hu : IsOpen U) :
    IsOpen {x | (quadraticShortLanding (g x) ∩ U).Nonempty} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨c, ⟨n, he⟩, hcu⟩
  have ho := isOpen_setOf_exists_marked_repelling_return hc hd two_pos n hu
  filter_upwards [ho.mem_nhds (show x ∈ _ from ⟨c, hcu, he⟩)] with y hy
  obtain ⟨a, ha, ht⟩ := hy
  exact ⟨a, ⟨n, ht⟩, ha⟩

/-- Lower semicontinuity of the frontier for continuous families of entire marks. -/
theorem isOpen_setOf_frontier_quadraticSectionLocus_inter_nonempty
    (hc : Continuous (uncurry g)) (hd : ∀ x, Differentiable ℂ (g x)) (hu : IsOpen U) :
    IsOpen {x | (frontier (quadraticSectionLocus (g x)) ∩ U).Nonempty} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨c, hf, hcu⟩
  obtain ⟨b, hb, hr, -⟩ := exists_nearby_quadraticShortLanding_ne (hd x) hf (hu.mem_nhds hcu)
  have ho := isOpen_setOf_quadraticShortLanding_inter_nonempty hc hd hu
  filter_upwards [ho.mem_nhds (show x ∈ _ from ⟨b, hr, hb⟩)] with y hy
  exact hy.mono (inter_subset_inter (quadraticShortLanding_subset_frontier (hd y)) Subset.rfl)

/-- In particular every open set meeting the marked boundary continues
to do so as the starting point moves. -/
theorem isOpen_setOf_frontier_markedMandelbrotSet_inter_nonempty (hu : IsOpen U) :
    IsOpen {z : ℂ | (frontier (markedMandelbrotSet z) ∩ U).Nonempty} :=
  isOpen_setOf_frontier_quadraticSectionLocus_inter_nonempty
    (g := fun z _ ↦ z) continuous_fst differentiable_const hu

end TopologyByExample
