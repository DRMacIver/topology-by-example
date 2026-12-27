/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Meets

/-!
# Reading branch points and extra directions from displayed combs

On the open spine, branch points are exactly the sites with nonempty
side orders. A second extra direction is equivalent to two positions
in the side order having no common predecessor there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}
variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r p : X} {e : Comb T → X}

namespace Display

/-- A side witness sits in an extra direction between earlier and later
spine points. -/
theorem wing (h : Display r e) (hij : i < j) (hjk : j < k) (x : T j) :
    Wing (e (.spine i)) (e (.spine j)) (e (.spine k)) (e (.off j x)) := by
  have hm := (median_mem r (e (.spine k)) (e (.off j x))).2.2
  rw [h.projection hjk x] at hm
  exact ⟨(h.raised x).ne.symm, via (h.chain hij) (h.raised x).le, hm⟩

/-- A nonempty side gives a branch at an interior spine site. -/
theorem branch (h : Display r e) (hij : i < j) (hjk : j < k) (hn : Nonempty (T j)) :
    e (.spine j) ∈ branches X :=
  (h.wing hij hjk hn.some).branch (h.chain hij).ne (h.chain hjk).ne.symm
    (via (h.chain hij) (h.chain hjk).le)

/-- Every displayed point in an extra direction belongs to the side
attached at the puncture. -/
theorem site (h : Display r e) {u : Comb T} (hp : Strict r p (e (.spine k)))
    (hu : Wing r p (e (.spine k)) (e u)) :
    ∃ (j : I) (x : T j), j < k ∧ p = e (.spine j) ∧ u = .off j x := by
  have hm := hu.median_eq hp.le
  have hl : u.site < k := by
    by_contra! hg
    have he := (h.placed _ _).mp (Comb.spine_le_iff.mpr hg)
    apply hp.not_ge
    rw [← hm]
    exact under_median.mpr ⟨.refl _ _, he⟩
  cases u with
  | spine j => exact (hu.outside hp.le (h.chain hl).le).elim
  | off j x => exact ⟨j, x, hl, hm.symm.trans (h.projection hl x), rfl⟩

/-- There are no unrecorded branches on the open spine. -/
theorem of_branch (h : Display r e) (hi : Strict r (e (.spine i)) p)
    (hk : Strict r p (e (.spine k))) (hp : p ∈ branches X) :
    ∃ j, i < j ∧ j < k ∧ Nonempty (T j) ∧ p = e (.spine j) := by
  obtain ⟨x, hx⟩ := Wing.of_branch r (e (.spine k)) hp
  obtain ⟨u, -, hu⟩ := h.witness hi.le (show Strict r p x from ⟨hx.left, hx.ne.symm⟩)
  obtain ⟨j, y, hj, rfl, -⟩ := h.site hk (hx.move hu)
  exact ⟨j, Comb.spine_lt.mp ((h.placed.lt _ _).mpr hi), hj, ⟨y⟩, rfl⟩

private theorem find_off (h : Display r e) (hij : i < j) (hjk : j < k) {x : X}
    (hx : Wing (e (.spine i)) (e (.spine j)) (e (.spine k)) x) :
    ∃ y : T j, e (.off j y) ∈ side (e (.spine j)) x := by
  have hw := hx.change (side_swap (back (h.chain hij))) (side_self (h.chain hjk).ne.symm)
  obtain ⟨u, -, hu⟩ := h.witness (i := .spine j) (.refl _ _)
    (show Strict r (e (.spine j)) x from ⟨hw.left, hw.ne.symm⟩)
  obtain ⟨l, y, -, he, rfl⟩ := h.site (h.chain hjk) (hw.move hu)
  obtain rfl : j = l := Comb.spine.inj (h.placed.injective he)
  exact ⟨y, hu⟩

/-- Existence of two extra directions is read off the side order. -/
theorem fork_iff (h : Display r e) (hij : i < j) (hjk : j < k) :
    Fork (e (.spine i)) (e (.spine j)) (e (.spine k)) ↔ Two (T j) := by
  constructor
  · rintro ⟨x, y, hx, hy, he⟩
    obtain ⟨a, ha⟩ := h.find_off hij hjk hx
    obtain ⟨b, hb⟩ := h.find_off hij hjk hy
    have hu : e (.spine j) ∈ arcHull (e (.off j a)) (e (.off j b)) := by
      rw [arcHull_comm]
      exact separates (by rw [arcHull_comm]; exact separates he hb) ha
    refine ⟨a, b, fun z za zb ↦ (h.raised z).not_ge ?_⟩
    exact ((h.placed _ _).mp (Comb.off_le_off.mpr za)).convex
      ((h.placed _ _).mp (Comb.off_le_off.mpr zb)) hu
  rintro ⟨a, b, hab⟩
  have hm := (median_mem r (e (.off j a)) (e (.off j b))).2.2
  rw [h.meet (Comb.apart hab)] at hm
  exact ⟨_, _, h.wing hij hjk a, h.wing hij hjk b, hm⟩

end Display

end TopologyByExample.DendriteCombs
