/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Local.Sphere
public import TopologyByExample.Theorems.PL.Local.Star
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.TypeStar

/-!
# Links at manifold points of finite order complexes

When a vertex has a chart with values in a real normed space, the order complex of all
other comparable elements has the homotopy type of its unit sphere. This compares two
bases of punctured neighborhoods and does not assume the chart is piecewise linear.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open ContinuousMap Set

/-- A chart with values in a real normed space exhibits the unit sphere as a local link. -/
theorem IsLocalLink.of_at {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {x : X} (h : LocalModels.At x E) :
    IsLocalLink x (Metric.sphere (0 : E) 1) := by
  obtain ⟨e, hx⟩ := h
  exact IsLocalLink.comap e (IsLocalLink.sphere _) hx

/-- The link of any vertex admitting a normed space chart is homotopy equivalent to
the unit sphere in the model space. -/
theorem homotopyEquiv_link_of_at {P : Type*} [PartialOrder P] [Fintype P] (p : P)
    [Fintype ↥(Iio p ∪ Ioi p)] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (h : LocalModels.At (McCord.Realization.vertex p) E) :
    Nonempty (McCord.Realization ↥(Iio p ∪ Ioi p) ≃ₕ Metric.sphere (0 : E) 1) :=
  (VertexStar.isLocalLink p).unique (IsLocalLink.of_at h)

end TopologyByExample.PL
