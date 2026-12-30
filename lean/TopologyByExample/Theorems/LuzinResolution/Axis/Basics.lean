/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleConnected
public import TopologyByExample.Theorems.LuzinResolution.MiddleChoquet
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Order.IntermediateValue

/-!
# The midpoint axis and its fixed points

Its position is a continuous bijection onto the ordinary closed
interval. Connectedness ensures a fixed point by applying the
intermediate value theorem to the displacement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

/-- The axis positions. -/
abbrev interval := Icc (-1 : ℝ) 1

/-- The midpoint axis, with the topology inherited from the resolution. -/
abbrev Points (E : Set ℝ) := ↥(line E interval)

variable {E : Set ℝ}

/-- Position on the axis, as a bijection to the ordinary interval. -/
noncomputable def index (E : Set ℝ) : Points E ≃ ↥interval where
  toFun p := ⟨t p.val, position p.property⟩
  invFun a := ⟨_, mid_mem E a.property (abs_le.mpr a.property)⟩
  left_inv p := Subtype.ext (inject E interval (mid_mem E (position p.property)
    (abs_t p.val)) p.property rfl)
  right_inv _ := rfl

theorem continuous_index (E : Set ℝ) : Continuous (index E) :=
  (continuous_t.comp continuous_subtypeVal).subtype_mk _

/-- Position as a real number. -/
abbrev pos (p : Points E) : ℝ := t p.val

theorem continuous_pos (E : Set ℝ) : Continuous (pos (E := E)) :=
  continuous_t.comp continuous_subtypeVal

theorem injective_pos (E : Set ℝ) : Injective (pos (E := E)) :=
  fun _ _ he ↦ (index E).injective (Subtype.ext he)

/-- The canonical midpoint at a real position. -/
noncomputable def atPos (E : Set ℝ) (a : ℝ) (ha : |a| ≤ 1) : Points E :=
  ⟨_, mid_mem E (abs_le.mp ha) ha⟩

instance : Nonempty (Points E) := ⟨atPos E 0 (by simp)⟩

instance : Nontrivial (Points E) :=
  ⟨atPos E 0 (by simp), atPos E 1 (by simp), fun h ↦ zero_ne_one (congrArg pos h)⟩

/-- No condition on the sites is needed for submetrizability. -/
theorem submetric (E : Set ℝ) : SubmetrizableSpace (Points E) := by
  refine ⟨⟨induced pos inferInstance, continuous_iff_le_induced.mp (continuous_pos E), ?_⟩⟩
  let _ : TopologicalSpace (Points E) := induced pos inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ (injective_pos E)).metrizableSpace

theorem choquet (E : Set ℝ) : StronglyChoquetSpace (Points E) :=
  line_choquet E isCompact_Icc Subset.rfl

theorem connected (h : Thin E) : ConnectedSpace (Points E) :=
  { isPreconnected_iff_preconnectedSpace.mp
      (Midpoint.connected h isPreconnected_Icc Subset.rfl) with toNonempty := inferInstance }

/-- An injective real-valued coordinate with attained endpoints
on a connected domain forces a fixed point for every self-map. -/
theorem fixed (h : Thin E) : FixedPointProperty (Points E) := by
  have := connected h
  refine ⟨fun f hf ↦ ?_⟩
  let a := atPos E (-1) (by simp)
  let b := atPos E 1 (by simp)
  have hc : Continuous (fun p ↦ pos p - pos (f p)) :=
    (continuous_pos E).sub ((continuous_pos E).comp hf)
  have ha : pos a - pos (f a) ≤ 0 := sub_nonpos.mpr (position (f a).property).1
  have hb : 0 ≤ pos b - pos (f b) := sub_nonneg.mpr (position (f b).property).2
  obtain ⟨p, hp⟩ := intermediate_value_univ a b hc (show (0 : ℝ) ∈ _ from ⟨ha, hb⟩)
  exact ⟨p, injective_pos E (sub_eq_zero.mp hp).symm⟩

end Axis

end TopologyByExample.LuzinResolution
