/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeightedSubsetConeApex
public import TopologyByExample.Theorems.DendroidHulls

/-!
# Weighted subset cones have dimension greater than one

A small subcontinuum below the apex can meet two different rays,
whereas path connected subsets there stay on one ray. This prevents
the contractible cone from being a curve.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.WeightedSubsetCone

open Dendroids

/-- A weighted subset cone over a nondegenerate totally path disconnected
metric continuum has covering dimension greater than one. -/
theorem not_dimAtMostOne {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] [TotallyPathDisconnectedSpace X]
    (p : X) {m : ℝ} (hm : m ≤ 0) : ¬ DimAtMostOneSpace (Space p m) := by
  intro h
  have := compactSpace p m
  have := contractible p (hm.trans zero_le_one)
  have := WeightedSubsetCone.nontrivial p (hm.trans_lt zero_lt_one)
  have hd : Dendroid (Space p m) := of_contractible
  obtain ⟨A, hs, hk, hc, hx, y, hy, hn⟩ :=
    exists_subcontinuum_other_support p hm Filter.univ_mem
  let x : Space p m := spine p 0 ⟨hm, zero_le_one⟩
  have hx' : support x = {p} := support_spine _ _ _ zero_lt_one
  have hne : x ≠ y := fun he ↦ hn ((congrArg support he.symm).trans hx')
  obtain ⟨γ, hγ, hinj, h₀, h₁⟩ := exists_arc hd hne
  have hsub : range γ ⊆ A := by
    rw [← hull_eq_range hd hγ hinj, h₀, h₁]
    exact hull_subset hk.isClosed hc.isPreconnected hx hy
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have he := support_constant hγ (fun t ↦ (hs (hsub (mem_range_self t))).2) 1 0
  rw [h₀, h₁] at he
  exact hn (he.trans hx')

end TopologyByExample.WeightedSubsetCone
