/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BackwardSaturation
public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoincidences

/-!
# Inverse images near the boundary of the bounded orbit set

Schottky's theorem implies density on the boundary of any
backward orbit with at least two distinct points. No assertion
about the behaviour at infinity is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {f : ℂ → ℂ} {T : Set ℂ}

/-- If an entire function has a closed bounded-orbit locus,
every backward saturation with two distinct points accumulates
on the whole frontier of that locus. -/
theorem frontier_subset_closure_backwardSaturation (hS : MLC.Near.Schottky)
    (hd : Differentiable ℂ f) (hk : IsClosed (boundedOrbitSet f))
    (hn : (backwardSaturation f T).Nontrivial) :
    frontier (boundedOrbitSet f) ⊆ closure (backwardSaturation f T) := by
  obtain ⟨a, ha, b, hb, hab⟩ := hn
  intro x hx
  refine mem_closure_of_frontier_boundedLocus (F := fun n : ℕ ↦ f^[n]) (x := x) hS
    univ_mem (fun n ↦ (hd.iterate n).differentiableOn) (a := fun _ ↦ a) (b := fun _ ↦ b)
    (differentiableOn_const a) (differentiableOn_const b) (fun _ _ ↦ hab.symm)
    ?_ (hk.frontier_subset hx) hx
  intro y _ n h
  apply backwardSaturation_subset_of_subset (f := f) (s := backwardSaturation f T) Subset.rfl
  refine mem_backwardSaturation.mpr ⟨n, ?_⟩
  exact h.elim (fun he ↦ he.symm ▸ ha) fun he ↦ he.symm ▸ hb

/-- For a region contained in the bounded orbit set, the full
backward saturation has the whole Julia set in its frontier. -/
theorem frontier_subset_frontier_backwardSaturation (hS : MLC.Near.Schottky)
    (hd : Differentiable ℂ f) (hk : IsClosed (boundedOrbitSet f))
    (hn : (backwardSaturation f T).Nontrivial) (hs : T ⊆ boundedOrbitSet f) :
    frontier (boundedOrbitSet f) ⊆ frontier (backwardSaturation f T) :=
  fun _ hx ↦ ⟨frontier_subset_closure_backwardSaturation hS hd hk hn hx,
    fun hi ↦ hx.2 (interior_mono (backwardSaturation_subset_boundedOrbitSet hs) hi)⟩

end TopologyByExample
