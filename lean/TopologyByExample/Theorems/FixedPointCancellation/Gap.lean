/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Order.LeftRight
import Mathlib.Order.Filter.Finite

/-!
# Simultaneous gap bounds

Compact sets in two finite collections have a common positive lower
bound on distances between disjoint pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X ι κ : Type*} [MetricSpace X] {K L : Set X}

/-- Gap between two disjoint compact sets. -/
theorem compact_gap (hk : IsCompact K) (hl : IsCompact L) (h : Disjoint K L) :
    ∀ᶠ ε in 𝓝[>] (0:ℝ), ∀ x ∈ K, ∀ y ∈ L, ε ≤ dist x y := by
  obtain ⟨δ, hδ, hu⟩ := hl.exists_cthickening_subset_open hk.isClosed.isOpen_compl
    (disjoint_left.mp h.symm)
  filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hδ)] with ε hε
  exact fun x hx y hy ↦ (show ε < δ from hε).le.trans (le_of_not_ge fun h' ↦
    hu (mem_cthickening_of_dist_le x y _ _ hy h') hx)

/-- Choose one threshold for all disjoint pairs in two finite collections. -/
theorem simultaneous_gap {I : Set ι} {J : Set κ} (hi : I.Finite) (hj : J.Finite)
    {A : ι → Set X} {B : κ → Set X} (ha : ∀ i ∈ I, IsCompact (A i))
    (hb : ∀ j ∈ J, IsCompact (B j)) :
    ∃ ε > 0, ∀ i ∈ I, ∀ j ∈ J, Disjoint (A i) (B j) →
      ∀ x ∈ A i, ∀ y ∈ B j, ε ≤ dist x y := by
  apply Eventually.exists (f := 𝓝[>] (0:ℝ))
  refine eventually_mem_nhdsWithin.and ?_
  refine hi.eventually_all.mpr fun i hi ↦ hj.eventually_all.mpr fun j hj ↦ ?_
  by_cases h : Disjoint (A i) (B j)
  · exact (compact_gap (ha i hi) (hb j hj) h).mono fun _ he _ ↦ he
  exact Eventually.of_forall fun _ h' ↦ (h h').elim

end TopologyByExample.FixedPointIndex.Cancellation
