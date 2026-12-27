/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.MetricSpace.Pseudo.Basic

/-!
# Eventual approximation of a compact set

A property holding eventually at each point of a dense set need not
hold uniformly there. It does eventually hold at a finite net for any
compact subset of the closure. This applies in particular to escape
from a fixed bounded region near a boundary of bounded orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Metric

namespace TopologyByExample

variable {X ι : Type*} [PseudoMetricSpace X] {K D : Set X} {r : ℝ}

/-- A compact set can be approximated by finitely many points of a set
whose closure contains it. -/
theorem exists_finite_cover_of_subset_closure (hk : IsCompact K) (hd : K ⊆ closure D)
    (hr : 0 < r) :
    ∃ S ⊆ D, S.Finite ∧ ∀ x ∈ K, ∃ y ∈ S, dist x y < r := by
  have hc : K ⊆ ⋃ y ∈ D, ball y r := by
    intro x hx
    obtain ⟨y, hy, h⟩ := Metric.mem_closure_iff.mp (hd hx) r hr
    exact mem_iUnion₂.mpr ⟨y, hy, h⟩
  obtain ⟨S, hs, hfin, hS⟩ := hk.elim_finite_subcover_image (fun _ _ ↦ isOpen_ball) hc
  refine ⟨S, hs, hfin, fun _ hx ↦ ?_⟩
  obtain ⟨y, hy, hd⟩ := mem_iUnion₂.mp (hS hx)
  exact ⟨y, hy, mem_ball.mp hd⟩

/-- If each point of `D` eventually has a property, every point of a
compact set in its closure can eventually be approximated to within a
given tolerance by points of `D` with that property. -/
theorem eventually_forall_exists_near {P : ι → X → Prop} {l : Filter ι}
    (hk : IsCompact K) (hd : K ⊆ closure D) (hr : 0 < r)
    (hp : ∀ y ∈ D, ∀ᶠ i in l, P i y) :
    ∀ᶠ i in l, ∀ x ∈ K, ∃ y ∈ D, dist x y < r ∧ P i y := by
  obtain ⟨S, hs, hfin, hS⟩ := exists_finite_cover_of_subset_closure hk hd hr
  have he : ∀ᶠ i in l, ∀ y ∈ S, P i y :=
    (eventually_all_finite hfin).mpr fun y hy ↦ hp y (hs hy)
  filter_upwards [he] with i hi x hx
  obtain ⟨y, hy, h⟩ := hS x hx
  exact ⟨y, hs hy, h, hi y hy⟩

end TopologyByExample
