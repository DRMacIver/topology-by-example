/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Compatible
public import TopologyByExample.Spaces.GateSpace.Walk

/-!
# Paths at a fixed radius and height

The endpoints of the short moves depend continuously on the base alone.
Over the trunk they coincide. Elsewhere the available base points form
a neighbourhood, so local path connectivity of the base connects the
endpoints within the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Motion

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x y : X π} {u : I}

theorem walk_end (e : Eligible x u y) (h : Compatible x u (base y)) :
    walk (⟨y, e⟩, 1) = place h.target := by
  have hl (i : ℕ) : amp (height x) * labels x y 1 i = amp (height x) * (raw x).w i := by
    by_cases hh : 0 < height x ∧ height x < 1
    · simp only [labels, ite_eq_left hh, mix_one]
    have ha := le_antisymm (not_lt.mp (mt amp_pos.mp hh)) (amp_bounds (height_mem x)).1
    rw [ha, zero_mul, zero_mul]
  apply Subtype.ext
  simp only [walk, place, Raw.encode, Eligible.segment, Compatible.target, mix_one, hl]

theorem walk_end_trunk (e : Eligible x u y) (h : height x = 1) :
    walk (⟨y, e⟩, 1) = scale x u := by
  have h₀ : (e.segment 1).h = 1 := (mix_one _ _).trans h
  have h₁ : (e.segment 1).r = radius x * u := mix_one _ _
  rw [walk, place_trunk _ h₀, scale, place_trunk ((raw x).scale u) h]
  exact Subtype.ext (by simp only [trunk, place, Raw.encode, trunkRaw, h₁]; rfl)

theorem continuous_target (x : X π) (u : I) :
    Continuous (fun b : {b // Compatible x u b} ↦ place b.property.target) := by
  refine continuous_iff_continuousAt.mpr fun _ ↦
    continuousAt_place (f := fun b : {b // Compatible x u b} ↦ b.property.target)
      continuousAt_const (fun _ ↦ continuousAt_const) (fun _ _ ↦ continuous_subtypeVal.continuousAt)
      (fun _ _ _ _ ↦ continuousAt_const)

/-- Bases where the target lies in a prescribed set. -/
def good (x : X π) (u : I) (U : Set (X π)) : Set B :=
  {b | ∃ h : Compatible x u b, place h.target ∈ U}

variable {U : Set (X π)}

theorem good_mem (hx : x ≠ apex π) (hu : (u : ℝ) < 1) (hs : U ∈ 𝓝 (scale x u)) :
    good x u U ∈ 𝓝 (base x) := by
  have hc := compatible_mem hx hu
  let c : {b // Compatible x u b} := ⟨base x, mem_of_mem_nhds hc⟩
  have hi : IsInducing (fun b : {b // Compatible x u b} ↦ b.val) :=
    IsEmbedding.subtypeVal.isInducing
  have hm := (continuous_target x u).continuousAt (x := c) |>.preimage_mem_nhds hs
  rw [hi.nhds_eq_comap c, mem_comap] at hm
  obtain ⟨V, hv, h⟩ := hm
  filter_upwards [hc, hv] with b hb hb'
  exact ⟨hb, h (show (⟨b, hb⟩ : {b // Compatible x u b}).val ∈ V from hb')⟩

theorem joined_targets (e : Eligible x u y)
    (h : JoinedIn (good x u U) (base x) (base y)) : JoinedIn U (scale x u) (walk (⟨y, e⟩, 1)) := by
  obtain ⟨h₀, -⟩ := h.source_mem
  obtain ⟨h₁, -⟩ := h.target_mem
  let f : good x u U → X π := fun b ↦ place b.property.choose.target
  have hf : Continuous f := (continuous_target x u).comp
    (continuous_subtypeVal.subtype_mk fun b : good x u U ↦ b.property.choose)
  let hp := h.joined_subtype.somePath.map hf
  rw [walk_end e h₁, ← target_self h₀]
  exact ⟨hp, fun t ↦ (h.joined_subtype.somePath t).property.choose_spec⟩

end TopologyByExample.GateSpace.Motion
