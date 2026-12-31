/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Piece
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Euler count of either half

A lattice vertex on the seam supplies a boundary edge. Thus each
half contributes at most eight, while their sum is sixteen since
the seam contributes zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Cut

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {S T C A B D E V : Set X} {i j k : Axis} {d e : Dir}

theorem upper (h : Cut π S T C A B) (hp : Sheet π) : value π A ≤ 8 := by
  have hc := h.crossing.orthogonal hp
  obtain ⟨U, hu, ha⟩ := hp.padding h.split.left
  obtain ⟨t, g, he⟩ := ((Grid.carried hp (h.regular hp) hu ha).and
    (hc.aligned hp h.crossing.compact)).exists
  have := g.grid.finite
  obtain ⟨s, hf⟩ := g.grid.mesh.exists_fits
  obtain ⟨x, hx⟩ := h.crossing.component.connected.nonempty
  obtain ⟨v, hv⟩ := g.round (h.split.into hx)
  have ht := g.grid.round_closed (he x hx) hc.compact.isClosed hx hv
  obtain ⟨i, u, hv'⟩ := h.lone hp ht
  exact (g.boundary hf h.split.left_connected (v := v) hv').1

theorem value (h : Cut π S T C A B) (hp : Sheet π) : Cubical.value π A = 8 := by
  have ha := h.upper hp
  have hb := h.swap.upper hp
  have he := (h.orthogonal hp).additive (h.swap.orthogonal hp) hp
  rw [h.split.union, h.split.inter, h.crossing.left.value, h.crossing.value hp] at he
  omega

assert_standard_axioms value

end TopologyByExample.FixedPointIndex.Cubical.Cut
