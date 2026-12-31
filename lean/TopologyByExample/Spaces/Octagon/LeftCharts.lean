/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Assembly
public import TopologyByExample.Spaces.Octagon.DoubleCharts
public import TopologyByExample.Spaces.Octagon.WingProduct

/-!
# Charts over the interiors of the left pages

Away from the central piece the full right double is present. A
neighbourhood therefore splits as a product of a page interior with
a closed three-manifold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Octagon

open Bridge

theorem inner_injective (i : Side) : Injective (inner i) := by
  rintro ⟨x, y⟩ ⟨z, w⟩ (h : (x, side i y) = (z, side i w))
  have h₂ := congrArg forget (congrArg Prod.snd h)
  change forget (side i y) = forget (side i w) at h₂
  rw [forget_side, forget_side] at h₂
  exact Prod.ext (Prod.mk.inj h).1 h₂

set_option synthInstance.maxSize 2048 in
theorem wing_chart (i : Side) (x : Wing (outer i)) (hx : 0 < height x) : Chart 6 x :=
  Wing.product_chart (attaching i.1) (modify i.2) (Page.chart i.1) Double.chart x hx

set_option synthInstance.maxSize 2048 in
theorem left_chart (i : Side) (z : Octagon) (hz : z ∈ Hub.blade inner outer i) :
    Chart 6 z :=
  Hub.blade_chart _ _ _ (inner_injective i) (wing_chart i) z hz

end TopologyByExample.CWOctagon.Octagon
