/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticLocalObstruction
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Theorems.Connectedness
import TauCetiPlane.Topology.LocallyConnected

/-!
# Images of paths in a non-locally connected Julia set

Continuous images of compact locally connected spaces are locally
connected. For a non-locally connected quadratic Julia set these
images are nowhere dense. Even a countable family of such images
misses a dense set of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {c : ℂ}

/-- A compact locally connected space has nowhere dense image under
every continuous map into a non-locally connected quadratic Julia set. -/
theorem isNowhereDense_range_juliaSet (hc : ¬ LocallyConnectedSpace (juliaSet c))
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [LocallyConnectedSpace X]
    {f : X → juliaSet c} (hf : Continuous f) :
    IsNowhereDense (range f) := by
  have : LocallyConnectedSpace (range f) :=
    TauCeti.locallyConnectedSpace_of_continuous_surjective
      hf.rangeFactorization rangeFactorization_surjective
  exact (isCompact_range hf).isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_of_locallyConnected_juliaSubset hc _)

/-- Even a countable collection of these images leaves a dense subset
of the Julia set uncovered. -/
theorem dense_avoid_ranges_juliaSet (hc : ¬ LocallyConnectedSpace (juliaSet c))
    {ι : Type*} [Countable ι] {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, LocallyConnectedSpace (X i)]
    {f : ∀ i, X i → juliaSet c} (hf : ∀ i, Continuous (f i)) :
    Dense {z : juliaSet c | ∀ i, z ∉ range (f i)} := by
  have : CompactSpace (juliaSet c) := isCompact_iff_compactSpace.mp (isCompact_juliaSet c)
  have h (i : ι) := isClosed_isNowhereDense_iff_compl.mp
    ⟨(isCompact_range (hf i)).isClosed, isNowhereDense_range_juliaSet hc (hf i)⟩
  exact (dense_iInter_of_isOpen (fun i ↦ (h i).1) (fun i ↦ (h i).2)).mono
    fun _ hx i ↦ mem_iInter.mp hx i

/-- In particular countably many paths cannot cover such a Julia set,
or even any nonempty relatively open subset. -/
theorem dense_avoid_paths_juliaSet (hc : ¬ LocallyConnectedSpace (juliaSet c))
    {ι : Type*} [Countable ι] (γ : ι → C(unitInterval, juliaSet c)) :
    Dense {z : juliaSet c | ∀ i, z ∉ range (γ i)} := by
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  exact dense_avoid_ranges_juliaSet hc (X := fun _ ↦ unitInterval)
    (f := fun i ↦ γ i) (fun i ↦ (γ i).continuous)

end TopologyByExample
