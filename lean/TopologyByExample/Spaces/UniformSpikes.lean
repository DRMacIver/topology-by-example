/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyNetwork
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Metric hedgehogs with one or two poles

The height coordinate records a point of the interval. The single nonzero
coordinate in a uniform function space records the arm. At one endpoint
or both endpoints this coordinate vanishes, giving a common pole.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open scoped UniformConvergence
open Cayley.Plan (spike continuous_spike)
open Filter Metric

/-- A level of width zero collapses to a single point. -/
def width (s : Bool) (t : I) := if s then min t (σ t) else t

theorem continuous_width (s : Bool) : Continuous (width s) := by
  cases s
  · exact continuous_id
  exact continuous_id.min continuous_symm

theorem width_zero (s : Bool) (t : I) :
    width s t = 0 ↔ t = 0 ∨ (s = true ∧ t = 1) := by
  have hh (a : I) : a ≠ 0 ↔ 0 < a := bot_lt_iff_ne_bot.symm
  cases s
  · simp [width]
  apply not_iff_not.mp
  change min t (σ t) ≠ 0 ↔ _
  rw [hh, lt_min_iff, ← hh, ← hh]
  simp

theorem spike_lipschitz {J : Type} (j : J) : LipschitzWith 1 (spike j) := by
  classical
  refine UniformFun.lipschitzWith_iff.mpr fun i ↦ ?_
  by_cases h : i = j
  · simp only [spike, UniformFun.toFun_ofFun, ite_eq_left h]
    exact LipschitzWith.id
  simp only [spike, UniformFun.toFun_ofFun, ite_eq_right h]
  exact (LipschitzWith.const _).weaken zero_le_one

variable (J : Type) (s : Bool)

/-- The coordinates of a point of an arm. -/
def code (p : J × I) : I × (J →ᵤ I) := (p.2, spike p.1 (width s p.2))

/-- The uniform metric model, with a second pole if s is true. -/
abbrev Space := ↥(range (code J s))

/-- The arm parametrised by the unit interval. -/
def arm (j : J) (t : I) : Space J s := ⟨code J s (j, t), mem_range_self _⟩

theorem continuous_arm (j : J) : Continuous (arm J s j) :=
  (continuous_id.prodMk ((continuous_spike j).comp (continuous_width s))).subtype_mk _

theorem exists_arm (x : Space J s) : ∃ j t, arm J s j t = x := by
  rcases x with ⟨_, ⟨j, t⟩, rfl⟩
  exact ⟨j, t, rfl⟩

/-- The continuous projection onto the height. -/
def height (x : Space J s) : I := x.val.1

theorem continuous_height : Continuous (height J s) := continuous_subtypeVal.fst

theorem height_arm (j : J) (t : I) : height J s (arm J s j t) = t := rfl

theorem collapse (j k : J) {t : I} (ht : width s t = 0) :
    arm J s j t = arm J s k t := by
  apply Subtype.ext
  simp [arm, code, spike, ht]

/-- Open part of an arm, omitting every pole. -/
def strip (j : J) := {x : Space J s | UniformFun.toFun x.val.2 j ≠ 0}

theorem open_strip (j : J) : IsOpen (strip J s j) :=
  isOpen_compl_singleton.preimage
    ((UniformFun.lipschitzWith_eval j).continuous.comp continuous_subtypeVal.snd)

theorem mem_strip (i j : J) (t : I) :
    arm J s i t ∈ strip J s j ↔ i = j ∧ width s t ≠ 0 := by
  classical
  by_cases h : i = j
  · simp [strip, arm, code, spike, h]
  simp [strip, arm, code, spike, h, Ne.symm h]

theorem arm_of_mem {j : J} {x : Space J s} (hx : x ∈ strip J s j) :
    arm J s j (height J s x) = x := by
  obtain ⟨i, t, rfl⟩ := exists_arm J s x
  rw [← ((mem_strip _ _ _ _ _).mp hx).1]
  rfl

theorem slice_injective {t : I} (ht : width s t ≠ 0) : Injective (fun i ↦ arm J s i t) := by
  intro i j he
  have hm := (mem_strip J s i i t).mpr ⟨rfl, ht⟩
  change arm J s i t = arm J s j t at he
  rw [he] at hm
  exact ((mem_strip _ _ _ _ _).mp hm).1.symm

theorem uniform_pole (i : J) {t : I} (ht : width s t = 0)
    {K : Set (Space J s)} (hk : K ∈ 𝓝 (arm J s i t)) :
    ∀ᶠ u in 𝓝 t, ∀ j, arm J s j u ∈ K := by
  obtain ⟨ε, he, hs⟩ := Metric.mem_nhds_iff.mp hk
  filter_upwards [ball_mem_nhds t he,
    (continuous_width s).continuousAt.preimage_mem_nhds (ball_mem_nhds (width s t) he)]
    with u hu hw
  intro j
  apply hs
  rw [mem_ball, collapse J s i j ht]
  change max (dist u t) (dist (spike j (width s u)) (spike j (width s t))) < ε
  exact max_lt (mem_ball.mp hu)
    (((spike_lipschitz j).dist_le_mul _ _).trans_lt (by simpa using mem_ball.mp hw))

variable [Nonempty J]

/-- A distinguished arm. -/
def axis (t : I) := arm J s (Classical.arbitrary J) t

instance : Nontrivial (Space J s) :=
  ⟨axis J s 0, axis J s 1, fun h ↦ zero_ne_one (congrArg (height J s) h)⟩

instance : PreconnectedSpace (Space J s) := by
  constructor
  apply isPreconnected_of_forall (axis J s 0)
  intro x _
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  exact ⟨range (arm J s j), subset_univ _,
    ⟨0, collapse J s j _ ((width_zero _ _).mpr (Or.inl rfl))⟩,
    mem_range_self t, isPreconnected_range (continuous_arm J s j)⟩

instance : ConnectedSpace (Space J s) := { toNonempty := inferInstance }

end TopologyByExample.UniformSpikes
