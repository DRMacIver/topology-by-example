/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Traversal
public import TopologyByExample.Spaces.OdSpace.Placement
import Mathlib.Tactic.Linarith

/-!
# Geometric placement of the traversal graph

Use the positions in the source star and the radial coordinates in the target
star to realize the graph as a placement. This allows the general theorem on
small star covers to be applied with the one-ray index star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace GraphApprox
open TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree

variable {F : T → T} {x : T} {d : Arm} {t : ℝ} {b : ℕ}

open Classical in
/-- The branch and parameter of an outer point. -/
def mark (x : T) : Mark :=
  if h : ∃ i, Outer x i then some (h.choose.val, coord h.choose x - 1) else none

@[simp] theorem mark_origin : mark (origin 5) = none := by
  have h : ¬ ∃ i, Outer (origin 5) i := fun ⟨_, hi⟩ ↦ hi.ne_origin rfl
  rw [mark, dite_eq_right h]

theorem mark_leg (d : Arm) (ht : t ∈ Icc (0 : ℝ) 1) :
    mark (leg d (1 + t)) = some (d.val, t) := by
  have hd : Outer (leg d (1 + t)) d := ⟨_, ht, rfl⟩
  have h : ∃ i, Outer (leg d (1 + t)) i := ⟨_, hd⟩
  rw [mark, dite_eq_left h, h.choose_spec.unique hd, coord_leg d (radius_mem ht),
    add_sub_cancel_left]

theorem mark_some (h : mark x = some (b, t)) :
    t ∈ Icc (0 : ℝ) 1 ∧ ∃ d : Arm, b = d.val ∧ x = leg d (1 + t) := by
  by_cases ho : ∃ d, Outer x d
  · obtain ⟨d, u, hu, rfl⟩ := ho
    rw [mark_leg d hu, Option.some.injEq, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨hu, d, rfl, rfl⟩
  · rw [mark, dite_eq_right ho] at h
    contradiction

theorem mark_ne_none (h : Outer x d) : mark x ≠ none := by
  obtain ⟨t, ht, rfl⟩ := h
  rw [mark_leg d ht]
  exact Option.some_ne_none _

/-- Vertices in the component of the source hub. -/
abbrev Node (F : T → T) := {x : T // Reach F x}

/-- Adjacency with orientation forgotten. -/
def adjacent (x y : Node F) : Prop := Edge F x.val y.val ∨ Edge F y.val x.val

/-- Marking the distinguished component. -/
def label (x : Node F) := mark (F x.val)

theorem label_hub {x y : Node F} (he : Edge F x.val y.val) : label x = none := by
  rw [label, he.hub, mark_origin]

theorem label_outer {x y : Node F} (he : Edge F x.val y.val) : label y ≠ none := by
  obtain ⟨_, hd⟩ := he.outer
  exact mark_ne_none hd

/-- The radial placement associated to a map sending the hub to a special point. -/
def placement (hF : Special (F (origin 5))) :
    Placement T (adjacent (F := F)) label where
  point x := x.val
  height x := OdExpansion.height (F x)
  valid _ _ _ hm := (mark_some hm).1
  incidence _ _ h := h.elim
    (fun e ↦ .inl ⟨label_hub e, label_outer e⟩) (fun e ↦ .inr ⟨label_hub e, label_outer e⟩)
  origin x hx i := by
    rcases x.property.special hF with he | ⟨d, hd⟩
    · rw [he]
      simp [OdExpansion.height]
    · exact False.elim (mark_ne_none hd hx)
  branch _ _ _ hm := by
    obtain ⟨ht, d, rfl, he⟩ := mark_some hm
    rw [he, OdExpansion.height_leg _ (radius_mem ht)]
  along x y b t h hx hy := by
    have he : Edge F x.val y.val := by
      rcases h with (h | h) | (h | h)
      · exact h
      · exact False.elim (label_outer h hx)
      · exact False.elim (label_outer h hx)
      · exact h
    obtain ⟨d, u, ⟨e⟩⟩ := he
    rw [label, e.end_eq, mark_leg d e.bound, Option.some.injEq, Prod.mk.injEq] at hy
    obtain ⟨rfl, rfl⟩ := hy
    refine ⟨⟨⟨fun s ↦ e.p (s.val * (1 + u)), e.cont.comp (by fun_prop)⟩,
      by simp [e.start], by simp [e.finish]⟩, ?_⟩
    intro s
    have h' := radius_mem e.bound
    have hr : s.val * (1 + u) ∈ Icc (0 : ℝ) (1 + u) :=
      ⟨mul_nonneg s.property.1 h'.1, mul_le_of_le_one_left h'.1 s.property.2⟩
    change OdExpansion.height (F (e.p (s.val * (1 + u)))) = _
    rw [e.trace _ hr, OdExpansion.height_leg _ ⟨hr.1, hr.2.trans h'.2⟩]

end TopologyByExample.Hoehn
