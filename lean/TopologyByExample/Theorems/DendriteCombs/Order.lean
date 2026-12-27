/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Test
public import TopologyByExample.Theorems.TreeEmbedding.Families

/-!
# The ordered comb of a family of side trees

A spine point precedes all points at its own or a later site.
Away from the spine, upward comparisons stay in the same side tree.
These rules allow placing the side trees independently.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

/-- A side order, possibly empty or with several components. Its
branches begin strictly beyond their attachment point. -/
structure Tooth where
  /-- Carrier of the order. -/
  carrier : Type
  /-- Comparison within a side. -/
  [order : PartialOrder carrier]
  /-- There is no first point in any direction. -/
  [below : NoMinOrder carrier]
  /-- Failure of comparison has a strictly earlier witness. -/
  separated : SeparatedBelow carrier

attribute [instance] Tooth.order Tooth.below

instance : CoeSort Tooth Type := ⟨Tooth.carrier⟩

/-- The positions of a spine with side orders. -/
inductive Comb {I : Type} (T : I → Tooth)
  /-- Position on the spine. -/
  | spine (i : I)
  /-- Position off the spine in a particular side order. -/
  | off (i : I) (x : T i)

namespace Comb

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}

/-- The attachment site of a position. -/
def site : Comb T → I
  | spine i => i
  | off i _ => i

/-- Comparison of positions. -/
inductive Below (T : I → Tooth) : Comb T → Comb T → Prop
  /-- Comparison of two spine points. -/
  | spine {i j : I} (h : i ≤ j) : Below T (.spine i) (.spine j)
  /-- Comparison of a spine point to a side point. -/
  | under {i j : I} {x : T j} (h : i ≤ j) : Below T (.spine i) (.off j x)
  /-- Comparison within a side. -/
  | off {i : I} {x y : T i} (h : x ≤ y) : Below T (.off i x) (.off i y)

instance : PartialOrder (Comb T) where
  le := Below T
  le_refl x := by
    cases x
    · exact .spine le_rfl
    exact .off le_rfl
  le_trans _ _ _ h g := by
    cases h with
    | spine h =>
      cases g with
      | spine g => exact .spine (h.trans g)
      | under g => exact .under (h.trans g)
    | under h =>
      cases g
      exact .under h
    | off h =>
      cases g with
      | off g => exact .off (h.trans g)
  le_antisymm _ _ h g := by
    cases h with
    | spine h =>
      cases g with
      | spine g => rw [le_antisymm h g]
    | under => cases g
    | off h =>
      cases g with
      | off g => rw [le_antisymm h g]

/-- The spine has the given order. -/
@[simp]
theorem spine_le : spine (T := T) i ≤ spine j ↔ i ≤ j :=
  ⟨fun h ↦ by cases h; assumption, Below.spine⟩

/-- The spine has the given strict order. -/
@[simp]
theorem spine_lt : spine (T := T) i < spine j ↔ i < j := by
  simp only [lt_iff_le_not_ge, spine_le]

/-- The spine predecessors of a side position are determined by its site. -/
@[simp]
theorem spine_le_off {x : T j} : spine i ≤ off (T := T) j x ↔ i ≤ j :=
  ⟨fun h ↦ by cases h; assumption, Below.under⟩

/-- A side position is never before the spine. -/
@[simp]
theorem not_off_le_spine (x : T i) (j : I) : ¬ off (T := T) i x ≤ spine j := by
  intro h
  cases h

/-- A side order is unchanged. -/
@[simp]
theorem off_le_off {x y : T i} : off (T := T) i x ≤ off i y ↔ x ≤ y :=
  ⟨fun h ↦ by cases h; assumption, Below.off⟩

/-- A side order embeds strictly. -/
@[simp]
theorem off_lt_off {x y : T i} : off (T := T) i x < off i y ↔ x < y := by
  simp only [lt_iff_le_not_ge, off_le_off]

/-- Comparison of side points forces equal sites. -/
theorem site_eq {x : T i} {y : T j} (h : off (T := T) i x ≤ off j y) : i = j := by
  cases h
  rfl

/-- Comparison to any position tests its site. -/
theorem spine_le_iff {x : Comb T} : spine i ≤ x ↔ i ≤ x.site := by
  cases x
  · exact spine_le
  exact spine_le_off

/-- Each position is at or above the spine point at its site. -/
theorem above_site (x : Comb T) : spine x.site ≤ x := spine_le_iff.mpr le_rfl

/-- An entire side is upward closed. -/
theorem above_off {x : T i} {a : Comb T} (h : off i x ≤ a) :
    ∃ y : T i, a = off i y := by
  cases h
  exact ⟨_, rfl⟩

/-- The dense spine and side separation conditions imply separation of
the entire comb. -/
theorem separated [DenselyOrdered I] (T : I → Tooth) : SeparatedBelow (Comb T) := by
  rintro (i | ⟨i, x⟩) y h
  · obtain ⟨k, hk, hk'⟩ := exists_between (lt_of_not_ge (mt spine_le_iff.mpr h))
    exact ⟨spine k, spine_lt.mpr hk', mt spine_le_iff.mp hk.not_ge⟩
  by_cases hsame : ∃ z : T i, y = off i z
  · obtain ⟨z, rfl⟩ := hsame
    obtain ⟨w, hw, hn⟩ := (T i).separated (mt off_le_off.mpr h)
    exact ⟨off i w, off_lt_off.mpr hw, mt off_le_off.mp hn⟩
  obtain ⟨w, hw⟩ := exists_lt x
  exact ⟨off i w, off_lt_off.mpr hw, fun he ↦ hsame (above_off he)⟩

instance [NoMinOrder I] : NoMinOrder (Comb T) where
  exists_lt x := by
    obtain ⟨i, hi⟩ := exists_lt x.site
    exact ⟨spine i, (spine_lt.mpr hi).trans_le (above_site x)⟩

end Comb

end TopologyByExample.DendriteCombs
