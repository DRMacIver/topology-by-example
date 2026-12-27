/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Bounded orbits of return maps

A compact set containing every return at multiples of a fixed period
gives a compact set containing the full orbit, using only continuity
of the self-map. In a proper metric space the bounded orbit set is
therefore unchanged on passing to any positive iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Bornology

namespace TopologyByExample

variable {X : Type*} [PseudoMetricSpace X] {f : X → X} {p : ℕ} {x : X} {S : Set X}

/-- Compact containment along one arithmetic progression of positive
step suffices for boundedness. -/
theorem mem_boundedOrbitSet_of_compact_returns (hf : Continuous f) (hp : 0 < p)
    (hs : IsCompact S) (h : ∀ n : ℕ, (f^[p])^[n] x ∈ S) : x ∈ boundedOrbitSet f := by
  have hb : IsBounded (⋃ i ∈ Iio p, f^[i] '' S) :=
    (isBounded_biUnion (finite_Iio p)).mpr fun i _ ↦ (hs.image (hf.iterate i)).isBounded
  apply hb.subset
  rintro _ ⟨n, rfl⟩
  refine mem_iUnion₂.mpr ⟨n % p, Nat.mod_lt n hp, _, h (n / p), ?_⟩
  rw [← iterate_mul, ← iterate_add_apply, Nat.mod_add_div]

/-- A compact set carried into itself by any positive iterate contains
only points with bounded orbits. -/
theorem subset_boundedOrbitSet_of_mapsTo_iterate (hf : Continuous f) (hp : 0 < p)
    (hs : IsCompact S) (h : MapsTo (f^[p]) S S) : S ⊆ boundedOrbitSet f :=
  fun _ hx ↦ mem_boundedOrbitSet_of_compact_returns hf hp hs fun n ↦ h.iterate n hx

/-- For a continuous self-map of a proper metric space, passing to a
positive iterate preserves the set of points with bounded orbits. -/
theorem boundedOrbitSet_iterate [ProperSpace X] (hf : Continuous f) (hp : 0 < p) :
    boundedOrbitSet (f^[p]) = boundedOrbitSet f := by
  ext x
  constructor
  · intro hx
    have hb : IsBounded (range fun n : ℕ ↦ (f^[p])^[n] x) := hx
    exact mem_boundedOrbitSet_of_compact_returns hf hp hb.isCompact_closure fun n ↦
      subset_closure ⟨n, rfl⟩
  · intro hx
    have hb : IsBounded (range fun n : ℕ ↦ f^[n] x) := hx
    apply hb.subset
    rintro _ ⟨n, rfl⟩
    exact ⟨p * n, congrFun (iterate_mul _ _ _) _⟩

end TopologyByExample
