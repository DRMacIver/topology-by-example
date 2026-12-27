/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphRoutes

/-!
# Assigned points and unassigned verticals along a route

A route preserves the current graph and the complement of its
horizontal domain. This also holds for each individual traversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

variable {a : Frame} {J : Jobs} {S : Set Plane} {d : Draft}
    {x y : Plane} {l : List Step}

namespace Finished

variable (f : Finished a J S d)

include f

theorem old_maps (h : Old a.maps x y) (hx : x ∈ S) : y ∈ S := by
  obtain ⟨g, hg, rfl⟩ := h
  exact f.stable.maps _ hg _ hx

theorem old_fresh (h : Old a.maps x y) (hx : x.1 ∉ domain S) : y.1 ∉ domain S := by
  obtain ⟨g, hg, rfl⟩ := h
  exact f.stable.fresh_point a.closed hg hx

theorem step_maps (b : Step) (h : b.start d ∈ S) : b.finish d ∈ S := by
  rcases b with ⟨(_ | _), q⟩
  · have hz := f.back (d.skew q) h
    rwa [Skew.symm_apply_apply] at hz
  exact f.forward q h

theorem step_fresh (b : Step) (h : (b.start d).1 ∉ domain S) :
    b.point.1 ∉ domain S ∧ (b.finish d).1 ∉ domain S := by
  have he (q : Plane) : (d.skew q).1 ∈ domain S ↔ q.1 ∈ domain S := by
    constructor
    · rintro ⟨p, hp, hp'⟩
      refine ⟨_, f.back p hp, ?_⟩
      change d.axis.symm p.1 = q.1
      rw [hp']
      exact d.axis.symm_apply_apply _
    rintro ⟨p, hp, hp'⟩
    exact ⟨_, f.forward p hp, congrArg d.axis hp'⟩
  rcases b with ⟨(_ | _), q⟩
  · have hn := fun h' ↦ h ((he q).mpr h')
    exact ⟨hn, hn⟩
  exact ⟨h, fun h' ↦ h ((he q).mp h')⟩

theorem route_maps (h : Route a.maps d x l y) (hx : x ∈ S) : y ∈ S := by
  induction l generalizing x with
  | nil =>
    rw [Route] at h
    exact f.old_maps h hx
  | cons b l ih =>
    rw [Route] at h
    exact ih h.2 (f.step_maps b (f.old_maps h.1 hx))

theorem route_fresh (h : Route a.maps d x l y) (hx : x.1 ∉ domain S) :
    y.1 ∉ domain S := by
  induction l generalizing x with
  | nil =>
    rw [Route] at h
    exact f.old_fresh h hx
  | cons b l ih =>
    rw [Route] at h
    exact ih h.2 (f.step_fresh b (f.old_fresh h.1 hx)).2

end Finished

end TopologyByExample.JonesGraph
