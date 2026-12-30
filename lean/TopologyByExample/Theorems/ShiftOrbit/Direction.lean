/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Action
public import TopologyByExample.Theorems.RigidTraces.Codes
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Transporting a remote direction along a free orbit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces BooleanLuzin

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

open Classical in
/-- Prescribe the translate of the central direction on the orbit.
The values elsewhere are immaterial to the orbit topology. -/
def atPoint (x : Branch) : Ultrafilter Branch :=
  if h : x ∈ range a.orbit then
    (choice a.centre r).point.map (a.move h.choose)
  else (defaultDirection.point x)

theorem atPoint_orbit (g : G) :
    a.atPoint r (a.orbit g) = (choice a.centre r).point.map (a.move g) := by
  have h : a.orbit g ∈ range a.orbit := mem_range_self _
  rw [atPoint, dite_eq_left h, show h.choose = g from a.free h.choose_spec]

/-- Every translate still converges to the prescribed point and contains
every residual set. -/
def direction : Direction Branch where
  point := a.atPoint r
  converges x := by
    by_cases h : x ∈ range a.orbit
    · obtain ⟨g, rfl⟩ := h
      rw [atPoint_orbit, Ultrafilter.coe_map]
      exact (map_mono (choice a.centre r).converges).trans (a.move g).continuous.continuousAt
    rw [atPoint, dite_eq_right h]
    exact defaultDirection.converges x
  avoids x := by
    by_cases h : x ∈ range a.orbit
    · obtain ⟨g, rfl⟩ := h
      rw [atPoint_orbit, Ultrafilter.coe_map]
      exact (map_mono (choice a.centre r).avoids).trans_eq (a.move g).residual_map_eq
    rw [atPoint, dite_eq_right h]
    exact defaultDirection.avoids x

/-- Equivariance holds for all ordinary tests, including non-open ones. -/
theorem equivariant (g k : G) (U : Set Branch) :
    U ∈ (a.direction r).point (a.orbit (g * k)) ↔
      a.move g ⁻¹' U ∈ (a.direction r).point (a.orbit k) := by
  change U ∈ a.atPoint _ _ ↔ _ ∈ a.atPoint _ _
  rw [atPoint_orbit, atPoint_orbit, Ultrafilter.mem_map, Ultrafilter.mem_map,
    preimage_preimage, show (fun x ↦ a.move g (a.move k x)) = a.move (g * k) from
      funext fun _ ↦ (a.mul _ _ _).symm]

theorem at_centre : (a.direction r).point a.centre = (choice a.centre r).point := by
  change a.atPoint r a.centre = _
  conv => lhs; rw [← a.orbit_one]
  rw [atPoint_orbit, show ⇑(a.move 1) = id from funext a.unit, Ultrafilter.map_id]

/-- Remoteness is preserved under the group action. -/
theorem remote {x : Branch} (hx : x ∈ range a.orbit)
    {D : Set Branch} (ho : IsOpen D) (hd : Dense D) :
    ∃ V ∈ (a.direction r).point x, IsOpen V ∧ closure V ⊆ insert x D := by
  obtain ⟨g, rfl⟩ := hx
  have h : Dense (a.move g ⁻¹' D) := by
    rw [dense_iff_closure_eq, ← (a.move g).preimage_closure, hd.closure_eq, preimage_univ]
  obtain ⟨V, hv, hV, hs⟩ := (choice a.centre r).remote _ (ho.preimage (a.move g).continuous) h
  refine ⟨a.move g '' V, ?_, (a.move g).isOpenMap V hV, ?_⟩
  · change _ ∈ a.atPoint r _
    rw [atPoint_orbit, Ultrafilter.mem_map, preimage_image_eq _ (a.move g).injective]
    exact hv
  rw [← (a.move g).image_closure]
  rintro _ ⟨z, hz, rfl⟩
  rcases hs hz with he | hm
  · exact .inl (congrArg _ he)
  exact .inr hm

end Action

end TopologyByExample.ShiftOrbit
