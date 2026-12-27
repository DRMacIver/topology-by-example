/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShrinkingPreimages
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Equicontinuity

/-!
# Sensitivity from shrinking inverse images

For a locally connected ambient space, iterates cannot be equicontinuous
at a non-isolated point whose trajectory stays in a region with shrinking
inverse images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample.ShrinkingPreimagesOn

variable {X : Type*} [MetricSpace X] [LocallyConnectedSpace X]
  {f : X → X} {K : Set X} {r : ℝ}

/-- A point of equicontinuity with orbit in the target is isolated. -/
theorem isOpen_singleton_of_equicontinuousAt (h : ShrinkingPreimagesOn f K r)
    (hr : 0 < r) {x : X} (hx : ∀ n : ℕ, f^[n] x ∈ K)
    (he : EquicontinuousAt (fun n : ℕ ↦ f^[n]) x) : IsOpen ({x} : Set X) := by
  obtain ⟨V, hv, ho, hm, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    inferInstance x _ (Metric.equicontinuousAt_iff_right.mp he r hr)
  have hmap (n : ℕ) : MapsTo (f^[n]) V (ball (f^[n] x) r) := by
    intro y hy
    rw [mem_ball, dist_comm]
    exact hv hy n
  have hs : V.Subsingleton := fun _ hy _ hz ↦ _root_.dist_eq_zero.mp
    (h.dist_eq_zero hc.isPreconnected (fun n ↦ ⟨_, hx n, hmap n⟩) hy hz)
  rwa [← (subsingleton_iff_singleton hm).mp hs]

/-- If the iterates are equicontinuous on the interior of a forward
invariant subset of the target, the interior is empty unless the ambient
space has isolated points. -/
theorem interior_eq_empty_of_equicontinuousOn [∀ x : X, NeBot (𝓝[≠] x)]
    (h : ShrinkingPreimagesOn f K r) (hr : 0 < r)
    {A : Set X} (ha : A ⊆ K) (hf : MapsTo f A A)
    (he : EquicontinuousOn (fun n : ℕ ↦ f^[n]) (interior A)) : interior A = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hx' : ∀ n : ℕ, f^[n] x ∈ K := fun n ↦ ha (hf.iterate n (interior_subset hx))
  have h' := he x hx
  rw [EquicontinuousWithinAt, nhdsWithin_eq_nhds.mpr (isOpen_interior.mem_nhds hx)] at h'
  exact (NeBot.ne (inferInstance : NeBot (𝓝[≠] x))) ((isOpen_singleton_iff_punctured_nhds x).mp
    (h.isOpen_singleton_of_equicontinuousAt hr hx' h'))

end TopologyByExample.ShrinkingPreimagesOn
