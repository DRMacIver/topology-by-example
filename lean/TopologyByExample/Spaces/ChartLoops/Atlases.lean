/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartLoops.Sides
public import TopologyByExample.Spaces.RudinDiagonal.Charts
import all TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Spaces.RudinDiagonal.Atlas

/-!
# The two Rudin atlases satisfy the same ordering condition

A copied panel agrees locally with the panel of a direct dependency
after reparametrising the vertical coordinate. Thus both panels have
the same lower abscissa at the point of agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

namespace Rudin

open RudinManifold RudinManifold.Panel

/-- The original piecewise linear atlas. -/
def original : Atlas Space where
  raw := Equiv.refl _
  face := sheet
  embedding := embedding_run
  good := sheet_good
  root := rfl
  central a := (chart a).anchor
  previous := by
    intro a x hx hn
    obtain ⟨b, hb, e, he⟩ := (chart_spec a).2 x hx hn
    refine ⟨b, hb, ?_⟩
    change ((chart a).p x).1 = true at hx
    rw [he.eq_of_nhds] at hx
    exact hx

/-- The atlas with vertical changes by translations. -/
def translated : Atlas RudinDiagonal.Surface where
  raw := Equiv.refl _
  face := RudinDiagonal.face
  embedding := RudinDiagonal.embedding
  good := RudinDiagonal.good
  root := rfl
  central a := (RudinDiagonal.panel a).anchor
  previous := by
    intro a x hx hn
    obtain ⟨b, hb, e, _, he⟩ := (RudinDiagonal.spec a).2 x hx hn
    refine ⟨b, hb, ?_⟩
    change ((RudinDiagonal.panel a).p x).1 = true at hx
    rw [he.eq_of_nhds] at hx
    exact hx

end Rudin

end TopologyByExample.ChartLoops
