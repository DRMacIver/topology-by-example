/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Boundary
public import TopologyByExample.Theorems.Banach.Shrinking.Rays

/-!
# The closed set parametrizing the boundary

At the base points corresponding to the boundary the entire disk
collapses to a single point. Neighbourhoods of these points give
simultaneous control on the polar coordinates of nearby fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E]

/-- Polar coordinates of the image, using an arbitrary direction at zero. -/
def coords (p : X × Disk E) : Tip X E × I := (tip p, radius p)

theorem continuousAt_coords {p : X × Disk E} (h : ‖p.2.val‖ = 1) :
    ContinuousAt coords p :=
  (continuousAt_tip (norm_pos_iff.mp (h.symm ▸ zero_lt_one))).prodMk_nhds
    continuous_radius.continuousAt

namespace FibreMap

variable (f : FibreMap X (Disk E))

/-- Base points at which the centre is sent to the boundary. -/
def edge := {x : X | ‖(f.g (x, centre E)).2.val‖ = 1}

omit [NormedSpace ℝ E] [Nontrivial E] in
theorem isClosed_edge : IsClosed f.edge :=
  isClosed_eq (continuous_subtypeVal.comp
    (f.cont.comp (continuous_id.prodMk continuous_const)).snd).norm continuous_const

omit [NormedSpace ℝ E] [Nontrivial E] in
theorem mem_edge (hf : CoversBoundary f) {p : X × Disk E} (hp : ‖p.2.val‖ = 1) :
    f.ρ p ∈ f.edge := by
  change ‖(f.g (f.ρ p, centre E)).2.val‖ = 1
  rw [(hf p hp).apply, hp]

omit [NormedSpace ℝ E] [Nontrivial E] in
theorem contracts_edge (hf : CoversBoundary f) {x : X} (hx : x ∈ f.edge) :
    Contracts f.g x (f.g (x, centre E)) := by
  have h := hf (f.g (x, centre E)) hx
  rw [f.recover] at h
  exact h

theorem eventually_coords (hf : CoversBoundary f) {x : X} (hx : x ∈ f.edge)
    {P : Tip X E × I → Prop}
    (hp : ∀ᶠ p in 𝓝 (tip (f.g (x, centre E)), (1 : I)), P p) :
    ∀ᶠ z in 𝓝 x, ∀ b, P (coords (f.g (z, b))) := by
  have h := continuousAt_coords (p := f.g (x, centre E)) hx
  have he : radius (f.g (x, centre E)) = 1 := Subtype.ext hx
  have hc : Tendsto coords (𝓝 (f.g (x, centre E))) (𝓝 (tip (f.g (x, centre E)), 1)) := by
    rwa [← he]
  exact f.contracts_edge hf hx _ (hc.eventually hp)

end FibreMap

end TopologyByExample.Banach.Shrinking
