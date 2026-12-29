/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.FanPrism

/-!
# A polygonal fan over a core arc

Both the radius and the core parameter can be read from the image.
At positive radius a unique band and parameter are then recovered by
assigning every seam to its following sector. Every sufficiently small
prism coordinate over the arc lies in the union of the sectors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Page

open Bridge Triangle

variable (b : Bool) (i : Fin 3) (K : Set Turn)

theorem sector_fan (hK : InjOn (wind (mult b i)) K) :
    Fan (cycle b i) (sector b i K) := by
  refine ⟨sector_cont _ _ _, ?_, sector_seam _ _ _, ?_⟩
  · intro j l s t y
    rw [sector_zero, sector_zero]
  intro a c r u s t y z hs ht he
  have hr : r = u := radius_inj (Subtype.ext (by
    rw [← sector_radius b i K a r s y, he, sector_radius]))
  have hy : y = z := by
    have he' := sector_angle b i K a r s y
    rw [he, sector_angle] at he'
    exact Subtype.ext (hK y.property z.property (congrArg (fun p : Cuffs ↦ p.2) he'.symm))
  subst u z
  refine ⟨rfl, rfl, fun hn ↦ ?_⟩
  rcases a with ⟨j, k⟩
  rcases c with ⟨j', k'⟩
  simp only [sector] at he
  obtain ⟨rfl, rfl, hx⟩ := separated hn hs ht he
  have hj : j = j' := by
    apply shift_inj b i (pace k s)
    simpa only [sub_sub_cancel] using congrArg (fun x ↦ y.val - x) hx
  subst j'
  exact ⟨rfl, rfl⟩

theorem sector_cover (k : Fin 3) (h u : I) (x : Turn)
    (hd : h.val + (distance k u).val < 3 / 4)
    (ha : along b i k u x ∈ wind (mult b i) '' K) :
    prism b i k h u x ∈ Fan.region (sector b i K) := by
  obtain ⟨y, hy, he⟩ := ha
  rcases bands_cases k with rfl | rfl | rfl
  · obtain ⟨r, s, _, hr, hs⟩ := Triangle.cover h u hd
    obtain ⟨j, hj⟩ := shift_onto b i 0 y x (by rw [Path.source, add_zero]; exact he.symm)
    refine ⟨(j, 0), r, s, ⟨y, hy⟩, ?_⟩
    change prism b i 0 (leg r s) (leg r (σ s)) (y - shift b i j 0) = _
    rw [hr, hs, hj]
  · change h.val + 0 < 3 / 4 at hd
    obtain ⟨r, _, hr⟩ := radius_surj h (by rwa [add_zero] at hd)
    obtain ⟨j, hj⟩ := shift_onto b i u y x he.symm
    refine ⟨(j, 1), r, u, ⟨y, hy⟩, ?_⟩
    change prism b i 1 (radius r) u (y - shift b i j u) = _
    rw [hr, hj]
  obtain ⟨r, s, _, hr, hs⟩ := Triangle.cover u h (by rw [add_comm]; exact hd)
  obtain ⟨j, hj⟩ := shift_onto b i 1 y x (by rw [Path.target, add_zero]; exact he.symm)
  refine ⟨(j, 2), r, s, ⟨y, hy⟩, ?_⟩
  change prism b i 2 (leg r (σ s)) (leg r s) (y - shift b i j 1) = _
  rw [hr, hs, hj]

end TopologyByExample.CWOctagon.Page
