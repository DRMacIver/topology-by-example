/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSkew

/-!
# Orbits of first coordinates

A group of skew maps preserves the unassigned verticals of an
invariant partial graph. On each such vertical we will require
every stabilizer to act as the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

/-- A group of skew maps. -/
structure ClosedGroup (G : Set Skew) : Prop where
  refl : Skew.refl ∈ G
  trans : ∀ {g h}, g ∈ G → h ∈ G → g.trans h ∈ G
  symm : ∀ {g}, g ∈ G → g.symm ∈ G

/-- First coordinates already assigned. -/
def domain (S : Set Plane) : Set ℝ := Prod.fst '' S

/-- Horizontal orbit of a first coordinate. -/
def orbit (G : Set Skew) (x : ℝ) : Set ℝ :=
  (fun g : Skew ↦ g.base x) '' G

/-- Points on previously unassigned verticals cannot be moved by
the horizontal stabilizer of their first coordinate. -/
def Safe (G : Set Skew) (S : Set Plane) : Prop :=
  ∀ g ∈ G, ∀ p : Plane, p.1 ∉ domain S → (g p).1 = p.1 → g p = p

/-- An invariant partial graph with trivial action on the fibres
of the remaining horizontal stabilizers. -/
structure Stable (G : Set Skew) (S : Set Plane) : Prop where
  single : Single S
  maps : ∀ g ∈ G, ∀ p ∈ S, g p ∈ S
  safe : Safe G S

variable {G : Set Skew} {S : Set Plane} {g : Skew} {x : ℝ}

theorem domain_mono {T : Set Plane} (h : S ⊆ T) : domain S ⊆ domain T := image_mono h

theorem Stable.assigned (h : Stable G S) (hg : g ∈ G) (hx : x ∈ domain S) :
    g.base x ∈ domain S := by
  obtain ⟨p, hp, rfl⟩ := hx
  exact ⟨g p, h.maps g hg p hp, rfl⟩

theorem Stable.fresh (h : Stable G S) (hc : ClosedGroup G) (hg : g ∈ G)
    (hx : x ∉ domain S) : g.base x ∉ domain S := by
  intro ho
  exact hx (g.base.symm_apply_apply x ▸ h.assigned (hc.symm hg) ho)

theorem Stable.fresh_point (h : Stable G S) (hc : ClosedGroup G) (hg : g ∈ G)
    {p : Plane} (hp : p.1 ∉ domain S) : (g p).1 ∉ domain S :=
  h.fresh hc hg hp

/-- Outside the assigned domain two old images of the same point
agree as soon as their first coordinates agree. -/
theorem Stable.coherent (h : Stable G S) (hc : ClosedGroup G) {g k : Skew}
    (hg : g ∈ G) (hk : k ∈ G) {p : Plane} (hp : p.1 ∉ domain S)
    (he : (g p).1 = (k p).1) : g p = k p := by
  have hf : (g.trans k.symm p).1 = p.1 := by
    change k.base.symm (g p).1 = p.1
    rw [he, Skew.fst, AxisMap.symm_apply_apply]
  have hr := h.safe _ (hc.trans hg (hc.symm hk)) p hp hf
  rw [Skew.trans_apply] at hr
  exact k.symm.injective (hr.trans (k.symm_apply_apply p).symm)

end TopologyByExample.JonesGraph
