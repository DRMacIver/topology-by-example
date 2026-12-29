/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Sphere

/-!
# Cutting along a transverse component

On a sufficiently fine mesh the Euler count gives potentials.
Apply the seam colouring and keep track of the side on which
each half lies locally along the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C V : Set X} {σ : Signs}

/-- A closed decomposition with a chosen local side of the transverse
wall describing each half. -/
structure Cut (π : X → Pt) (S T C A B : Set X) : Prop where
  crossing : Crossing π S T C
  split : Split S C A B
  positive : ∃ σ V, Side π T σ V ∧ Beside S C V A
  negative : ∃ σ V, Side π T σ V ∧ Beside S C V B

theorem Cut.swap (h : Cut π S T C A B) : Cut π S T C B A :=
  ⟨h.crossing, h.split.swap, h.negative, h.positive⟩

theorem Sheet.padding (hp : Sheet π) (hs : IsCompact S) : ∃ U, IsCompact U ∧ S ⊆ interior U := by
  let := hp.weaklyLocallyCompact
  exact exists_compact_superset hs

theorem Crossing.cut_with (h : Crossing π S T C) (hp : Sheet π) (hv : Side π T σ V) :
    ∃ A B, Cut π S T C A B ∧ Beside S C V A ∧ Beside S C (T ∪ Vᶜ) B := by
  obtain ⟨U, hu, ht⟩ := hp.padding h.left.compact
  obtain ⟨t, hc, he⟩ := ((Grid.carried hp (h.left.regular hp) hu ht).and (h.seam hp hv)).exists
  have := hc.grid.finite
  obtain ⟨s, hf⟩ := hc.grid.mesh.exists_fits
  have hs := (hc.closed hf h.left.connected (h.left.without hp)).2.mp h.left.value
  obtain ⟨A, B, hb, h₁, h₂⟩ := he.split hc hf h.left.connected h.component.connected
    (h.swap.subset.trans hv.mem) hs
  have h₃ : Beside S C (T ∪ Vᶜ) B := by
    intro x hx
    filter_upwards [h.near hp hx, h₂ x hx] with y hy he
    grind
  exact ⟨A, B, ⟨h, hb, ⟨_, _, hv, h₁⟩, ⟨_, _, hv.other, h₃⟩⟩, h₁, h₃⟩

theorem Crossing.cut (h : Crossing π S T C) (hp : Sheet π) : ∃ A B, Cut π S T C A B := by
  obtain ⟨σ, V, hv⟩ := h.right.side hp
  obtain ⟨A, B, ht, -⟩ := h.cut_with hp hv
  exact ⟨A, B, ht⟩

theorem Beside.model (h : Beside S C V A) (hx : x ∈ C)
    {f g : Mask} (hf : Model π S x f.wall) (hg : Model π V x g.meets) :
    Model π A x (f.piece g) :=
  (hf.inter hg).congr ((h x hx).mono fun _ he ↦ he.symm)

end TopologyByExample.FixedPointIndex.Cubical
