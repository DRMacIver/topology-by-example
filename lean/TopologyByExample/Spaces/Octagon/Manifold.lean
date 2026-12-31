/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.CornerFan
public import TopologyByExample.Spaces.Octagon.LeftCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle024

/-!
# The octagon is locally Euclidean

The page interiors cover every point off the central product of two
surfaces. Over that product the eight sectors give a plane transverse
to four Euclidean coordinates. The resulting six-dimensional complex
is homogeneous by connectedness and chart-supported homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CWOctagon.Octagon

theorem chart (z : Octagon) : Chart 6 z := by
  rcases z with ⟨x, y⟩ | ⟨i, w⟩ | ⟨t, i, w⟩
  · rcases y with y | ⟨j, y⟩ | ⟨s, j, y⟩
    · exact corner_chart x y
    · exact right_chart j x _ rfl
    exact right_chart j x _ rfl
  · exact left_chart i _ rfl
  exact left_chart i _ rfl

theorem fixed : LocalModels.Fixed false Octagon := ⟨6, chart⟩

theorem homogeneous : HomogeneousSpace Octagon := LocalModels.homogeneous fixed

end TopologyByExample.CWOctagon.Octagon
