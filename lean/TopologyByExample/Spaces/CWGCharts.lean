/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGChartsBase
public import TopologyByExample.Spaces.CWGChartsFrame
public import TopologyByExample.Spaces.CWGTwo

/-!
# The two octonionic sphere bundles

Near the first reference unit an imaginary unit can be completed continuously
to a Cayley frame. Near the second, one can do the same keeping the first fixed.
Extending the resulting sections gives trivialisations off either pole of each
sphere, with fibres the stabilisers of one and of two units respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGTwo

open CWOct CWGCharts CWGBundle Topology Metric
open Submodule (mem_orthogonal_singleton_iff_inner_right)

/-- Imaginary units for which both perpendicular projections are nonzero. -/
def near6 : Set S6 :=
  {x | second x.val.val ≠ 0 ∧ third x.val.val (second x.val.val) ≠ 0}

theorem near6_nhds : near6 ∈ 𝓝 p6 := by
  let i (x : S6) := x.val.val
  have hi : ContinuousAt i p6 :=
    (continuous_subtypeVal.comp continuous_subtypeVal).continuousAt
  have hs : second (i p6) ≠ 0 := by rw [show i p6 = refI from rfl]; exact second_ne
  have hj := second_family hi hs
  have ht : third (i p6) (second (i p6)) ≠ 0 := by
    rw [show i p6 = refI from rfl, second_ref]
    exact third_ne
  have hk := third_family hi hj ht
  exact Filter.inter_mem (hj.eventually_ne hs) (hk.eventually_ne ht)

theorem local6 : HasSection G p6 near6 := by
  let i (x : near6) := x.val.val.val
  let j (x : near6) := second (i x)
  let k (x : near6) := third (i x) (j x)
  have hi : Continuous i :=
    continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hj : Continuous j := continuous_iff_continuousAt.mpr fun x ↦
    second_family (hi.continuousAt (x := x)) x.property.1
  have hk : Continuous k := continuous_iff_continuousAt.mpr fun x ↦
    third_family (hi.continuousAt (x := x)) hj.continuousAt x.property.2
  have frame6 (x : near6) : Frame (i x) (j x) (k x) :=
    CWGCharts.complete (x := i x) (mem_sphere_zero_iff_norm.mp x.val.property)
      (mem_orthogonal_singleton_iff_inner_right.mp x.val.val.property)
      x.property.1 x.property.2
  apply hasSection_of_continuous _ (continuous_g hi hj hk frame6)
  intro x
  exact Subtype.ext (Subtype.ext (g_e1 (i x) (j x) (k x) (frame6 x)))

/-- The bundle of octonion automorphisms over the sphere of imaginary units. -/
def six : Data G V6 :=
  fromLocal (p := p6) ⟨near6, near6_nhds, local6⟩ (g (-e1) e2 e3 negate_first)
    (Subtype.ext (Subtype.ext (g_e1 (-e1) e2 e3 negate_first)))

/-- The stabiliser fibre of the six-sphere bundle is the group fixing the first unit. -/
theorem six_pole : six.pole = p6 := rfl

/-- Units perpendicular to the first for which the last projection is nonzero. -/
def near5 : Set S5 :=
  {x | third e1 x.val.val ≠ 0}

theorem near5_nhds : near5 ∈ 𝓝 p5 := by
  let j (x : S5) := x.val.val
  have hj : ContinuousAt j p5 :=
    (continuous_subtypeVal.comp continuous_subtypeVal).continuousAt
  have ht : third e1 (j p5) ≠ 0 := by rw [show j p5 = refJ from rfl]; exact third_ne
  have hk := third_family (continuousAt_const (y := e1)) hj ht
  exact hk.eventually_ne ht

theorem g_mem {j k : O} (h : Frame e1 j k) : g e1 j k h ∈ H :=
  show g e1 j k h • p6 = p6 from Subtype.ext (Subtype.ext (g_e1 e1 j k h))

theorem local5 : HasSection H p5 near5 := by
  let j (x : near5) := x.val.val.val
  let k (x : near5) := third e1 (j x)
  have hj : Continuous j :=
    continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hc : Continuous (fun _ : near5 ↦ e1) := continuous_const
  have hk : Continuous k := continuous_iff_continuousAt.mpr fun x ↦
    third_family (hc.continuousAt (x := x)) hj.continuousAt x.property
  have frame5 (x : near5) : Frame e1 (j x) (k x) :=
    complete_pair (x := e1) (y := j x) refFrame.ni (mem_sphere_zero_iff_norm.mp x.val.property)
      refFrame.ei (mem_orthogonal_singleton_iff_inner_right.mp x.val.val.property.1)
      (mem_orthogonal_singleton_iff_inner_right.mp x.val.val.property.2) x.property
  let a (x : near5) : H := ⟨g e1 (j x) (k x) (frame5 x), g_mem (frame5 x)⟩
  apply hasSection_of_continuous a
  · exact (continuous_g hc hj hk frame5).subtype_mk _
  · intro x
    exact Subtype.ext (Subtype.ext (g_e2 e1 (j x) (k x) (frame5 x)))

/-- The bundle of automorphisms fixing the first unit over its perpendicular sphere. -/
def five : Data H V5 :=
  fromLocal (p := p5) ⟨near5, near5_nhds, local5⟩
    (⟨g e1 (-e2) e3 negate_second, g_mem negate_second⟩ : H)
    (Subtype.ext (Subtype.ext (g_e2 e1 (-e2) e3 negate_second)))

/-- The pole of the five-sphere bundle is the second reference unit. -/
theorem five_pole : five.pole = p5 := rfl

end TopologyByExample.CWGTwo
