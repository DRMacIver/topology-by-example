/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Fold
import Mathlib.Tactic.Linarith

/-!
# Marked traversals and line ranks

For a map of the star, retain all radial traversals from the hub to a marked
point on an outer half-ray. Their endpoints form a graph, of which we use the
component containing the source hub. A sufficiently fine chain cover induces
ranks on this component. We record the needed rank properties independently
of their origin in a cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

variable {F : T → T} {x y z v : T} {d i : Arm} {s t : ℝ}

/-- A point in the outer half of the specified arm. -/
def Outer (x : T) (d : Arm) : Prop := ∃ t ∈ Icc (0 : ℝ) 1, x = leg d (1 + t)

/-- A hub or outer mark. -/
def Special (x : T) : Prop := x = origin 5 ∨ ∃ d, Outer x d

theorem radius_mem (ht : t ∈ Icc (0 : ℝ) 1) : 1 + t ∈ Icc (0 : ℝ) 2 :=
  ⟨by linarith [ht.1], by linarith [ht.2]⟩

theorem tail_mem (ht : t ∈ Icc (0 : ℝ) 1) : 1 + t ∈ Icc (1 : ℝ) 2 :=
  ⟨by linarith [ht.1], by linarith [ht.2]⟩

theorem outer_tip (d : Arm) : Outer (leg d 2) d := ⟨1, ⟨zero_le_one, le_rfl⟩, by norm_num⟩

theorem Outer.coord_pos (h : Outer x d) : 0 < coord d x := by
  obtain ⟨t, ht, rfl⟩ := h
  rw [coord_leg d (radius_mem ht)]
  linarith [ht.1]

theorem Outer.ne_origin (h : Outer x d) : x ≠ origin 5 := by
  have hc := h.coord_pos
  exact fun he ↦ by simp [he] at hc

theorem Outer.unique (h : Outer x d) (h' : Outer x i) : d = i := by
  by_contra hne
  obtain ⟨t, _, rfl⟩ := h'
  have hp := h.coord_pos
  rw [coord_leg_of_ne hne] at hp
  exact lt_irrefl _ hp

theorem Outer.fold (n : ℕ) (h : Outer x d) : Outer (Hoehn.fold n x) terminal := by
  obtain ⟨t, ht, rfl⟩ := h
  exact ⟨_, ht, fold_tail _ _ (tail_mem ht)⟩

theorem Special.fold (n : ℕ) (h : Special x) :
    Outer (Hoehn.fold n x) initial ∨ Outer (Hoehn.fold n x) terminal := by
  rcases h with rfl | ⟨d, hd⟩
  · rw [fold_origin]
    exact .inl (outer_tip _)
  · exact .inr (hd.fold n)

/-- A path along which `F` performs one whole radial traversal. -/
structure Traversal (F : T → T) (x y : T) (d : Arm) (t : ℝ) where
  bound : t ∈ Icc (0 : ℝ) 1
  /-- A path lifting the radial segment from the hub to the specified mark. -/
  p : ℝ → T
  cont : Continuous p
  start : p 0 = x
  finish : p (1 + t) = y
  trace : ∀ r ∈ Icc (0 : ℝ) (1 + t), F (p r) = leg d r

theorem Traversal.hub (e : Traversal F x y d t) : F x = origin 5 := by
  rw [← e.start, e.trace _ ⟨le_rfl, (radius_mem e.bound).1⟩, leg_zero]

theorem Traversal.end_eq (e : Traversal F x y d t) : F y = leg d (1 + t) := by
  rw [← e.finish, e.trace _ ⟨(radius_mem e.bound).1, le_rfl⟩]

theorem Traversal.outer (e : Traversal F x y d t) : Outer (F y) d := ⟨_, e.bound, e.end_eq⟩

/-- An edge directed from a hub to an outer point. -/
def Edge (F : T → T) (x y : T) : Prop := ∃ d t, Nonempty (Traversal F x y d t)

theorem Traversal.edge (e : Traversal F x y d t) : Edge F x y := ⟨_, _, ⟨e⟩⟩

theorem Edge.hub (h : Edge F x y) : F x = origin 5 := by
  obtain ⟨_, _, ⟨e⟩⟩ := h
  exact e.hub

theorem Edge.outer (h : Edge F x y) : ∃ d, Outer (F y) d := by
  obtain ⟨_, _, ⟨e⟩⟩ := h
  exact ⟨_, e.outer⟩

/-- Two vertices in the same undirected component. -/
abbrev Linked (F : T → T) := Relation.EqvGen (Edge F)

/-- The component of the source hub. -/
def Reach (F : T → T) (x : T) : Prop := Linked F (origin 5) x

theorem reach_origin (F : T → T) : Reach F (origin 5) := .refl _

theorem Reach.linked (hx : Reach F x) (h : Linked F x y) : Reach F y := .trans _ _ _ hx h

theorem Reach.step (hx : Reach F x) (h : Edge F x y) : Reach F y :=
  hx.linked (.rel _ _ h)

theorem Reach.back (hy : Reach F y) (h : Edge F x y) : Reach F x :=
  hy.linked (.symm _ _ (.rel _ _ h))

theorem linked_special (h : Linked F x y) : Special (F x) ↔ Special (F y) := by
  induction h with
  | rel x y e => exact iff_of_true (.inl e.hub) (.inr e.outer)
  | refl => exact Iff.rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih ih' => exact ih.trans ih'

theorem Reach.special (hx : Reach F x) (hF : Special (F (origin 5))) : Special (F x) :=
  (linked_special hx).mp hF

/-- Consecutive natural-number ranks. -/
def Neighbor (r s : ℕ) : Prop := r + 1 = s ∨ s + 1 = r

theorem Neighbor.symm {r s : ℕ} (h : Neighbor r s) : Neighbor s r := Or.symm h

/-- The three properties needed of a chain assignment on the distinguished component. -/
structure Ranks (F : T → T) where
  /-- Integer ranks read from the chain. -/
  r : T → ℕ
  step : ∀ {x y}, Reach F x → Edge F x y → Neighbor (r x) (r y)
  respect : ∀ {x y i}, Reach F x → Reach F y → r x = r y → Outer (F x) i → Outer (F y) i
  radial : ∀ {a b c v d s t}, Reach F a → Reach F v → Edge F a b → Edge F c b →
    r a ≠ r c → r v = r b → s ∈ Icc (0 : ℝ) 1 → t ∈ Icc (0 : ℝ) 1 →
    F b = leg d (1 + s) → F v = leg d (1 + t) → t - s < 1 / 3

/-- No such line ranks are possible on the five-arm star itself. -/
theorem no_ranks : ¬ Nonempty (Ranks id) := by
  rintro ⟨R⟩
  have edge (d : Arm) : Edge id (origin 5) (leg d 2) :=
    ⟨d, 1, ⟨⟨⟨zero_le_one, le_rfl⟩, leg d, continuous_leg d, leg_zero d, by norm_num,
      fun _ _ ↦ rfl⟩⟩⟩
  have ne {d i : Arm} (h : d ≠ i) : R.r (leg d 2) ≠ R.r (leg i 2) := by
    intro he
    have hd := R.respect ((reach_origin _).step (edge d)) ((reach_origin _).step (edge i)) he
      (outer_tip d)
    exact h (hd.unique (outer_tip i))
  have h₁ := R.step (reach_origin _) (edge blue)
  have h₂ := R.step (reach_origin _) (edge initial)
  have h₃ := R.step (reach_origin _) (edge terminal)
  unfold Neighbor at h₁ h₂ h₃
  have h₄ := ne (show blue ≠ initial by decide)
  have h₅ := ne (show blue ≠ terminal by decide)
  have h₆ := ne (show initial ≠ terminal by decide)
  omega

end TopologyByExample.Hoehn
