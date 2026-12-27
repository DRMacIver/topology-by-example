/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphEnlarge

/-!
# Stability for a countable extension containing the matching map

Each product of old maps and the new one carries points along
routes. The no-conflict result supplies the stabilizer condition
for the enlarged group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

/-- The map acts by routes in both directions. -/
def Routed (G : Set Skew) (d : Draft) (g : Skew) : Prop :=
  ∀ x, (∃ l, Route G d x l (g x)) ∧ (∃ l, Route G d (g x) l x)

namespace Routed

variable {G : Set Skew} {d : Draft} {g k : Skew}

theorem old (hc : ClosedGroup G) (hg : g ∈ G) : Routed G d g := by
  intro x
  refine ⟨⟨[], ?_⟩, [], ?_⟩ <;> rw [Route]
  · exact ⟨g, hg, rfl⟩
  exact ⟨_, hc.symm hg, g.symm_apply_apply _⟩

theorem added (hc : ClosedGroup G) (d : Draft) : Routed G d d.skew := fun x ↦
  ⟨⟨_, Route.single (d := d) hc ⟨true, x⟩⟩, _, Route.single (d := d) hc ⟨false, x⟩⟩

theorem inverse (h : Routed G d g) : Routed G d g.symm := by
  intro x
  have hx := h (g.symm x)
  rw [Skew.apply_symm_apply] at hx
  exact hx.symm

theorem trans (hc : ClosedGroup G) (h : Routed G d g) (h' : Routed G d k) :
    Routed G d (g.trans k) := by
  intro x
  obtain ⟨⟨l, hl⟩, m, hm⟩ := h x
  obtain ⟨⟨s, hs⟩, t, ht⟩ := h' (g x)
  rw [Skew.trans_apply]
  exact ⟨⟨_, hl.append hs hc⟩, _, ht.append hm hc⟩

end Routed

theorem Finished.generate {a : Frame} {J : Jobs} {S : Set Plane} {d : Draft}
    (f : Finished a J S d) (hb : Blocked a.maps S d) :
    ∃ H ⊇ a.maps, d.skew ∈ H ∧ H.Countable ∧ ClosedGroup H ∧ Stable H S := by
  have hp : ∀ g ∈ insert d.skew a.maps, Routed a.maps d g := by
    rintro g (rfl | h)
    · exact Routed.added a.closed _
    exact Routed.old a.closed h
  obtain ⟨H, hs, hc, hg, hr⟩ :=
    countable_group (a.countable.insert d.skew) (Or.inr a.closed.refl) hp
      (fun _ h ↦ h.inverse) (fun _ _ ↦ Routed.trans a.closed)
  refine ⟨H, fun _ h ↦ hs (Or.inr h), hs (Or.inl rfl), hc, hg, f.stable.single, ?_, ?_⟩
  · intro g hm x hx
    obtain ⟨_, h⟩ := (hr _ hm x).1
    exact f.route_maps h hx
  intro g hm x hx he
  obtain ⟨_, h⟩ := (hr _ hm x).1
  exact (f.route_safe hb h hx he.symm).symm

end TopologyByExample.JonesGraph
