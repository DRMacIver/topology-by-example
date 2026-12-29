/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.DegreeRay

/-!
# The degree at the edge of a piece

At a boundary ray the two masks must depend on different free
coordinates. The half on a prescribed side has a single quadrant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

variable {t : Bool}

theorem wall.other (h : f.wall (ray i t)) : ∃ j, i ≠ j ∧ f.uses j := by
  obtain ⟨j, hj, he⟩ := h.free
  refine ⟨j, ?_, hj⟩
  rintro rfl
  rw [ray_self] at he
  contradiction

theorem apart.axes (ha : f.apart g) (hw : f.wall (ray i t)) (hv : g.wall (ray i t)) :
    ∃ j k, Tri i j k ∧ f.uses j ∧ g.uses k := by
  obtain ⟨j, hj, hfj⟩ := hw.other
  obtain ⟨k, hk, hgk⟩ := hv.other
  exact ⟨_, _, ⟨hj, hk, fun e ↦ ha hfj (e.symm ▸ hgk)⟩, hfj, hgk⟩

theorem Inc.one (hf : f.Inc p) (hg : g.Inc p) (ha : f.apart g) (hd : IsRay d)
    (hw : f.wall d) (hv : g.wall d) : ∃! e, f.sector g d e := by
  obtain ⟨i, t, rfl⟩ := hd
  obtain ⟨j, k, h, hj, hk⟩ := ha.axes hw hv
  have hq : f.wall (quad j (fill (ray i t) p)) := by
    rw [hf.upper hw h.ij, ← h.flip.slice_update, ignore (ha.symm hk)]
    exact (hf.boundary.mp hw).2
  refine ⟨_, sector_top h.ij _ hq (hg.boundary.mp hv).1, fun e he ↦ ?_⟩
  rcases h.quad_options t p he.1 he.2.1 with rfl | rfl | rfl | h'
  · have hm := hg.test.mp he.2.2.2
    rw [quad_fill, ignore (ha hj)] at hm
    exact ((hg.boundary.mp hv).2 hm).elim
  · exact (ha he.2.2.1.normal hk).elim
  · exact (ha he.2.2.1.normal hk).elim
  exact h'

theorem sector.full (hm : g.meets d) (hn : ¬g.wall d) :
    f.sector g d e ↔ f.sector Mask.all d e := by
  refine ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2.1, meets_all _⟩, fun h ↦ ?_⟩
  let b := fill e (fun _ ↦ true)
  have hb := part_fill e (fun _ ↦ true)
  exact ⟨h.1, h.2.1, h.2.2.1, ⟨b, hb, by_contra fun hn' ↦
    hn ⟨hm, ⟨b, h.2.1.trans hb, hn'⟩⟩⟩⟩

theorem Inc.paired (hf : f.Inc p) (hr : IsRay d) (hs : f.piece g d) (hn : ¬g.wall d) :
    ∃ a b, a ≠ b ∧ ∀ e, f.sector g d e ↔ e = a ∨ e = b := by
  obtain ⟨a, b, hn', he⟩ := hf.two hr hs.1
  exact ⟨a, b, hn', fun e ↦ (sector.full hs.2 hn).trans (he e)⟩

theorem Inc.thin (hf : f.Inc p) (hr : IsRay d) {x y z : Dir} (hx : f.sector g d x)
    (hy : f.sector g d y) (hz : f.sector g d z) (hne : x ≠ y) : z = x ∨ z = y := by
  obtain ⟨a, b, -, he⟩ := hf.two hr hx.part.1
  have hu (u : Dir) (h : f.sector g d u) := (he u).mp
    ⟨h.1, h.2.1, h.2.2.1, meets_all _⟩
  have := hu x hx
  have := hu y hy
  have := hu z hz
  grind

theorem Inc.sector_ray (hf : f.Inc p) (hg : g.Inc p) (ha : f.apart g)
    (hr : IsRay d) (hs : f.piece g d) : ∃ e, f.sector g d e := by
  by_cases hv : g.wall d
  · exact (hf.one hg ha hr hs.1 hv).exists
  obtain ⟨a, _, -, he⟩ := hf.paired hr hs hv
  exact ⟨a, (he a).mpr (.inl rfl)⟩

end TopologyByExample.FixedPointIndex.Cubical.Mask
