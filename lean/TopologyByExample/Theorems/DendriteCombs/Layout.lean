/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Order
public import TopologyByExample.Theorems.DendriteCombs.Directions

/-!
# Placing combs along an arc

The projections of a side order need not coincide. They may spread
between the chosen site of attachment and all later spine sites. This
will let us read two distinct successive attachments as two directions
at a single new site.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}

variable {X : Type} [TopologicalSpace X] {r z a b : X}

/-- Placement data for a comb along the spine from r to z. -/
structure Layout (r z : X) (T : I → Tooth) where
  /-- Chosen spine points. -/
  site : I → X
  /-- These points run strictly forwards. -/
  rises : ∀ ⦃i j⦄, i < j → Strict r (site i) (site j)
  /-- They lie on the specified arc. -/
  path : ∀ i, Under r (site i) z
  /-- Distinctly placed side orders. -/
  point : ∀ i, T i → X
  /-- Each side order is preserved and reflected. -/
  placed : ∀ i, Placed r (point i)
  /-- Every side position is off the spine. -/
  outside : ∀ i x, ¬ Under r (point i x) z
  /-- Its attachment site precedes it. -/
  lower : ∀ i x, Under r (site i) (point i x)
  /-- No later spine site precedes it. -/
  upper : ∀ i j, i < j → ∀ x, ¬ Under r (site j) (point i x)

namespace Layout

/-- Read the complete placement. -/
def eval (P : Layout r z T) : Comb T → X
  | .spine i => P.site i
  | .off i x => P.point i x

/-- All sites and projections lie strictly between two prescribed bounds. -/
def Inside (P : Layout r z T) (a b : X) : Prop :=
  ∀ i, Strict r a (P.site i) ∧ Strict r (P.site i) b ∧
    ∀ x, ¬ Under r b (P.point i x)

variable [DendriteC2.Tree X]

/-- Strict increase reflects the spine order. -/
theorem ordered (P : Layout r z T) : Placed r P.site := by
  intro i j
  constructor
  · intro h
    rcases h.eq_or_lt with rfl | he
    · exact .refl _ _
    exact (P.rises he).le
  exact fun h ↦ le_of_not_gt fun he ↦ (P.rises he).not_ge h

omit [DendriteC2.Tree X] in
/-- The site is a strict predecessor of each side position there. -/
theorem strict (P : Layout r z T) (i : I) (x : T i) :
    Strict r (P.site i) (P.point i x) :=
  ⟨P.lower i x, fun e ↦ P.outside i x (e ▸ P.path i)⟩

/-- Comparison of a spine point with a side point. -/
theorem under_point (P : Layout r z T) (i j : I) (x : T j) :
    Under r (P.site i) (P.point j x) ↔ i ≤ j :=
  ⟨fun h ↦ le_of_not_gt fun he ↦ P.upper _ _ he _ h,
    fun h ↦ ((P.ordered _ _).mp h).trans (P.lower _ _)⟩

/-- Comparability of side positions forces equal sites. -/
theorem equal_site (P : Layout r z T) {x : T i} {y : T j}
    (h : Under r (P.point i x) (P.point j y)) : i = j := by
  have hm := same_projection (P.outside i x) h
  have hu := under_median.mpr ⟨P.path j, P.lower j y⟩
  rw [← hm] at hu
  exact le_antisymm ((P.under_point _ _ _).mp ((P.lower i x).trans h))
    ((P.under_point _ _ _).mp (under_median.mp hu).2)

/-- The complete placement preserves and reflects the comb order. -/
theorem placement (P : Layout r z T) : Placed r P.eval := by
  rintro (i | ⟨i, x⟩) (j | ⟨j, y⟩)
  · exact Comb.spine_le.trans (P.ordered _ _)
  · exact Comb.spine_le_off.trans (P.under_point _ _ _).symm
  · exact iff_of_false (Comb.not_off_le_spine _ _)
      fun h ↦ P.outside i x (h.trans (P.path j))
  constructor
  · intro h
    obtain rfl := Comb.site_eq h
    exact (P.placed _ _ _).mp (Comb.off_le_off.mp h)
  intro h
  obtain rfl := P.equal_site (i := i) (j := j) (x := x) (y := y) h
  exact Comb.off_le_off.mpr ((P.placed _ _ _).mpr h)

/-- Every placement point in an interior layout is strictly above the lower
bound and does not lie above the upper bound. -/
theorem Inside.eval {P : Layout r z T} (h : P.Inside a b) (x : Comb T) :
    Strict r a (P.eval x) ∧ ¬ Under r b (P.eval x) := by
  cases x with
  | spine i => exact ⟨(h i).1, (h i).2.1.not_ge⟩
  | off i y => exact ⟨(h i).1.trans_le (P.lower _ _), (h i).2.2 y⟩

end Layout

end TopologyByExample.DendriteCombs
