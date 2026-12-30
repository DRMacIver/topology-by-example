/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.High
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleGroups

/-!
# Non-leaves obstruct small dimension

There are uncountably many non-leaf centres. Any one of them
witnesses the failure of semi-Hausdorff separation and the lower
bound of two for the covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem nonleaves : ¬(layout h).leafᶜ.Countable := by
  intro hc
  have ht : (univ : Set (OstaszewskiSpace h)).Countable := by
    rw [← union_compl_self (layout h).leaf]
    exact (Set.to_countable _).union hc
  have := countable_univ_iff.mp ht
  exact Ostaszewski.not_lindelof h inferInstance

theorem nonleaf : ∃ x, x ∉ (layout h).leaf := by
  by_contra! hx
  exact nonleaves h ((countable_empty (α := OstaszewskiSpace h)).mono
    (fun x hx' ↦ (hx' (hx x)).elim))

theorem not_semi_hausdorff : ¬SemiHausdorffSpace (Space h) := by
  obtain ⟨x, hx⟩ := nonleaf h
  exact Bands.not_semi_hausdorff (layout h) (patches h).layout_basis hx

theorem not_dim_one : ¬DimAtMostOneSpace (Space h) := by
  obtain ⟨x, hx⟩ := nonleaf h
  exact HalfLineBridges.not_dim_one (layout h) (patches h).layout_basis hx

end Example

end TopologyByExample.HalfLineBridges
