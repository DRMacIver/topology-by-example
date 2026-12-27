/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Connected.Basic
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.Linarith

/-!
# A subcontinuum separating two maps

If two continuous maps out of a continuum differ, and at least one
varies, boundary bumping produces a subcontinuum on which their images
are disjoint and at least one still varies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]

/-- A subcontinuum whose images under two maps are disjoint, with
two marked points distinguished by the first map. -/
def SeparatingContinuum (f g : C(X, Y)) : Prop :=
  ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ Disjoint (f '' B) (g '' B) ∧
    ∃ a ∈ B, ∃ b ∈ B, f a ≠ f b

/-- The maps can be ordered so that there is a separating continuum. -/
theorem separating_continuum_or_swap [CompactSpace X] [T2Space X] [ConnectedSpace X]
    {f g : C(X, Y)} (hf : ¬ ∃ c, ∀ x, f x = c) (hfg : f ≠ g) :
    SeparatingContinuum f g ∨ SeparatingContinuum g f := by
  obtain ⟨x, hx⟩ := not_forall.mp (mt ContinuousMap.ext hfg)
  obtain ⟨y, hy⟩ := not_forall.mp (show ¬ ∀ y, f y = f x from fun h => hf ⟨_, h⟩)
  let d (z : X) := max (dist (f z) (f x)) (dist (g z) (g x))
  have hd : Continuous d := (f.continuous.dist continuous_const).max
    (g.continuous.dist continuous_const)
  obtain ⟨r, hr, hrd⟩ := exists_between (lt_min
    (half_pos (dist_pos.mpr hx)) (dist_pos.mpr hy))
  let U := {z | r < d z}
  have hU : IsOpen U := isOpen_lt continuous_const hd
  have hxU : x ∈ univ \ U := by simp [U, d, hr.le]
  have hyU : y ∈ U := (lt_min_iff.mp hrd).2.trans_le (le_max_left _ _)
  have hK := (isClosed_univ.sdiff hU).isCompact
  let B := connectedComponentIn (univ \ U) x
  have hB : IsCompact B := (isClosed_connectedComponentIn_of_isClosed hK.isClosed x).isCompact
  have hxB : x ∈ B := mem_connectedComponentIn hxU
  have hc : IsConnected B := ⟨⟨x, hxB⟩, isPreconnected_connectedComponentIn⟩
  have hb {t} (ht : t ∈ B) : d t ≤ r :=
    le_of_not_gt (connectedComponentIn_subset _ _ ht).2
  have hj : Disjoint (f '' B) (g '' B) := by
    rw [disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb', he⟩
    have hfa : dist (f x) (g b) ≤ r := by
      rw [he, dist_comm]
      exact (le_max_left _ _).trans (hb ha)
    have hgb : dist (g b) (g x) ≤ r := (le_max_right _ _).trans (hb hb')
    linarith [dist_triangle (f x) (g b) (g x), (lt_min_iff.mp hrd).1]
  obtain ⟨z, hzB, hzU⟩ :=
    MillerTheory.connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      isPreconnected_univ hK ⟨y, mem_univ _, hyU⟩ hxU
  have hz : r ≤ d z := closure_minimal
    (show U ⊆ {t | r ≤ d t} from fun t ht => le_of_lt (show r < d t from ht))
    (isClosed_le continuous_const hd) hzU
  by_cases h : f z = f x
  · right
    refine ⟨B, hB, hc, hj.symm, z, hzB, x, hxB, fun he => ?_⟩
    simp [d, h, he, hr.not_ge] at hz
  exact Or.inl ⟨B, hB, hc, hj, z, hzB, x, hxB, h⟩

end TopologyByExample
