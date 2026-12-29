/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Components
public import TopologyByExample.Theorems.FixedPointCubical.Reverse
public import TopologyByExample.Theorems.FixedPointCubical.Divide

/-!
# The hypotheses for cutting a wall of Euler characteristic two

The argument uses the Euler count and exactness of the mesh,
without identifying the surface up to homeomorphism. Injectivity
on each active locus will control translates in a double cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

/-- The class of closed connected walls carried through the cutting argument. -/
structure Sphere (π : X → Pt) (S : Set X) : Prop where
  orthogonal : Orthogonal π S
  connected : IsConnected S
  value : Cubical.value π S = 16
  oriented : ∃ σ, Directed π S σ
  injective (i : Axis) : InjOn π (locus π S i)

theorem Sphere.compact (s : Sphere π S) : IsCompact S := s.orthogonal.compact

theorem Sphere.without (s : Sphere π S) (hp : Sheet π) : WithoutBoundary π S :=
  s.oriented.choose_spec.without hp

theorem Sphere.regular (s : Sphere π S) (hp : Sheet π) : Regular π S :=
  (s.without hp).regular s.orthogonal hp

theorem Sphere.side (s : Sphere π S) (hp : Sheet π) : ∃ σ V, Side π S σ V := by
  obtain ⟨σ, he⟩ := s.oriented
  exact ⟨σ, he.side hp s.compact⟩

/-- One connected component of the intersection of two transverse walls. -/
structure Crossing (π : X → Pt) (S T C : Set X) : Prop where
  left : Sphere π S
  right : Sphere π T
  trans : Transverse π S T
  component : Component (S ∩ T) C

namespace Crossing

variable {C V : Set X} {σ : Signs}

theorem swap (h : Crossing π S T C) : Crossing π T S C :=
  ⟨h.right, h.left, h.trans.symm, by rw [inter_comm]; exact h.component⟩

theorem subset (h : Crossing π S T C) : C ⊆ S := h.component.subset.trans inter_subset_left

theorem compact (h : Crossing π S T C) : IsCompact C :=
  h.component.compact (h.left.compact.inter h.right.compact)

theorem orthogonal (h : Crossing π S T C) (hp : Sheet π) : Orthogonal π C :=
  h.component.orthogonal hp (h.left.orthogonal.inter h.right.orthogonal hp)

theorem near (h : Crossing π S T C) (hp : Sheet π) (hx : x ∈ C) :
    ∀ᶠ y in 𝓝 x, y ∈ S ∩ T ↔ y ∈ C :=
  h.component.near hp (h.left.orthogonal.inter h.right.orthogonal hp) hx

theorem model (h : Crossing π S T C) (hp : Sheet π) (hx : x ∈ C)
    {u v : Dir → Prop} (hu : Model π S x u) (hv : Model π T x v) :
    Model π C x (fun d ↦ u d ∧ v d) :=
  (hu.inter hv).congr (h.near hp hx)

theorem seam (h : Crossing π S T C) (hp : Sheet π) (hv : Side π T σ V) :
    ∀ᶠ t in fine, Seam π S C V t := by
  refine seam_fine hp (h.orthogonal hp) h.subset
    (fun _ hx ↦ hv.level hp h.right.orthogonal (h.swap.subset hx)) (fun x hx ↦ ?_)
  filter_upwards [h.near hp hx, hv.stable hp (h.swap.subset hx)] with y he hs hy hn
  exact hs fun ht ↦ hn (he.mp ⟨hy, ht⟩)

theorem value (h : Crossing π S T C) (hp : Sheet π) : Cubical.value π C = 0 := by
  refine (h.orthogonal hp).vanishes hp fun x hx ↦ ?_
  obtain ⟨σ, hs⟩ := h.left.oriented
  obtain ⟨τ, ht⟩ := h.right.oriented
  obtain ⟨f, hf, hu⟩ := hs x (h.subset hx)
  obtain ⟨g, hg, hv⟩ := ht x (h.swap.subset hx)
  obtain ⟨d, e, hd, he, hn, heq⟩ := (h.trans.apart hp hu hv).loop hf hg
    (hu.here.mp (h.subset hx)) (hv.here.mp (h.swap.subset hx))
  rw [(h.model hp hx hu hv).test hp]
  exact mass_loop hd he hn heq

end Crossing

end TopologyByExample.FixedPointIndex.Cubical
