/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Space
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Data.Rat.Encodable

/-!
# Deleting rational heights leaves a totally disconnected space

Heights at the individual arms distinguish the points. If
two of these heights differ, an intermediate positive rational
value occurs on every connected set joining those points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

theorem separates {x y : Space} (h : ∀ w, coord w x = coord w y) : x = y := by
  by_cases hx : x = root
  · by_contra hn
    obtain ⟨w, hw⟩ := away (show y ≠ root from fun e ↦ hn (hx.trans e.symm))
    exact hw (by rw [← h, hx, coord_root])
  obtain ⟨w, hw⟩ := away hx
  have ht : height w x = height w y := Subtype.ext (h w)
  exact (on_arm hw).symm.trans
    ((congrArg _ ht).trans (on_arm (show coord w y ≠ 0 by rwa [← h])))

theorem dispersion : HasCountableDispersionSet Space := by
  let Q := {t : I | ∃ q : ℚ, (q : ℝ) = t.val}
  have hq : Q.Countable :=
    (countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective
  let D := ⋃ w, arm w '' Q
  refine ⟨D, countable_iUnion (fun w ↦ hq.image _), ?_⟩
  intro S hs hc
  have h (w : Word) {u v : Space} (hu : u ∈ S) (hv : v ∈ S) :
      ¬ coord w u < coord w v := by
    intro he
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn he
    obtain ⟨z, hz, ht⟩ := hc.intermediate_value hu hv
      (continuous_coord w).continuousOn ⟨hq.le, hq'.le⟩
    have hn : coord w z ≠ 0 :=
      ((coord_mem w u).1.trans_lt hq).ne.trans_eq ht.symm |>.symm
    exact hs hz (mem_iUnion.mpr ⟨w, height w z, ⟨q, ht.symm⟩, on_arm hn⟩)
  intro x hx y hy
  exact separates fun w ↦ le_antisymm (not_lt.mp (h w hy hx)) (not_lt.mp (h w hx hy))

end TopologyByExample.BranchHedgehog
