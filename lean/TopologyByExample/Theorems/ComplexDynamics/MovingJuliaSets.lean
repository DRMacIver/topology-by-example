/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeriodicPreimages
public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.StableBoundedOrbits
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Lower semicontinuity of frontiers of bounded orbits

A neighbourhood of a Julia point contains a preimage of a periodic
point as soon as the backward saturation of some periodic set is
nontrivial. Persistence of this finite equation supplies a point
with bounded orbit in every nearby fibre. A nearby escaping point
then forces the Julia sets themselves to meet the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {F : X → ℂ → ℂ} {V : Set ℂ}

/-- For a jointly continuous family of entire maps with compact
bounded-orbit sets it is open to have a specified finite return
somewhere in a given open set. -/
theorem isOpen_setOf_periodicPreimages_inter_nonempty (hc : Continuous (uncurry F))
    (hd : ∀ x, Differentiable ℂ (F x)) (hk : ∀ x, IsCompact (boundedOrbitSet (F x)))
    (n : ℕ) {p : ℕ} (hp : 0 < p) (hv : IsOpen V) :
    IsOpen {x | (periodicPreimages (F x) n p ∩ V).Nonempty} := by
  let g := fun x z ↦ (F x)^[p + n] z - (F x)^[n] z
  have he (x : X) (z : ℂ) : z ∈ periodicPreimages (F x) n p ↔ g x z = 0 :=
    mem_periodicPreimages_iff.trans sub_eq_zero.symm
  have hs : {x | (periodicPreimages (F x) n p ∩ V).Nonempty} =
      {x | ∃ z ∈ V, g x z = 0} := by
    ext x
    exact ⟨fun ⟨z, hz, hz'⟩ ↦ ⟨z, hz', (he x z).mp hz⟩,
      fun ⟨z, hz, hz'⟩ ↦ ⟨z, (he x z).mpr hz', hz⟩⟩
  rw [hs]
  refine isOpen_setOf_exists_zero
    ((continuous_iterate_family hc (p + n)).sub (continuous_iterate_family hc n))
    (fun x ↦ ((hd x).iterate _).sub ((hd x).iterate _)) ?_ hv
  intro x
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).mp (hk x).ne_univ
  exact ⟨z, fun h ↦ hz (periodicPreimages_subset_boundedOrbitSet _ n hp ((he x z).mpr h))⟩

/-- Lower semicontinuity of the Julia sets. In addition to the
compactness and continuity conditions we require two distinct
eventually periodic points in every fibre. -/
theorem isOpen_setOf_frontier_boundedOrbitSet_inter_nonempty (hS : MLC.Near.Schottky)
    (hc : Continuous (uncurry F)) (hd : ∀ x, Differentiable ℂ (F x))
    (hk : ∀ x, IsCompact (boundedOrbitSet (F x)))
    (he : ∀ z, IsClosed {x | z ∈ boundedOrbitSet (F x)})
    (hp : ∀ x, ∃ p : ℕ, 0 < p ∧ (backwardSaturation (F x) (ptsOfPeriod (F x) p)).Nontrivial)
    (hv : IsOpen V) :
    IsOpen {x | (frontier (boundedOrbitSet (F x)) ∩ V).Nonempty} := by
  refine isOpen_setOf_frontier_inter_nonempty he ?_ hv
  rintro x U hu ⟨z, hz, hzu⟩
  obtain ⟨p, hpos, hper⟩ := hp x
  have hcl := frontier_subset_closure_backwardSaturation hS (hd x) (hk x).isClosed hper hz
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hcl U hu hzu
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hw'
  have ho := isOpen_setOf_periodicPreimages_inter_nonempty hc hd hk n hpos hu
  filter_upwards [ho.mem_nhds (show (periodicPreimages (F x) n p ∩ U).Nonempty
    from ⟨w, hn, hw⟩)] with y hy
  obtain ⟨v, hv', hvu⟩ := hy
  exact ⟨v, periodicPreimages_subset_boundedOrbitSet _ n hpos hv', hvu⟩

end TopologyByExample
