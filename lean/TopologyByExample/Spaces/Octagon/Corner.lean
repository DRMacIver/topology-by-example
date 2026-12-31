/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SideSheets

/-!
# Eight square sectors around the common corner

A sector is specified by one left page and a right page of the
chosen type next to it. The two heights remain well defined through
every attachment. At heights below one the surface coordinates can
also be recovered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Octagon

open Bridge Pages

/-- Left page and type of right page. -/
abbrev Label := Side × Bool

/-- The right page of a sector. -/
def neighbour (l : Label) := adjacent l.1 l.2

/-- Each square has two surface parameters. -/
abbrev Corner := Surface × Surface

/-- The two heights run from the centre out to the corresponding spines. -/
def point (l : Label) (t u : I) (y : Corner) : Octagon :=
  Hub.leg inner outer l.1 (t, y.1, collar id l.2 (u, y.2))

theorem point_cont (l : Label) :
    Continuous fun a : I × I × Corner ↦ point l a.1 a.2.1 a.2.2 :=
  (Hub.leg inner outer l.1).continuous.comp
    (continuous_fst.prodMk (continuous_snd.snd.fst.prodMk
      ((collar id l.2).continuous.comp (continuous_snd.fst.prodMk continuous_snd.snd.snd))))

theorem point_zero (l : Label) (u : I) (y : Corner) :
    point l 0 u y = left (y.1, collar Prod.fst (neighbour l) (u, y.2)) := by
  rw [point, Hub.leg_apply, line_zero, collect_apply]
  exact congrArg (fun a ↦ left (y.1, a)) (side_collar _ _ _ _)

theorem point_one (l : Label) (u : I) (y : Corner) :
    point l 1 u y = right ⟨l.1, leftAttach l.1 y.1, collar id l.2 (u, y.2)⟩ := by
  rw [point, Hub.leg_apply, line_one]
  rfl

theorem point_onto (z : Octagon) : ∃ l t u y, point l t u y = z := by
  rcases z with ⟨x, w⟩ | ⟨i, y, w⟩ | ⟨t, i, x, w⟩
  · obtain ⟨j, u, a, rfl⟩ := collar_onto Prod.fst w
    refine ⟨(fromRight j false, j.1), 0, u, (x, a), ?_⟩
    rw [point_zero]
    exact congrArg (fun k ↦ left (x, collar Prod.fst k (u, a))) (left_right _ _)
  · obtain ⟨b, u, a, rfl⟩ := collar_onto id w
    obtain ⟨x, rfl⟩ := attaching_surjective i.1 y
    obtain ⟨x, rfl⟩ := (modify i.2).surjective x
    exact ⟨(i, b), 1, u, (x, a), point_one _ _ _⟩
  obtain ⟨b, u, a, rfl⟩ := collar_onto id w
  exact ⟨(i, b), t, u, (x, a), line_mid _ _ _ _⟩

/-- Read the right page coordinate through the inclusion of its double. -/
def book : Octagon → Book
  | left z => z.2
  | right a => side a.1 a.2.2
  | mid _ a => side a.1 a.2.2

theorem book_leg (i : Side) (t : I) (x : Surface) (w : Double) :
    book (Hub.leg inner outer i (t, x, w)) = side i w := by
  rw [Hub.leg_apply, line]
  split
  · rfl
  split <;> rfl

theorem book_point (l : Label) (t u : I) (y : Corner) :
    book (point l t u y) = collar Prod.fst (neighbour l) (u, y.2) := by
  rw [point, book_leg, side_collar]
  rfl

theorem point_coords (l m : Label) (t u t' u' : I) (y z : Corner)
    (he : point l t u y = point m t' u' z) : t = t' ∧ u = u' := by
  exact ⟨by simpa only [point, Hub.leg_apply, height_line] using congrArg height he,
    by rw [← collar_height Prod.fst (neighbour l) u y.2, ← book_point l t u y, he,
      book_point, collar_height]⟩

theorem point_right {l m : Label} {t u : I} {y z : Corner} (hu : u < 1)
    (he : point l t u y = point m t u z) :
    y.2 = z.2 ∧ (u ≠ 0 → neighbour l = neighbour m) := by
  have h := congrArg book he
  rw [book_point, book_point] at h
  exact collar_eq _ hu h

theorem point_left {l m : Label} {t u : I} {y z : Corner} (ht : t < 1)
    (he : point l t u y = point m t u z) :
    y.1 = z.1 ∧ (t ≠ 0 → l.1 = m.1) := by
  by_cases hz : t = 0
  · subst t
    rw [point_zero, point_zero] at he
    exact ⟨(Prod.mk.inj (left.inj he)).1, fun h ↦ (h rfl).elim⟩
  rw [point, point, Hub.leg_apply, Hub.leg_apply] at he
  have h := line_injective hz ht.ne he
  exact ⟨congrArg (fun a : Σ _ : Side, Surface × Double ↦ a.2.1) h,
    fun _ ↦ congrArg Sigma.fst h⟩

end TopologyByExample.CWOctagon.Octagon
