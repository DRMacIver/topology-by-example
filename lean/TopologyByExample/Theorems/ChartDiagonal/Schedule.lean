/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Requests
public import TopologyByExample.Theorems.NormalSurface.Coordinate

/-!
# Listing countable subsets of the lifted space

The surface plan already lists countable sets of points. There are as
many labelled points as base points, so a fixed bijection lets us use
the same list for the lifted sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

open Cardinal

theorem lift_equipotent : Nonempty (Point ≃ Total Point) := by
  let f : Point ≃ ℝ × ℝ :=
    ⟨fun p ↦ (p.x, p.y), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  let g : Total Point ≃ Point × ℝ :=
    ⟨fun p ↦ (p.base, p.label), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #Point = 𝔠 := by
    rw [mk_congr f, mk_prod, mk_real, lift_id, continuum_mul_self]
  apply Cardinal.eq.mp
  rw [mk_congr g, mk_prod, mk_real, h, lift_id, continuum_mul_self]

/-- A fixed coding of labels by points of the surface, independent of
the topologies. -/
def code : Point ≃ Total Point := lift_equipotent.some

/-- The countable sets to be considered at the given stage. -/
def requests (e : Plan) (i : Stage) : Set (Set (Total Point)) :=
  image code '' e.sets i

theorem requests_countable (e : Plan) (i : Stage) : (requests e i).Countable :=
  (e.countable i).image _

theorem listed (e : Plan) {D : Set (Total Point)} (hd : D.Countable) (hn : D.Nonempty) :
    ∃ i : Stage, ∀ j > i, D ∈ requests e j := by
  obtain ⟨i, hi⟩ := e.listed (hd.image code.symm) (hn.image _)
  refine ⟨i, fun j hj ↦ ⟨code.symm '' D, ⟨i, hj, hi.symm⟩, ?_⟩⟩
  rw [image_image]
  simp

/-- The horizontal coordinate added at stage `i`. -/
def origin (e : Plan) (i : Stage) := e.rank.symm i

theorem origin_domain (e : Plan) (i : Stage) (y : ℝ) :
    (⟨origin e i, y⟩ : Point) ∈ (e.row i).domain := by
  rw [(e.entry i).domain]
  exact Or.inr (e.rank.apply_symm_apply i).le

theorem earlier_gap (e : Plan) {i j : Stage} (hj : j < i) {p : Point}
    (hp : p ∈ (e.row j).domain) : 0 < gap (origin e i) p := by
  rw [(e.entry j).domain] at hp
  apply gap_pos
  refine hp.imp_right fun h he ↦ ?_
  rw [he, origin, e.rank.apply_symm_apply] at h
  exact hj.not_ge h

end TopologyByExample.ChartDiagonal
