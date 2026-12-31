/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Occupy

/-!
# The components of a solid boundary

On each active locus, the projected level identifies a single chart
label. The orientation and the resulting injectivity of projection
pass to every component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

theorem Generic.label (h : Generic P) {r : ℝ}
    (hi : r = (P i).lo l ∨ r = (P i).hi l)
    (hj : r = (P j).lo l ∨ r = (P j).hi l) : i = j := by
  rcases hi with hi | hi <;> rcases hj with hj | hj
  · exact h.low l (hi.symm.trans hj)
  · exact (h.separate i j l (hi.symm.trans hj)).elim
  · exact (h.separate j i l (hj.symm.trans hi)).elim
  exact h.high l (hi.symm.trans hj)

theorem Component.figure (hc : Component S T) (hp : Sheet π) (hs : Orthogonal π S)
    (hx : x ∈ T) : Cubical.figure π T x = Cubical.figure π S x :=
  ((hs.model x).congr (hc.near hp hs hx)).test hp

theorem Component.directed (hc : Component S T) (hp : Sheet π) (hs : Orthogonal π S)
    (hd : Directed π S σ) : Directed π T σ := by
  intro x hx
  obtain ⟨f, hf, hm⟩ := hd x (hc.subset hx)
  exact ⟨_, hf, hm.congr (hc.near hp hs hx)⟩

theorem Component.locus (hc : Component S T) (hp : Sheet π) (hs : Orthogonal π S)
    (l : Axis) : Cubical.locus π T l ⊆ Cubical.locus π S l := by
  intro x hx
  rw [Cubical.locus, mem_ofPred_eq, hc.figure hp hs
    (locus_subset hp (hc.compact hs.compact).isClosed l hx)] at hx
  exact hx

namespace Packed

variable [Finite ι] (h : Packed π U A V P)

include h

theorem injective (l : Axis) : InjOn π (locus π (frontier (solid π V P)) l) := by
  intro x hx y hy he
  obtain ⟨i, hi, h₁⟩ := h.active hx
  obtain ⟨j, hj, h₂⟩ := h.active hy
  rw [← he] at h₂
  have hh := h.generic.label h₁ h₂
  subst j
  exact h.toAtlas.inj i hi.1 hj.1 he

theorem regular : Regular π (frontier (solid π V P)) :=
  (h.directed.without h.sheet).regular h.orthogonal h.sheet

theorem sphere (hc : Component (frontier (solid π V P)) S) (he : value π S = 16) :
    Sphere π S :=
  ⟨hc.orthogonal h.sheet h.orthogonal, hc.connected, he,
    ⟨_, hc.directed h.sheet h.orthogonal h.directed⟩,
    fun l ↦ (h.injective l).mono (hc.locus h.sheet h.orthogonal l)⟩

end Packed

end TopologyByExample.FixedPointIndex.Cubical
