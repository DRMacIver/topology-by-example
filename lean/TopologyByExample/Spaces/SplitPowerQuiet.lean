/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerFans
import Mathlib.Order.Interval.Finset.Nat

/-!
# Holding all split coordinates in a closed set fixed

A cylinder disjoint from a closed subset of the Cantor space lies
entirely on one side of each cut in that set. At a chosen point this
allows simultaneous protection of uncountably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149 PiNat

variable {Y : Set Cantor}

/-- The digits and the indicators of cuts in the split Cantor compactum. -/
def bits (Y : Set Cantor) : Tests (Space Y) (Coord Y) :=
  ⟨Subtype.val, continuous_subtypeVal, Subtype.val_injective⟩

theorem cylinder_avoids {x : Cantor} {F : Set Cantor} (hf : IsClosed F) (hx : x ∉ F) :
    ∃ k, cylinder x k ⊆ Fᶜ := by
  obtain ⟨s, W, hw, hs⟩ := isOpen_pi_iff.mp hf.isOpen_compl x hx
  refine ⟨s.sup id + 1, fun y hy ↦ hs (fun i hi ↦ ?_)⟩
  have hi' : i < s.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [mem_cylinder_iff.mp hy i hi']
  exact (hw i hi).2

theorem fixed_cuts {p : Space Y} {F : Set Cantor} (hf : IsClosed F) (hp : base p ∉ F) :
    ∀ᶠ q in 𝓝 p, ∀ v : Y, v.val ∈ F → coord q v = coord p v := by
  obtain ⟨k, hk⟩ := cylinder_avoids hf hp
  have h := (continuous_base.tendsto p).eventually
    ((isOpen_cylinder (E := fun _ ↦ Bool) (base p) k).mem_nhds
      (self_mem_cylinder (base p) k))
  filter_upwards [h] with q hq v hv
  exact coord_eq_of_not_mem_cylinder (fun h' ↦ hk h' hv) hq

theorem fixed_single (p : Space Y) (j : Coord Y) :
    ∀ᶠ q in 𝓝 p, q.val j = p.val j :=
  ((bits Y).at_bit j).continuousAt.eventually
    ((isOpen_discrete {p.val j}).mem_nhds (mem_singleton _))

theorem fixed_small {A : Set (Coord Y)} (ha : A.Finite) (p : Space Y) :
    ∀ᶠ q in 𝓝 p, ∀ j ∈ A, q.val j = p.val j :=
  ha.eventually_all.mpr fun j _ ↦ fixed_single p j

end TopologyByExample.SplitPower
