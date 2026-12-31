/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Radial
public import TopologyByExample.Theorems.FixedPointCubical.Additive

/-!
# The finite components of a compact orthogonal set

Every component is compact and is isolated from the other ones.
It inherits the local figures and their levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B : Set X}

/-- Components represented by their underlying sets. -/
def parts (S : Set X) : Set (Set X) := connectedComponentIn S '' S

/-- Membership in the family of components. -/
def Component (S A : Set X) : Prop := A ∈ parts S

theorem component_of (hx : x ∈ S) : Component S (connectedComponentIn S x) :=
  ⟨x, hx, rfl⟩

theorem Orthogonal.parts_finite (h : Orthogonal π S) (hp : Sheet π) : (parts S).Finite := by
  apply finite_local h.compact
  intro x hx
  exact ((h.model x).component hp hx).mono fun _ hy hy' ↦ (connectedComponentIn_eq (hy hy')).symm

namespace Component

theorem connected (h : Component S A) : IsConnected A := by
  obtain ⟨_, hx, rfl⟩ := h
  exact isConnected_connectedComponentIn_iff.mpr hx

theorem subset (h : Component S A) : A ⊆ S := by
  obtain ⟨_, _, rfl⟩ := h
  exact connectedComponentIn_subset ..

theorem eq (h : Component S A) (hx : x ∈ A) : A = connectedComponentIn S x := by
  obtain ⟨_, _, rfl⟩ := h
  exact connectedComponentIn_eq hx

theorem maximal (h : Component S A) (hc : IsPreconnected B)
    (hb : B ⊆ S) (ha : (A ∩ B).Nonempty) : B ⊆ A := by
  obtain ⟨x, hx, hx'⟩ := ha
  rw [h.eq hx]
  exact hc.subset_connectedComponentIn hx' hb

theorem unique (h : Component S A) (h' : Component S B) (ha : (A ∩ B).Nonempty) : A = B := by
  obtain ⟨_, hx, hy⟩ := ha
  exact (h.eq hx).trans (h'.eq hy).symm

theorem closed (h : Component S A) (hs : IsClosed S) : IsClosed A := by
  rw [← closure_subset_iff_isClosed]
  obtain ⟨x, hx⟩ := h.connected.nonempty
  exact h.maximal h.connected.isPreconnected.closure (closure_minimal h.subset hs)
    ⟨x, hx, subset_closure hx⟩

theorem compact (h : Component S A) (hs : IsCompact S) : IsCompact A :=
  hs.of_isClosed_subset (h.closed hs.isClosed) h.subset

theorem near (h : Component S A) (hp : Sheet π) (hs : Orthogonal π S) (hx : x ∈ A) :
    ∀ᶠ y in 𝓝 x, y ∈ S ↔ y ∈ A := by
  filter_upwards [(hs.model x).component hp (h.subset hx)] with y hy
  exact ⟨fun h' ↦ (h.eq hx).symm ▸ hy h', fun h' ↦ h.subset h'⟩

theorem orthogonal (h : Component S A) (hp : Sheet π) (hs : Orthogonal π S) : Orthogonal π A :=
  hs.part hp (h.compact hs.compact) fun _ ↦ h.near hp hs

end Component

end TopologyByExample.FixedPointIndex.Cubical
