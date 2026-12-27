/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Display

/-!
# Computing meets in ordered combs

Points at distinct sites have their meet at the earlier spine point.
At the same site two different components of the side order also
give that spine point as their meet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

/-- Two points have no common predecessor in their order. -/
def Apart {J : Type} [PartialOrder J] (x y : J) : Prop :=
  ∀ z, z ≤ x → z ≤ y → False

/-- No branching within an individual component of the side order. -/
def Simple (S : Tooth) : Prop :=
  ∀ x y : S, ¬ x ≤ y → ¬ y ≤ x → Apart x y

/-- A side has at least two directions. -/
def Two (S : Tooth) : Prop := ∃ x y : S, Apart x y

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}

namespace Comb

/-- Comparison within the comb implies comparison of sites. -/
theorem site_mono {x y : Comb T} (h : x ≤ y) : x.site ≤ y.site :=
  spine_le_iff.mp ((above_site x).trans h)

/-- The common predecessors of positions at distinct sites are given
by the earlier spine point. -/
theorem different {x y : Comb T} (h : x.site < y.site) (u : Comb T) :
    u ≤ spine x.site ↔ u ≤ x ∧ u ≤ y := by
  constructor
  · exact fun hu ↦ ⟨hu.trans (above_site _), hu.trans (spine_le_iff.mpr h.le)⟩
  rintro ⟨hx, hy⟩
  cases u with
  | spine i => exact spine_le.mpr (spine_le_iff.mp hx)
  | off i v =>
    obtain ⟨_, rfl⟩ := above_off hx
    obtain ⟨_, rfl⟩ := above_off hy
    exact (h.ne rfl).elim

/-- Two different directions at the same site also meet on the spine. -/
theorem apart {x y : T i} (h : Apart x y) (u : Comb T) :
    u ≤ spine i ↔ u ≤ off i x ∧ u ≤ off i y := by
  constructor
  · exact fun hu ↦ ⟨hu.trans (spine_le_off.mpr le_rfl), hu.trans (spine_le_off.mpr le_rfl)⟩
  rintro ⟨hx, hy⟩
  cases u with
  | spine j => exact spine_le.mpr (spine_le_off.mp hx)
  | off j z =>
    obtain rfl := site_eq hx
    exact (h z (off_le_off.mp hx) (off_le_off.mp hy)).elim

/-- With no further branching on a side, incomparable positions always
meet at a spine point having a nonempty side. -/
theorem split_site (hs : ∀ i, Simple (T i)) {x y : Comb T} (hx : ¬ x ≤ y) (hy : ¬ y ≤ x) :
    ∃ i, Nonempty (T i) ∧ ∀ u, u ≤ spine i ↔ u ≤ x ∧ u ≤ y := by
  have hn (u v : Comb T) (hu : ¬ u ≤ v) (g : u.site ≤ v.site) : Nonempty (T u.site) := by
    cases u with
    | spine i => exact (hu (spine_le_iff.mpr g)).elim
    | off i a => exact ⟨a⟩
  rcases lt_trichotomy x.site y.site with h | h | h
  · exact ⟨_, hn x y hx h.le, different h⟩
  · cases x with
    | spine i => exact (hx (spine_le_iff.mpr h.le)).elim
    | off i a =>
      cases y with
      | spine j => exact (hy (spine_le_iff.mpr h.ge)).elim
      | off j b =>
        change i = j at h
        subst j
        exact ⟨i, ⟨a⟩, apart (hs i a b (mt off_le_off.mpr hx) (mt off_le_off.mpr hy))⟩
  exact ⟨_, hn y x hy h.le, fun u ↦ (different h u).trans and_comm⟩

end Comb

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r p : X} {e : Comb T → X}

namespace Display

/-- In a comb with only simple side orders, each branch point above a
displayed position is a labelled spine point. -/
theorem terminal (h : Display r e) (hs : ∀ i, Simple (T i))
    {x : Comb T} (hx : Under r (e x) p) (hp : p ∈ branches X) :
    ∃ i, Nonempty (T i) ∧ p = e (.spine i) := by
  obtain ⟨u, v, hu, hv, he⟩ := h.split hx hp
  obtain ⟨i, hn, hm⟩ := Comb.split_site hs hu hv
  exact ⟨i, hn, he.trans (h.meet hm)⟩

omit [DendriteC2.Tree X] in
/-- The displayed spine is strictly increasing. -/
theorem chain (h : Display r e) (hij : i < j) :
    Strict r (e (.spine i)) (e (.spine j)) := (h.placed.lt _ _).mp (Comb.spine_lt.mpr hij)

omit [DendriteC2.Tree X] in
/-- A side position is strictly above its own spine point. -/
theorem raised (h : Display r e) {i : I} (x : T i) :
    Strict r (e (.spine i)) (e (.off i x)) :=
  (h.placed.lt _ _).mp ((Comb.spine_le_off.mpr le_rfl).lt_of_not_ge
    (Comb.not_off_le_spine _ _))

/-- The meet of a spine point and a side position at an earlier site. -/
theorem projection (h : Display r e) {i j : I} (hij : i < j) (x : T i) :
    median r (e (.spine j)) (e (.off i x)) = e (.spine i) :=
  h.meet fun u ↦ (Comb.different (x := .off (T := T) i x) (y := .spine j) hij u).trans
    and_comm

end Display

end TopologyByExample.DendriteCombs
