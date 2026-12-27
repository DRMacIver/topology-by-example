/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameters
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Tactic.Linarith

/-!
# A radial space with gates indexed by the natural numbers

At a positive radius, an intermediate height comes with a nonempty
weighted set of compatible labels. The parameter is forgotten at
height one and the labels at both ends. At radius zero all data are
forgotten. Multiplying the coordinates by the appropriate factors
realizes these identifications inside a countable product of lines.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval NNReal

namespace TopologyByExample.GateSpace

open Gate

/-- Amplitude of the labels. It vanishes at the two ends and equals
one at the middle height. -/
def amp (h : ℝ) := min (2 * h) (2 - 2 * h)

theorem amp_zero : amp 0 = 0 := by norm_num [amp]

theorem amp_one : amp 1 = 0 := by norm_num [amp]

theorem amp_half : amp (1 / 2) = 1 := by norm_num [amp]

theorem amp_bounds {h : ℝ} (hh : h ∈ Icc 0 1) : amp h ∈ Icc 0 1 := by
  obtain ⟨h₀, h₁⟩ := hh
  exact ⟨le_min (by linarith) (by linarith), min_le_iff.mpr (by
    by_cases h' : h ≤ 1 / 2
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith))⟩

theorem amp_pos {h : ℝ} : 0 < amp h ↔ 0 < h ∧ h < 1 := by
  rw [amp, lt_min_iff]
  constructor <;> rintro ⟨a, b⟩ <;> constructor <;> linarith

theorem continuous_amp : Continuous amp :=
  (continuous_const.mul continuous_id).min
    (continuous_const.sub (continuous_const.mul continuous_id))

variable {B : Type} [TopologicalSpace B] (π : C(B, Parameters))

/-- Coordinates before making the identifications at the three faces. -/
structure Raw where
  /-- Radius from the common apex. -/
  r : ℝ
  /-- Height between the lower face and the common trunk. -/
  h : ℝ
  /-- Point of the parameter space. -/
  b : B
  /-- Unscaled label weights. -/
  w : ℕ → ℝ
  /-- The radius lies in the unit interval. -/
  rad : r ∈ Icc 0 1
  /-- The height lies in the unit interval. -/
  ht : h ∈ Icc 0 1
  /-- The weights lie in the unit interval. -/
  wt : ∀ i, w i ∈ Icc 0 1
  /-- The zeroth parameter bounds the available radius off the trunk. -/
  bound : h < 1 → r ≤ 1 / (1 + (π b 0 : ℝ))
  /-- At intermediate heights there is a label of weight one. -/
  full : 0 < h → h < 1 → ∃ i, w i = 1
  /-- Each active label is large enough and bounds the available radius. -/
  large : 0 < h → h < 1 → ∀ i, 0 < w i →
    (π b 0 : ℝ) < i ∧ r ≤ 1 / (1 + (i : ℝ) + (π b i : ℝ))
  /-- A later label exceeds the parameter at each earlier active label. -/
  pair : 0 < h → h < 1 → ∀ i j, i < j → 0 < w i → 0 < w j → (π b i : ℝ) < j

/-- Product coordinates used to realize the radial space. -/
abbrev Ambient := ℝ × ℝ × (ℕ → ℝ) × (ℕ → ℝ)

variable [MetrizableSpace B] [SecondCountableTopology B]

/-- Choose a bounded countable family of coordinates inducing the given topology. -/
theorem exists_coordinates (B : Type) [TopologicalSpace B] [MetrizableSpace B]
    [SecondCountableTopology B] : ∃ f : B → ℕ → I, IsEmbedding f := by
  let := metrizableSpaceMetric B
  exact Metric.PiNatEmbed.exists_embedding_to_hilbert_cube

/-- The chosen embedding into the Hilbert cube. -/
def coordinates (B : Type) [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B] :
    B → ℕ → I := (exists_coordinates B).choose

theorem embedding_coordinates : IsEmbedding (coordinates B) := (exists_coordinates B).choose_spec

variable {π}

/-- Scale the parameter and label coordinates to make the boundary identifications. -/
def Raw.encode (x : Raw π) : Ambient :=
  (x.r, x.r * x.h, fun j ↦ x.r * (1 - x.h) * (coordinates B x.b j : ℝ),
    fun i ↦ x.r * (amp x.h * x.w i))

/-- The radial space with the topology induced by its scaled coordinates. -/
abbrev X (π : C(B, Parameters)) := ↥(Set.range (Raw.encode (π := π)))

/-- The point represented by a given set of coordinates. -/
def place (x : Raw π) : X π := ⟨x.encode, mem_range_self _⟩

/-- A choice of coordinates representing a point. -/
def raw (x : X π) : Raw π := x.property.choose

theorem encode_raw (x : X π) : (raw x).encode = x.val := x.property.choose_spec

theorem place_raw (x : X π) : place (raw x) = x := Subtype.ext (encode_raw x)

/-- The radial coordinate. -/
def radius (x : X π) : ℝ := (raw x).r

/-- Height, with an arbitrary choice at the apex. -/
def height (x : X π) : ℝ := (raw x).h

/-- The underlying parameter, used only off the apex and the trunk. -/
def base (x : X π) : B := (raw x).b

/-- The label weight scaled to vanish at both endpoints. -/
def weight (i : ℕ) (x : X π) : ℝ := amp (height x) * (raw x).w i

theorem radius_val (x : X π) : radius x = x.val.1 :=
  congrArg Prod.fst (encode_raw x)

theorem radius_height (x : X π) : radius x * height x = x.val.2.1 :=
  congrArg (fun z ↦ z.2.1) (encode_raw x)

theorem radius_base (x : X π) (j : ℕ) :
    radius x * (1 - height x) * (coordinates B (base x) j : ℝ) = x.val.2.2.1 j :=
  congrArg (fun z ↦ z.2.2.1 j) (encode_raw x)

theorem radius_weight (x : X π) (i : ℕ) : radius x * weight i x = x.val.2.2.2 i :=
  congrArg (fun z ↦ z.2.2.2 i) (encode_raw x)

theorem radius_mem (x : X π) : radius x ∈ Icc 0 1 := (raw x).rad

theorem height_mem (x : X π) : height x ∈ Icc 0 1 := (raw x).ht

theorem weight_mem (i : ℕ) (x : X π) : weight i x ∈ Icc 0 1 :=
  ⟨mul_nonneg (amp_bounds (height_mem x)).1 ((raw x).wt i).1,
    (mul_le_of_le_one_right (amp_bounds (height_mem x)).1 ((raw x).wt i).2).trans
      (amp_bounds (height_mem x)).2⟩

theorem radius_bound (x : X π) (h : height x < 1) :
    radius x ≤ 1 / (1 + (π (base x) 0 : ℝ)) := (raw x).bound h

theorem radius_place (x : Raw π) : radius (place x) = x.r := radius_val _

theorem height_place (x : Raw π) (hr : 0 < x.r) : height (place x) = x.h := by
  have he := radius_height (place x)
  rw [radius_place] at he
  exact mul_left_cancel₀ hr.ne' he

theorem base_place (x : Raw π) (hr : 0 < x.r) (hh : x.h < 1) : base (place x) = x.b := by
  apply embedding_coordinates.injective
  funext j
  apply Subtype.ext
  have he := radius_base (place x) j
  rw [radius_place, height_place x hr] at he
  exact mul_left_cancel₀ (mul_pos hr (sub_pos.mpr hh)).ne' he

theorem weight_place (i : ℕ) (x : Raw π) (hr : 0 < x.r) :
    weight i (place x) = amp x.h * x.w i := by
  have he := radius_weight (place x) i
  rw [radius_place] at he
  exact mul_left_cancel₀ hr.ne' he

end TopologyByExample.GateSpace
