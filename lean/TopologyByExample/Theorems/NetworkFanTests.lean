/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkIntersections
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Compact witnesses for fan tightness along a linearly ordered net

At uncountable cofinality use finitely many points from each of the
successive network intersections. They converge as finite blocks to a term
of the net and still have its limit in the closure of their union. Adjoining
both points therefore gives a countable compact test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NetworkRadial

variable {X : Type*} [TopologicalSpace X] [SigmaLocallyFiniteNetwork X]

variable (hf : FanTightness .fin X)

include hf

/-- A linearly ordered net admits a countable compact witness for the
adherence of its limit to the set of its terms. -/
theorem fan_compact_trace {ι : Type*} [LinearOrder ι] [Nonempty ι]
    {s : ι → X} {x : X} (hs : Tendsto s atTop (𝓝 x)) :
    ∃ K : Set X, K.Countable ∧ IsCompact K ∧ x ∈ K ∧ x ∈ closure (K ∩ range s) := by
  rcases to_layers hs with ⟨u, hu⟩ | ⟨y, -, A, hA, hcl, he⟩
  · have ht := hs.comp hu
    refine ⟨insert x (range (s ∘ u)), (countable_range _).insert _,
      ht.isCompact_insert_range, mem_insert _ _, ?_⟩
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦
      ⟨Or.inr (mem_range_self n), mem_range_self (u n)⟩)
  obtain ⟨B, hb, hfin, hx⟩ := hf.out x A hcl
  change ∀ n, (B n).Finite at hfin
  have ht : Tendsto ((↑) : (⋃ n, B n) → X) cofinite (𝓝 y) := by
    intro U hu
    obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp hu
    obtain ⟨N, hN⟩ := eventually_atTop.mp (he _ ho hy)
    refine ((((finite_Iio N).biUnion fun n _ ↦ hfin n).preimage
      Subtype.val_injective.injOn).subset ?_)
    intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp z.property
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ hz (hv (hN n h (hb n hn))), hn⟩
  have hk := ht.isCompact_insert_range_of_cofinite
  rw [Subtype.range_coe] at hk
  refine ⟨insert x (insert y (⋃ n, B n)),
    ((countable_iUnion fun n ↦ (hfin n).countable).insert _).insert _,
    hk.insert _, mem_insert _ _, closure_mono ?_ hx⟩
  exact subset_inter ((subset_insert _ _).trans (subset_insert _ _))
    (iUnion_subset fun n ↦ (hb n).trans (hA n))

/-- With countable fan tightness a pseudoradial space admitting a
σ-locally finite network is compactly coherent. -/
theorem compactlyCoherent_of_fan [RadialMore.Pseudo X] : CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  apply RadialMore.Pseudo.out
  intro S _ _ _ hS x ht
  obtain ⟨K, -, hk, hx, hcl⟩ := fan_compact_trace hf ht
  suffices (⟨x, hx⟩ : K) ∈ closure (Subtype.val ⁻¹' A : Set K) from
    closure_minimal Subset.rfl (hA K hk) this
  rw [closure_subtype]
  refine closure_mono ?_ hcl
  rintro y ⟨hy, s, rfl⟩
  exact ⟨⟨_, hy⟩, hS s.property, rfl⟩

end TopologyByExample.NetworkRadial
