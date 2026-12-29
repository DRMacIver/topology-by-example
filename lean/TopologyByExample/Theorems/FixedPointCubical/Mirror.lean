/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Projection

/-!
# The sheet interchange

The free involution preserves all coordinates. A wall and its image
are automatically transverse by injectivity on each active locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q V W : Set X} {j : X → X} {σ τ : Signs} {i : Axis}
  {u : Dir → Prop} {w : X → Pt}

/-- The coordinate-preserving free involution of a double cover. -/
structure Mirror (π : X → Pt) (j : X → X) : Prop extends Over π π j where
  inv : Function.Involutive j
  free (x : X) : j x ≠ x

namespace Mirror

theorem mem (h : Mirror π j) : x ∈ j '' S ↔ j x ∈ S := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    rwa [h.inv]
  exact fun hx ↦ ⟨_, hx, h.inv x⟩

theorem twice (h : Mirror π j) (S : Set X) : j '' (j '' S) = S := by
  ext x
  rw [h.mem, h.mem, h.inv]

theorem mem_iff (h : Mirror π j) : j x ∈ j '' S ↔ x ∈ S := by
  rw [h.mem, h.inv]

theorem sphere (h : Mirror π j) (hp : Sheet π) (hs : Sphere π S) :
    Sphere π (j '' S) :=
  h.toOver.sphere hp hp h.inv.injective.injOn hs

theorem trans (h : Mirror π j) (hp : Sheet π) (hs : Sphere π S) :
    Transverse π S (j '' S) := by
  intro x i hx hy
  have he : x ∈ locus π (j '' S) i := hy
  rw [h.toOver.locus hp hp h.inv.injective.injOn hs.orthogonal, h.mem] at he
  exact h.free x (hs.injective i he hx (h.coord _))

theorem model (h : Mirror π j) (hp : Sheet π) (hm : Model π S x u) :
    Model π (j '' S) (j x) u := by
  unfold Model
  rw [← h.nhds hp hp, eventually_map]
  filter_upwards [hm] with y hy
  rw [h.mem_iff, h.coord x, h.coord y]
  exact hy

theorem side (h : Mirror π j) (hp : Sheet π) (hv : Side π S σ V) :
    Side π (j '' S) σ (j '' V) := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨f, hf, hm, hn⟩ := hv _ hx
  rw [h.coord x]
  exact ⟨_, hf, h.model hp hm, h.model hp hn⟩

theorem beside (h : Mirror π j) (hp : Sheet π) (hv : Beside S C V A) :
    Beside (j '' S) (j '' C) (j '' V) (j '' A) := by
  rintro _ ⟨x, hx, rfl⟩
  rw [← h.nhds hp hp, eventually_map]
  filter_upwards [hv _ hx] with y hy
  rw [h.mem_iff, h.mem_iff, h.mem_iff]
  exact hy

theorem split (h : Mirror π j) (hv : Split S C A B) :
    Split (j '' S) (j '' C) (j '' A) (j '' B) :=
  ⟨hv.left.image h.continuous, hv.right.image h.continuous,
    hv.left_connected.image _ h.continuous.continuousOn,
    hv.right_connected.image _ h.continuous.continuousOn, by rw [← image_union, hv.union],
    by rw [← image_inter h.inv.injective, hv.inter]⟩

end Mirror

end TopologyByExample.FixedPointIndex.Cubical
