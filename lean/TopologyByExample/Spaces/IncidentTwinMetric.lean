/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSeparators
public import TopologyByExample.Theorems.SeparableCompressionMaps
public import Mathlib.Algebra.Order.Group.MinMax

/-!
# Continuous Urysohn separation from a coarser metric

Distance from the first point truncated at one gives bounded
separators. The reverse triangle inequality controls them
uniformly over the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Topology TopologicalSpace

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

theorem strong_of_injection [MetrizableSpace Y] {g : X → Y} (hg : Continuous g)
    (hi : Function.Injective g) : Strong X := by
  let := metrizableSpaceMetric Y
  let f (p : Pairs X) : C(X, ℝ) :=
    ⟨fun z ↦ min 1 (dist (g p.val.1) (g z)),
      continuous_const.min (continuous_const.dist hg)⟩
  refine ⟨T2Space.of_injective_continuous hi hg, f,
    fun p ↦ ⟨1, fun z ↦ ?_⟩, fun p ↦ ?_, fun p ε he ↦ ?_⟩
  · exact (abs_of_nonneg (le_min zero_le_one dist_nonneg)).trans_le (min_le_left _ _)
  · have hh : f p p.val.1 = 0 := by simp [f]
    rw [hh]
    exact (lt_min zero_lt_one (dist_pos.mpr (hi.ne p.property))).ne
  let d (q : Pairs X) := dist (g q.val.1) (g p.val.1)
  have hd : Continuous d :=
    (hg.comp (continuous_fst.comp continuous_subtypeVal)).dist continuous_const
  refine ⟨_, isOpen_lt hd (continuous_const (y := ε)), by simpa [d] using he, ?_⟩
  intro q hq z
  refine lt_of_le_of_lt (abs_min_sub_min_le_max _ _ _ _) (max_lt ?_ ?_)
  · simpa using he
  exact lt_of_le_of_lt (abs_dist_sub_le _ _ _) hq

theorem strong_of_submetrizable (h : SubmetrizableSpace X) : Strong X := by
  obtain ⟨⟨t, ht, hm⟩⟩ := h
  exact @strong_of_injection X X τ t hm id (continuous_id_of_le ht) Function.injective_id

end TopologyByExample.UrysohnSeparators
