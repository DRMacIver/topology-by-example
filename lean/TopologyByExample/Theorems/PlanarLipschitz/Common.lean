/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Simultaneous
public import TopologyByExample.Theorems.PlanarLipschitz.Subspaces
import TopologyByExample.Theorems.PlanarLipschitz.Expansion

/-!
# Common fixed points for commuting nonexpansive plane maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {ι : Type*} {K : Set ℂ} {F : ι → K → K}

/-- A nonseparating plane continuum has the fixed point property
for nonexpansive maps in its Euclidean metric. -/
theorem fixed_nonexpansive_subtype (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) {f : K → K} (hd : ∀ x y, dist (f x) (f y) ≤ dist x y) :
    ∃ x, f x = x := by
  refine subtype_fixed (fixed_nonexpansive hk hc ho (ambient_maps f) zero_lt_one ?_)
  intro x hx y hy _
  rw [ambient_apply f hx, ambient_apply f hy]
  exact hd ⟨x, hx⟩ ⟨y, hy⟩

/-- On a nonseparating plane continuum, every commuting family of
nonexpansive self-maps has a common fixed point. The family can have
any cardinality. -/
theorem common_fixed_nonexpansive (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hm : ∀ i j, Function.Commute (F i) (F j))
    (hd : ∀ i x y, dist (F i x) (F i y) ≤ dist x y) :
    ∃ x, ∀ i, F i x = x := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : Nonempty K := hc.nonempty.to_subtype
  refine (simultaneous_iff isometry_subtypeVal hm hd).mpr
    ⟨fun i ↦ fixed_nonexpansive_subtype hk hc ho (hd i), fun i j ↦ ?_⟩
  exact fixed_nonexpansive_subtype hk hc ho (f := F i ∘ F j)
    fun x y ↦ (hd i _ _).trans (hd j x y)

end TopologyByExample.PlanarLipschitz
